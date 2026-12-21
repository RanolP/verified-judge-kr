"""legalize-kr 이력에서 한 조문의 버전 목록(index.tsv)을 만든다. 조문 원문은 저장하지 않는다.

사용: python -X utf8 scripts/statute_versions.py <legalize-kr 경로> <법령파일> <조문> <출력 디렉터리>
예:   python -X utf8 scripts/statute_versions.py lk kr/법인세법/법률.md 제52조 data/statutes/법인세법/법률/제52조

legalize-kr 커밋 날짜는 의미가 없고(1970-01-01) 커밋 해시는 force-push로 바뀔 수 있으므로,
버전은 파일 frontmatter의 공포일자·공포번호·시행일자로 가리킨다. 조문 본문이 바뀐 버전만 한 줄로 남기고,
본문이 그대로인 이후 개정의 공포번호는 same_text_until 열에 적는다.

index.tsv 열: 공포일자, 공포번호, 시행일자, same_text_until, source(legalize-kr 안의 파일 경로),
article(조문), sha256(조문 본문 텍스트의 sha256; 본문이 없는 버전은 source·article·sha256이 빈칸).
본문은 scripts/statute_text.py로 로컬 legalize-kr 클론에서 꺼내 sha256과 대조한다.
"""
import subprocess, re, sys, pathlib, hashlib

HEADER = ['공포일자', '공포번호', '시행일자', 'same_text_until', 'source', 'article', 'sha256']


def git(repo, *a):
    return subprocess.run(['git', '-C', repo, *a], capture_output=True, text=True, encoding='utf-8').stdout


def frontmatter(t):
    return {k: (re.search(rf'^{k}: (.*)$', t, re.M) or [None, ''])[1].strip().strip("'")
            for k in ['공포일자', '공포번호', '시행일자']}


def extract_body(t, art):
    """법령 파일 전체 텍스트 t에서 조문 art의 본문(제목 줄 포함, strip)을 꺼낸다. 없으면 ''."""
    m = re.search(rf'^#+ {art} *(\(.*?\))?.*?$(.*?)(?=^#+ 제\d+조|^## |\Z)', t, re.M | re.S)
    return m.group(0).strip() if m else ''


def sha256(body):
    return hashlib.sha256(body.encode('utf-8')).hexdigest()


def main(repo, path, art, outdir):
    out = pathlib.Path(outdir); out.mkdir(parents=True, exist_ok=True)
    rows = []
    for c in reversed(git(repo, 'log', '--format=%H', '--', path).split()):
        t = git(repo, 'show', f'{c}:{path}')
        fm = frontmatter(t)
        body = extract_body(t, art)
        if rows and rows[-1]['text'] == body:
            rows[-1]['same'].append(fm['공포번호'])
            continue
        rows.append(dict(**fm, text=body, same=[]))

    with open(out / 'index.tsv', 'w', encoding='utf-8') as f:
        f.write('\t'.join(HEADER) + '\n')
        for r in rows:
            ref = [path, art, sha256(r['text'])] if r['text'] else ['', '', '']
            f.write('\t'.join([r['공포일자'], r['공포번호'], r['시행일자'], (r['same'] or [''])[-1], *ref]) + '\n')
    print(len(rows), 'versions')


if __name__ == '__main__':
    main(*sys.argv[1:5])
