#!/usr/bin/env python3
"""대장에서 영역별 ledger_summary.json, docs/ledger_progress.md, docs/metrics.svg, README.md의 수치를 다시 만든다.

사용: python3 scripts/update_stats.py             # 작업 트리의 대장으로 만든다
      python3 scripts/update_stats.py --staged    # pre-commit: index의 대장으로 만들어 stage한다
      python3 scripts/update_stats.py --merge     # pre-merge-commit: stage한 것이 있으면 merge를 멈춘다
      python3 scripts/update_stats.py --warn post-commit|post-rewrite
                                                  # HEAD의 수가 대장과 어긋나면 알리기만 한다

README에서는 `<!-- stats:이름 -->`과 `<!-- /stats:이름 -->` 사이만 바꾼다.
"""
import argparse, os, pathlib, re, subprocess, sys, tempfile
from collections import Counter

sys.dont_write_bytecode = True
ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path[:0] = [str(ROOT / 'scripts'), str(ROOT / 'scripts' / 'ledger')]
from snapshot import Snapshot

# README 표의 행(세트 묶음)과 열. 수를 더할 때는 COLUMNS와, 새 자료를 읽어야 하면 collect()를 고친다.
ROWS = [('보정용', ['calibration']), ('검증용', ['validation']), ('hold-out', ['holdout']),
        ('1세대1주택 별도 세트', ['holdout2', 'post_validation', 'post_holdout']),
        ('이전(transfer) 시험', ['transfer'])]
COLUMNS = [('쟁점', 'issues'), ('옛 재현', 'old'), ('새 구조: 증명됨', 'proved'),
           ('판단 전제 없이', 'proved_pure'), ('받은 판단 전제 수', 'assessments')]


def areas():
    from common import load_json
    return ['cit52'] + load_json(ROOT / 'docs' / 'ledger_areas.json')['order']


def write_summaries():
    from common import dump_json
    from summary import summarize
    for area in areas():
        d = ROOT / 'docs' / area
        if (d / 'rules.json').exists() or (d / 'ledger_summary.json').exists():
            try:
                dump_json(d / 'ledger_summary.json', summarize(area)[0])
            except Exception:
                print(f'영역 {area} 집계 실패', file=sys.stderr)
                raise


def collect():
    """이전을 마친 영역의 (영역 수, 세트별 합계)."""
    from common import load_json
    n, sets = 0, {}
    for area in areas():
        d = ROOT / 'docs' / area
        if not (d / 'ledger_summary.json').exists():
            continue
        summary = load_json(d / 'ledger_summary.json')
        if summary['pending_cases']:
            continue
        n += 1
        for name, counts in summary['sets'].items():
            sets.setdefault(name, Counter()).update(counts)
        if (d / 'old_results.json').exists():
            for name, old in load_json(d / 'old_results.json').items():
                sets.setdefault(name, Counter())['old'] += old['calibrated']
    unknown = set(sets) - {s for _, names in ROWS for s in names}
    if unknown:
        sys.exit(f'README 표에 없는 세트: {sorted(unknown)} (scripts/update_stats.py의 ROWS)')
    return n, sets


def readme_blocks():
    n, sets = collect()
    total = sum(sets.values(), Counter())
    rows = [(label, sum((sets.get(s, Counter()) for s in names), Counter())) for label, names in ROWS]
    table = ['| 세트 | ' + ' | '.join(h for h, _ in COLUMNS) + ' |', '|---|' + '---:|' * len(COLUMNS)]
    table += [f'| {label} | ' + ' | '.join(f'{c[k]:,}' for _, k in COLUMNS) + ' |'
              for label, c in rows + [('합계', total)]]
    note = (f'증명됨 {total["proved"]:,}건 중 {total["proved_weak"]:,}건은 결론보다 약한 목표다(요건 일부만 증명했거나, 막는 사유가 없다는 것까지는 증명하지 않음). '
            f'미증명은 {total["unproved"]:,}건이다.')
    return {'areas': str(n), 'table': '\n' + '\n'.join(table) + '\n', 'note': f'\n{note}\n'}


def marker(name):
    return re.compile(f'(<!-- stats:{name} -->)(.*?)(<!-- /stats:{name} -->)', re.S)


def fill(text, blocks):
    for name, body in blocks.items():
        text, found = marker(name).subn(lambda m: m[1] + body + m[3], text)
        if not found:
            sys.exit(f'README.md에 stats:{name} 표시가 없다')
    return text


def generate():
    import progress, render_metrics_svg
    write_summaries()
    progress.main()
    metrics = render_metrics_svg.collect_metrics(render_metrics_svg.resolve_sources(
        argparse.Namespace(fetch=False, precedent_kr=None)))
    render_metrics_svg.OUT.write_text(render_metrics_svg.render_svg(metrics), encoding='utf-8')
    readme = ROOT / 'README.md'
    readme.write_text(fill(readme.read_text(encoding='utf-8'), readme_blocks()), encoding='utf-8')


def git(*args, data=None):
    return subprocess.run(['git', *args], cwd=ROOT, input=data, capture_output=True, check=True).stdout


def follow(path, old, new):
    """stage한 새 내용을 작업 트리에도 옮긴다. stage하지 않은 수정은 그대로 둔다."""
    f = ROOT / path
    if not f.exists():
        if old is None:
            f.write_bytes(new)
    elif f.read_bytes() == old:
        f.write_bytes(new)
    elif path == 'README.md':
        # 표시 밖에 수정이 있으면, 표시 안이 stage한 것과 같던 구역만 바꾼다.
        text, before, after = f.read_text(encoding='utf-8'), old.decode(), new.decode()
        for name in ('areas', 'table', 'note'):
            pat = marker(name)
            was, now = pat.search(before)[0], pat.search(after)[0]
            text = pat.sub(lambda m: now if m[0] == was else m[0], text)
        f.write_text(text, encoding='utf-8')


