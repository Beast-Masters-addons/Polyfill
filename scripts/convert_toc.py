import glob
import os
import re
import shutil
import sys
from pathlib import Path

import yaml

# need_polyfill = {
#     'idTip',
#     'FistfulOfTurkey',
#     'Broker_Bags',
#     'Dominos',
#     'Broker_WhereAmI',
#     'GFW_FeedOMatic',
#     'Broker_CPU',
# }

remove_libs = {
    'AceAddon',
    'AceDB',
    'AceDBOptions',
    'AceEvent',
    'AceConsole',
    'AceHook',
    'AceLocale',
    'AceGUI',
    'AceConfig'
}
ignore_toc = [
    'Ace3.toc'
]

with open('dependencies.yml') as fp:
    dependencies = yaml.load(fp, Loader=yaml.SafeLoader)
    need_polyfill = dependencies['need_polyfill']
    pass


def get_dependencies(toc: str) -> list:
    matches = re.search(r'## Dependencies: (.+)', toc)
    if not matches:
        return []
    return matches.group(1)


def add_dependency(toc: str, dep: str):
    dependencies = get_dependencies(toc)
    if dep in dependencies:
        return toc  # Dependency already added
    #     data = fp.read()
    dep_str = '## Dependencies: %s' % dep
    return re.sub(r'(Version.+[\r\n]{1,2})', r'\1%s\r\n' % dep_str, toc)
    # with open(toc, 'r+', encoding='utf8') as fp:

    # fp.seek(0)
    # fp.write(data)


def get_version(toc_file):
    with open(toc_file, encoding='utf8') as fp:
        data = fp.read()
        matches = re.search(r'Interface:\s?(\d+)', data)
        if matches:
            return matches.group(1)


# def get_interfaces(toc):
#     match = re.search(r'Interface:(.+)', toc)
#     match_multi = re.search(r'Interface:\s([\d+](?:[,\s])*)', toc)
#
#     pass
#

def get_interface(toc, major):
    matches = re.search(r'Interface(-\w+)?:.+?\D(%d\d+).*?' % major, toc)
    if not matches:
        matches = re.search(r'Interface(-\w+)?:\D+(%d\d+)' % major, toc)
    if matches:
        return matches.group(1), matches.group(2)
    else:
        return None, None


def has_major(toc, major):
    interfaces = re.findall(r'Interface(?:-\w+)?:\s(\d+)', toc)
    for interface in interfaces:
        major_check = int(int(interface) / 10000)
        if major_check == major:
            return True
    return False


def find_toc(addon_folder, major):
    toc_files = glob.glob(os.path.join(addon_folder, '*.toc'))
    if not toc_files:
        # print('No toc files found in %s' % addon_folder)
        return None, None, None
    for toc_file in toc_files:
        if toc_file.find(' original.toc') > -1:
            continue
        with open(toc_file, encoding='utf8') as fp:
            toc = fp.read()
            game, interface = get_interface(toc, major)
            pass

            # if game != '':
            #     toc = re.sub(r'Interface:\s?\d+', 'Interface: %d' % interface, toc)
            #     pass

            # if has_major(toc, major):
            if interface:
                return toc_file, toc, interface
    return None, None, None


def get_files(toc, extensions=None) -> list:
    #    files = re.findall(r'^[^#].+', toc, re.MULTILINE)
    if extensions is None:
        extensions = ['xml', 'lua']
    files = []
    for line in toc.split('\n'):
        line = line.strip()
        if line.find('#') != -1 or not line:
            continue
        if line[-3:] not in extensions:
            continue
        pass
        files.append(line)
    return files


def set_interface(toc, interface) -> str:
    # toc = re.sub(r'Interface:\s\d+', 'Interface: %s' % interface, toc)
    toc = re.sub(r'Interface:.+', 'Interface: %s' % interface, toc)
    toc = re.sub(r'.+Interface-\w+:\s\d+\s', '', toc)
    pass
    return toc


def patch_addon(addon: Path, major):
    toc_file, toc, interface = find_toc(addon, major)

    default_toc = os.path.join(addon, '%s.toc' % addon.name)

    if not toc_file:
        if addon.name in need_polyfill:
            toc_file = default_toc
            print('%s need polyfill, but has no toc for major version %d' % (addon.name, major))
            return
        else:
            print('%s has no toc for major version %d' % (addon.name, major))
            return
    elif not os.path.exists(default_toc):
        default_toc = toc_file

    if os.path.basename(toc_file) in ignore_toc:
        return
    toc_original = toc

    replace_default = toc_file != default_toc

    if not interface:
        print('Interface not found, falling back')
        interface = 30300
    toc = set_interface(toc, interface)

    # if os.path.exists(default_toc):
    #     default_version = get_version(default_toc)
    #     if default_version and int(default_version[0]) == major:
    #         continue
    # continue
    # for toc_file in glob.glob(os.path.join(addon.path, '*.toc')):
    #     with open(toc_file, encoding='utf8') as fp:
    #         data = fp.read()
    #         interfaces = re.findall(r'Interface(?:-\w+)?:\s(\d+)', data)
    #         for interface in interfaces:
    #             major_check = int(int(interface) / 10000)
    #             if major_check == major:
    #                 converted_toc = re.sub(r'(Interface:\s)\d+', r'\1 %s' % interface, data)
    #                 with (open(default_toc, 'w', encoding='utf8')) as fp:
    #                     fp.write(converted_toc)
    #                 break

    if addon.name in need_polyfill:
        print('Add polyfill dependency to %s' % addon.name)
        toc = add_dependency(toc, 'Polyfill')

    # print(addon)
    pass
    for lib in remove_libs:
        matches = re.findall(r'.*%s.*' % lib, toc)
        if not matches:
            continue
        for match in matches:
            if match[0] == '#':
                continue
            toc = toc.replace(match, '# ' + match)
            pass

    xmls = get_files(toc, ['xml'])

    if toc != toc_original:
        backup_file = '%s original.toc' % default_toc[:-4]
        if not os.path.exists(backup_file):
            shutil.copy(default_toc, backup_file)
        with open(default_toc, 'w', encoding='utf8') as fp:
            fp.write(toc)
    pass


def patch_addons(addon_folder, major):
    for addon in os.scandir(addon_folder):
        patch_addon(addon, major)


if __name__ == '__main__':
    patch_addons(sys.argv[1], 3)
