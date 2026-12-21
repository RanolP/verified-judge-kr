"""index.tsv가 가리키는 조문 버전의 본문을 로컬 legalize-kr 클론에서 꺼내 sha256을 대조한다.

사용: python -X utf8 scripts/statute_text.py <legalize-kr 경로> <조문 디렉터리 또는 index.tsv> <공포번호>
예:   python -X utf8 scripts/statute_text.py lk data/statutes/법인세법/법률/제52조 07838

공포번호는 앞의 0 유무와 상관없이 받는다. 해당 버전이 index.tsv에 없으면 same_text_until 범위에
속하는 개정(본문이 같은 버전)인지 보고, 그 경우 앞선 본문 행을 쓴다(법령 파일에서 개정 판을 찾지는 않는다).
sha256이 다르면 비정상 종료한다(legalize-kr 이력이 바뀌었거나 추출 규칙이 달라진 것).

함수: load_index(path), find_row(rows, no), statute_text(repo, row) → 본문(str, sha256 검증됨).
"""
import csv, pathlib, subprocess, sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from statute_versions import frontmatter, extract_body, sha256, git


def load_index(path):
    p = pathlib.Path(path)
    if p.is_dir():
        p = p / 'index.tsv'
    with open(p, encoding='utf-8', newline='') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def find_row(rows, no):
    no = no.lstrip('0')
    for r in rows:
        if r['공포번호'].lstrip('0') == no:
            return r
    return None


def statute_text(repo, row):
    """row(index.tsv 한 줄)의 버전을 legalize-kr 이력에서 공포번호로 찾아 본문을 돌려준다. sha256 불일치면 ValueError."""
    if not row['sha256']:
        raise ValueError(f"{row['공포번호']}: 본문이 없는 버전(source·sha256 빈칸)")
    src, art, no = row['source'], row['article'], row['공포번호']
    for c in git(repo, 'log', '--format=%H', '--', src).split():
        t = git(repo, 'show', f'{c}:{src}')
        if frontmatter(t)['공포번호'] != no:
            continue
        body = extract_body(t, art)
        if sha256(body) == row['sha256']:
            return body
    raise ValueError(f"{src} {art} 공포번호 {no}: sha256 {row['sha256']}와 일치하는 본문을 legalize-kr에서 찾지 못함")


if __name__ == '__main__':
    repo, idx, no = sys.argv[1:4]
    rows = load_index(idx)
    row = find_row(rows, no)
    if row is None:
        sys.exit(f'index.tsv에 공포번호 {no} 없음(same_text_until 열로 본문이 같은 버전인지 확인)')
    try:
        print(statute_text(repo, row))
    except ValueError as e:
        sys.exit(str(e))
