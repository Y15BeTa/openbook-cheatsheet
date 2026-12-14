"""Run from anywhere with Python 3 and Typst. All writes go to a fresh temp directory."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile
import zipfile

SKILL = Path(__file__).resolve().parents[1] / 'skills/openbook-3col-aqua'
SCRIPT = SKILL / 'scripts'
COMMAND = (['cmd', '/c', str(SCRIPT/'build.cmd')] if os.name == 'nt'
           else ['sh', str(SCRIPT/'build.sh')])


def run(*args, error=False, **settings):
    env = {**os.environ, 'OPENBOOK_PNG': '0', **settings}
    result = subprocess.run(COMMAND + list(map(str, args)), env=env,
                            capture_output=True, text=True, errors='replace', timeout=180)
    assert (result.returncode != 0) == error, (args, result.stdout, result.stderr)
    return result.stdout


def snapshot(folder):
    return {p.relative_to(folder): hashlib.sha256(p.read_bytes()).hexdigest()
            for p in folder.rglob('*') if p.is_file()}


def check(root):
    project = root / '独立 project'
    output = project / 'output'
    main = project / 'main.typ'

    def source(code):
        main.write_text('#import "sheet.typ": *\n' + code + '\n', encoding='utf-8')

    def metrics(theme='color'):
        return json.loads((output / theme / 'metrics.json').read_text(encoding='utf-8'))

    run('--init', project, 'example')
    before = snapshot(project)
    run('--init', project, error=True)
    assert snapshot(project) == before
    run(project, 'color', 'invalid', error=True)
    assert not output.exists()
    run(project, OPENBOOK_PNG='1')
    assert [v['column'] for v in metrics()] == list(range(1,18))
    assert [v['codes'] for v in metrics()] == [v['codes'] for v in metrics('mono')]
    assert metrics()[-1]['page'] == 6 and metrics()[-1]['codes'] == ['S14']
    print('PASS init protection, theme preflight, diagrams, mixed layouts, numbered volumes')
    (output / 'color/page-notes.png').write_bytes(b'user file')
    saved = snapshot(output)
    for invalid in [
        '#sheet()',
        '#sheet(full([Title],[],[Body])) #pagebreak() Unexpected trailing page',
        '#sheet(full([Title],[],[#block(height: 250mm)[Too tall]]))',
        '#sheet(full([Title],[],[#fig("figures/arch.svg",width:160%)]))',
        '#sheet(full([Title],[],[#topic("A1",[A])[] #topic("A1",[B])[]]))',
        '#sheet(full([Title],[],[#jump("missing")]))',
        '#sheet(full([Title],[],[Hello]), toc: true)',
        '#sheet(full([Title],[],[Hello]), minimum: 11pt, maximum: 10pt)',
        '#sheet(full([A very long header ] * 80, [], [Body]))',
        '#sheet(full([Title],[],[#if theme-name=="mono" { image("absent.png") }]))',
        '#sheet(full([Title],[],[#topic(theme-name,[Mismatch])[X]]))',
    ]:
        source(invalid)
        run(project, error=True)
        assert snapshot(output) == saved, invalid
    print('PASS 11 invalid inputs including second-theme failure and layout mismatch, prior output intact')
    # Exercise a real unbreakable fraction, a narrow grid cell, and a predictable
    # missing glyph without depending on which fonts the OS has installed.
    numerator = ' + '.join(f'x_{i}' for i in range(1, 23))
    for bad in [
        f'$ frac({numerator}, n) $',
        f'$frac({numerator}, n)$',
        '#entry(en: [$ frac(x_1 + x_2 + x_3 + x_4 + x_5 + x_6 + x_7 + x_8 + x_9, n) $])',
        '#text(font: "Libertinus Serif", fallback: false)[中]',
    ]:
        source(f'#sheet(side([Check], [], [{bad}], [Next column], []))')
        run(project, 'mono', error=True)
        assert snapshot(output) == saved and not (project/'.openbook-lock').exists(), bad
    print('PASS display and inline overflow, narrow entry, missing glyph and rollback')
    source(f'#sheet(side([Wrap], [], [${numerator}$], [$ frac(x_i, sum_(j=1)^n x_j) $], []))')
    run(project, 'color')
    assert metrics()[0]['fill'] > 0
    saved = snapshot(output)
    source('#sheet(full([Title],[],[#metadata((custom: 1)) Sample]))')
    run(project, error=True, OPENBOOK_HEI='No such typeface 98327')
    assert snapshot(output) == saved
    # The Latin default has spaces on macOS and can be overridden on other systems.
    log = run(project, 'color', OPENBOOK_PNG='1',
              OPENBOOK_LATIN=os.environ.get('OPENBOOK_LATIN', 'Times New Roman'))
    assert 'mono/sheet.pdf' not in log and len(metrics()) == 1
    assert sorted(f.name for f in (output/'color').glob('*.png')) == ['page-1.png','page-notes.png']
    assert snapshot(output/'mono') == {Path(*k.parts[1:]):v for k,v in saved.items() if k.parts[0]=='mono'}
    print('PASS font validation, path spaces, metadata isolation, PNG cleanup and single-theme rebuild')
    source('''#let blocks = range(1, 101).map(i => topic("T" + str(i), [条目])[#block(height: 55mm)[#i]])
#sheet(flow([Test], [], blocks), slides([Slides], [], range(1,102).map(i => slidecard(i,[Card],en:[Example]))), duplex: true)''')
    run(project)
    for theme in ('color', 'mono'):
        data = metrics(theme)
        ids = [code for row in data for code in row['codes']]
        assert ids == [f'T{i}' for i in range(1,101)] + [f'S{i}' for i in range(1,102)]
        assert data[-1]['page'] > 51 and data[-1]['density'] == 'empty'
        assert len([r for r in data if r['count']==2]) == 102
        assert [r['column'] for r in data] == list(range(1,len(data)+1))
    print('PASS auto flow, 100 topics, 101 slides, multi-page index, duplex, both themes',data[-1]['page'],'pages')
    source('''#sheet(full([Fit], [], [#block(height: 51em)[See #jump("L2-S3")]]),
        slides([Deck], [], (slidecard(3,[Slide],code:"L2-S3"),)), toc:true)''')
    run(project)
    data = metrics()
    assert data[-2]['codes'] == ['L2-S3']
    assert 9.5 < float(data[3]['size'].removesuffix('pt')) < 10.5 and data[3]['fill'] >= 99.9
    print('PASS intermediate font size, forward link and custom slide code')
    main.write_bytes((SKILL/'assets/guides.typ').read_bytes())
    run(project)
    for theme in ('color', 'mono'):
        rows = metrics(theme)
        assert len(rows) == 12 and rows[-1]['page'] == 4
        assert len({code for row in rows for code in row['codes']}) == 48
    print('PASS all four guides in both themes, 48 unique targets')

    starter = root/'starter'
    run('--init', starter)
    run(starter, 'mono')
    print('PASS minimal starter')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--archive', type=Path, help='Verify and test a packaged skill against this checkout')
    archive = parser.parse_args().archive
    with tempfile.TemporaryDirectory() as folder:
        root = Path(folder)
        if archive:
            files = subprocess.check_output(['git', 'ls-files', '-z', '--', '.'], cwd=SKILL)
            expected = {SKILL.name + '/' + name: SKILL/name for name in files.decode().split('\0') if name}
            with zipfile.ZipFile(archive) as z:
                members = [m for m in z.infolist() if not m.is_dir()]
                assert len(members) == len(expected) and {m.filename for m in members} == expected.keys(), 'Archive file list differs from checkout'
                for member in members:
                    data = z.read(member)
                    assert data == expected[member.filename].read_bytes(), member.filename
                    dest = root/member.filename
                    dest.parent.mkdir(exist_ok=True, parents=True)
                    dest.write_bytes(data)
            print('PASS archive matches checkout:', len(expected), 'files')
            SKILL = root/SKILL.name
            COMMAND[-1] = str(SKILL/'scripts'/Path(COMMAND[-1]).name)
        check(root)
