"""legalize-kr 이력에서 한 조문의 버전별 원문을 꺼낸다.

사용: python -X utf8 scripts/statute_versions.py <legalize-kr 경로> <법령파일> <조문> <출력 디렉터리>
예:   python -X utf8 scripts/statute_versions.py lk kr/법인세법/법률.md 제52조 data/statutes/법인세법/법률/제52조

legalize-kr 커밋 날짜는 의미가 없고(1970-01-01) 커밋 해시는 force-push로 바뀔 수 있으므로,
버전은 파일 frontmatter의 공포일자·공포번호·시행일자로 가리킨다. 조문 본문이 바뀐 버전만 파일로 남기고,
본문이 그대로인 이후 개정의 공포번호는 index.tsv의 same_text_until 열에 적는다.
"""
import subprocess, re, sys, pathlib

repo, path, art, outdir = sys.argv[1:5]
out = pathlib.Path(outdir); out.mkdir(parents=True, exist_ok=True)

def git(*a):
    return subprocess.run(['git', '-C', repo, *a], capture_output=True, text=True, encoding='utf-8').stdout

rows = []
for c in reversed(git('log', '--format=%H', '--', path).split()):
    t = git('show', f'{c}:{path}')
    fm = {k: (re.search(rf'^{k}: (.*)$', t, re.M) or [None, ''])[1].strip().strip("'")
          for k in ['공포일자', '공포번호', '시행일자']}
    m = re.search(rf'^#+ {art} *(\(.*?\))?.*?$(.*?)(?=^#+ 제\d+조|^## |\Z)', t, re.M | re.S)
    body = m.group(0).strip() if m else ''
    if rows and rows[-1]['text'] == body:
        rows[-1]['same'].append(fm['공포번호'])
        continue
    rows.append(dict(**fm, text=body, same=[]))

with open(out / 'index.tsv', 'w', encoding='utf-8') as f:
    f.write('공포일자\t공포번호\t시행일자\tfile\tsame_text_until\n')
    for r in rows:
        name = f"{r['공포일자']}_{r['공포번호']}.md" if r['text'] else ''
        if r['text']:
            (out / name).write_text(
                f"---\n공포일자: {r['공포일자']}\n공포번호: '{r['공포번호']}'\n시행일자: {r['시행일자']}\n"
                f"출처: legalize-kr {path}\n---\n\n{r['text']}\n", encoding='utf-8')
        f.write(f"{r['공포일자']}\t{r['공포번호']}\t{r['시행일자']}\t{name}\t{(r['same'] or [''])[-1]}\n")
print(len(rows), 'versions')