def relevant(changed):
    return any(p == 'README.md' or p.startswith('scripts/')
               or p in ('docs/metrics.svg', 'docs/ledger_progress.md', 'docs/strict_count/issues.tsv')
               or p.startswith('docs/') and p.endswith('.json') for p in changed)


def changed_paths(*args):
    return git(*args, '--name-only', '--no-renames', '-z').decode().split('\0')


def generate_snapshot(rev, out):
    """index(rev 'index')나 커밋의 내용으로 만들어, 만든 파일을 out에 쓴다. out의 스크립트가 부른다."""
    global ROOT
    import common, progress, render_metrics_svg, summary
    snapshot = Snapshot(None if rev == 'index' else rev)
    ROOT = common.ROOT = progress.ROOT = summary.ROOT = render_metrics_svg.ROOT = snapshot.root()
    render_metrics_svg.DOCS = ROOT / 'docs'
    render_metrics_svg.SOURCES_JSON = ROOT / 'docs' / 'metrics_sources.json'
    render_metrics_svg.OUT = ROOT / 'docs' / 'metrics.svg'
    generate()
    for path, data in snapshot.written.items():
        (out / path).parent.mkdir(parents=True, exist_ok=True)
        (out / path).write_bytes(data)


def outdated(rev):
    """index(rev None)나 커밋에서 다시 만들면 달라지는 생성물 [(경로, 지금 내용, 새 내용)]."""
    source = Snapshot(rev, ROOT)
    with tempfile.TemporaryDirectory(prefix='vjk_stats_') as td:
        tree = pathlib.Path(td).resolve()
        # 생성 스크립트도 그 index나 커밋의 것을 돌린다. 자료는 꺼내지 않고 git에서 읽는다.
        for path in source.files:
            if path.startswith('scripts/'):
                (tree / path).parent.mkdir(parents=True, exist_ok=True)
                (tree / path).write_bytes(source.read(path))
        run = subprocess.run([sys.executable, str(tree / 'scripts' / 'update_stats.py'), '--from', rev or 'index', td],
                             cwd=ROOT, capture_output=True, text=True)
        if run.returncode:
            sys.exit('수치 생성 실패.\n' + run.stderr.replace(f'{tree}/', ''))
        updates = []
        for path in ['README.md', 'docs/metrics.svg', 'docs/ledger_progress.md'] + [
                p.relative_to(tree).as_posix() for p in sorted(tree.glob('docs/*/ledger_summary.json'))]:
            old = source.read(path) if path in source.files else None
            new = (tree / path).read_bytes()
            if new != old:
                updates.append((path, old, new))
    return updates


def checked_tree_file():
    """pre-commit이 마지막으로 수를 맞춘 tree. post-commit이 같은 tree를 다시 계산하지 않게 한다."""
    return ROOT / git('rev-parse', '--git-path', 'vjk-stats-checked').decode().strip()


def warn(hook):
    if hook == 'post-commit':
        # rebase 중의 커밋은 post-rewrite가 끝에서 한 번 본다.
        if (ROOT / git('rev-parse', '--git-path', 'rebase-merge').decode().strip()).exists():
            return
        if not relevant(changed_paths('diff-tree', '-r', '--root', '--no-commit-id', '-m', '--first-parent', 'HEAD')):
            return
        mark = checked_tree_file()
        if mark.exists() and mark.read_bytes() == git('rev-parse', 'HEAD^{tree}'):
            return
    updates = outdated('HEAD')
    if updates:
        print(f'{hook}: HEAD의 수가 대장과 어긋난다({", ".join(path for path, _, _ in updates)}).\n'
              '`python3 scripts/update_stats.py`를 돌려 커밋한다.', file=sys.stderr)


def staged(merge=False):
    if not relevant(changed_paths('diff', '--cached')):
        return
    updates = outdated(None)
    if updates:
        stage(updates, merge)
    checked_tree_file().write_bytes(git('write-tree'))


def stage(updates, merge):
    names = ', '.join(path for path, _, _ in updates)
    # `git commit <경로>`의 임시 index에 더한 파일은 진짜 index에 남지 않아, 커밋 뒤 되돌림이 stage된다.
    if os.path.basename(os.environ.get('GIT_INDEX_FILE', '')).startswith('next-index-'):
        sys.exit(f'pre-commit: 수치를 다시 stage해야 하는데 `git commit <경로>`에서는 할 수 없다({names}).\n'
                 '`git add <경로>` 뒤에 경로 없이 `git commit`한다.')
    for path, old, new in updates:
        sha = git('hash-object', '-w', '--stdin', data=new).decode().strip()
        git('update-index', '--add', '--cacheinfo', f'100644,{sha},{path}')
        follow(path, old, new)
    print(f'pre-commit: 다시 계산해 stage함: {names}')
    # git은 pre-merge-commit보다 먼저 merge의 tree를 만들어서, 여기서 stage한 것은 그 커밋에 들어가지 않는다.
    if merge:
        sys.exit('pre-merge-commit: merge를 멈춘다. `git commit`으로 마치면 위 파일이 merge 커밋에 들어간다.')


if __name__ == '__main__':
    if '--from' in sys.argv[1:]:
        generate_snapshot(sys.argv[2], pathlib.Path(sys.argv[3]))
    elif '--warn' in sys.argv[1:]:
        warn(sys.argv[2])
    elif '--merge' in sys.argv[1:]:
        staged(merge=True)
    elif '--staged' in sys.argv[1:]:
        staged()
    else:
        generate()
