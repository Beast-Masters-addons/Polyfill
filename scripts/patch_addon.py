import os.path
import subprocess
import sys
from pathlib import Path

from git import Repo
from packaging.version import Version, InvalidVersion

from convert_toc import patch_addon
from remove_libraries import Pkgmeta

folder = os.path.basename(sys.argv[1])
folder = os.path.join('addons_build', folder)
if os.path.exists(folder):
    repo = Repo(folder)
else:
    repo = Repo.clone_from(sys.argv[1], folder)

highest = None
highest_tag = None
for tag in repo.tags:
    try:
        version = Version(tag.name)
    except InvalidVersion:
        continue
    if highest is None or version > highest:
        highest = version
        highest_tag = tag
pass
print('Patching %s %s' % (folder, highest_tag))
# check = repo.git.checkout(tag)
patch = patch_addon(Path(os.path.realpath(folder)), 3)
pkgmeta = Pkgmeta(folder)
pkgmeta.replace_source()
pkgmeta.save_pkgmeta()
repo.git.add('.')

pass

script = os.path.realpath('release.sh')
process = subprocess.run([script, '-d', '-r', '/app/build'], cwd=folder)
pass
