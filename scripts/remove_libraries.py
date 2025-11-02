import os
from pathlib import Path

import lxml.etree
import yaml

bad_paths = []
ns = {'xmlns:xsi': 'http://www.w3.org/2001/XMLSchema-instance',
      'wow': 'http://www.blizzard.com/wow/ui/',
      'xsi:schemaLocation': 'http://www.blizzard.com/wow/ui/ ..\\FrameXML\\UI.xsd'}


class Pkgmeta:
    pkgmeta_file: str

    def __init__(self, addon_folder: str):
        self.addon_folder = addon_folder
        self.pkgmeta_file = os.path.join(addon_folder, '.pkgmeta')
        with open(self.pkgmeta_file) as fp:
            self.pkgmeta = yaml.load(fp, Loader=yaml.SafeLoader)
        with open('dependencies.yml') as fp:
            self.config = yaml.load(fp, Loader=yaml.SafeLoader)

        self.pkgmeta['enable-toc-creation'] = 'no'
        self.strip()
        self.strip_xml()

    def strip(self):
        data = self.pkgmeta['externals'].copy()
        for path, package in data.items():
            for lib in self.config['remove_libs']:
                if path.find(lib) > -1 or package['url'].find(lib) > -1:
                    print('Remove %s' % lib)
                    del self.pkgmeta['externals'][path]
                    bad_paths.append(path)
                    break

    def replace_source(self):
        for path, package in self.pkgmeta['externals'].items():
            basename = os.path.basename(path)
            if basename in self.config['alternate_source']:
                self.pkgmeta['externals'][path] = self.config['alternate_source'][basename]
        pass

    def save_pkgmeta(self):
        with open(self.pkgmeta_file, 'w') as fp:
            yaml.dump(self.pkgmeta, fp, Dumper=yaml.SafeDumper)

    def strip_xml(self):
        for file in os.scandir(self.addon_folder):
            if not file.name.endswith('.xml'):
                continue
            xml = lxml.etree.parse(file)

            includes = xml.findall('.//wow:Include', ns)
            if len(includes) == 0:
                continue
            for include in includes:
                include_file = Path(include.get('file'))
                for bad in bad_paths:
                    if Path(bad) in include_file.parents:
                        include.getparent().remove(include)
                        break
            with open(file, 'wb') as f:
                xml.write(f, encoding="utf-8", pretty_print=True)

            pass
