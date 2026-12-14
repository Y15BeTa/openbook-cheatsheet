"""Install test-only dependencies into the GitHub runner's temporary directory."""
import hashlib
import os
from pathlib import Path
import shutil
from urllib.request import urlopen


BUILDS = {
    ('Linux', 'X64'): ('x86_64-unknown-linux-musl.tar.xz', 'a6d077d0a95eed5a2eba715b2dae06be954f624ccbf85758a03f389ded33118c'),
    ('macOS', 'ARM64'): ('aarch64-apple-darwin.tar.xz', '48f62ed034aa3a7978309579ac6ca00045e2ef0da73114e8af27cfd8e74dc05a'),
    ('Windows', 'X64'): ('x86_64-pc-windows-msvc.zip', '19ce3551153c2fe7ee9fa2f95208310c8f4d3209fedb699e0333faf8913f6736'),
}
NOTO_REV = 'f8d157532fbfaeda587e826d4cd5b21a49186f7c'


def download(url, target):
    with urlopen(url, timeout=60) as response, target.open('wb') as out:
        shutil.copyfileobj(response, out)


if __name__ == '__main__':
    root = Path(os.environ['RUNNER_TEMP']) / 'openbook-tools'
    fonts = root / 'fonts'
    fonts.mkdir(parents=True, exist_ok=True)
    name, digest = BUILDS[os.environ['RUNNER_OS'], os.environ['RUNNER_ARCH']]
    archive = root / ('typst-' + name)
    download(f'https://github.com/typst/typst/releases/download/v0.15.1/{archive.name}', archive)
    if hashlib.sha256(archive.read_bytes()).hexdigest() != digest:
        raise ValueError('Unexpected Typst archive SHA-256')
    shutil.unpack_archive(archive, root)
    exe, = root.glob('typst-*/typst.exe' if os.name == 'nt' else 'typst-*/typst')
    for family in ('Sans', 'Serif'):
        for weight in ('Regular', 'Bold'):
            filename = f'Noto{family}CJKsc-{weight}.otf'
            download(f'https://raw.githubusercontent.com/notofonts/noto-cjk/{NOTO_REV}/{family}/OTF/SimplifiedChinese/{filename}', fonts/filename)
    with open(os.environ['GITHUB_ENV'], 'a', encoding='utf-8') as env:
        print(f'OPENBOOK_TYPST={exe}', f'TYPST_FONT_PATHS={fonts}', sep='\n', file=env)
