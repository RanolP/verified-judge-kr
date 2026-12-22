"""법령 커버리지 추산.

사용: python -X utf8 scripts/coverage.py <legalize-kr 경로>
예:   python -X utf8 scripts/coverage.py lk

분자
  verified  docs/results.md 표의 조문 열에 적힌 현행 조문('구 ...'와 '(세지 않음: ...)'은 뺀다).
            판례로 보정하고 규칙 고정 뒤 검증용·hold-out 판례로 확인한 조문이다. 같은 조문은 한 번만 센다.
  collected data/statutes/<법령>/<법령구분>/<조문>/ 디렉터리 수(원문만 모은 조문, 구 조문 포함).
분모
  legalize-kr kr/ 아래 모든 법령 파일의 조문 제목(`#... 제N조`, `제N조의M`) 수. 삭제 조문도 센다.
  세법: 국세기본법 제2조 제2호의 세법 + 국세기본법 + 지방세 4법(각 법률·시행령·시행규칙).
  법률 수는 법제처 현행법령 통계 값을 아래 상수로 적는다(스크립트로 가져오지 않는다).

docs/results.md 표에 영역을 추가하면 이 스크립트를 다시 돌려 커버리지 문단을 고친다.
표에 새 약칭이 나오면 ALIAS에 정식 디렉터리명을 더한다(모르는 이름은 오류로 멈춘다).
"""
import pathlib, re, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent

# 법제처 현행법령 통계 (https://www.moleg.go.kr/esusr/mpbStaSts/stastsList.es?mid=a10109040100&srch_csf_cd=120001)
MOLEG_DATE = '2026-12-02'
MOLEG_LAWS = 1728      # 법률
MOLEG_ALL = 5634       # 법률·대통령령·총리령·부령·기타(국회규칙 등), 자치법규 제외

TAX = {'국세기본법', '국세징수법', '소득세법', '법인세법', '상속세및증여세법', '부가가치세법', '개별소비세법',
       '주세법', '인지세법', '증권거래세법', '교육세법', '농어촌특별세법', '종합부동산세법',
       '교통ㆍ에너지ㆍ환경세법', '조세특례제한법', '국제조세조정에관한법률', '조세범처벌법',
       '조세범처벌절차법', '지방세기본법', '지방세법', '지방세징수법', '지방세특례제한법'}

ALIAS = {'상증세법': '상속세및증여세법', '조특법': '조세특례제한법', '퇴직급여법': '근로자퇴직급여보장법',
         '정보통신망법': '정보통신망이용촉진및정보보호등에관한법률'}

ART = re.compile(r'§(\d+)(?:의(\d+))?(?:~§(\d+)(?:의(\d+))?)?')


def table_cells():
    lines = (ROOT / 'docs' / 'results.md').read_text(encoding='utf-8').splitlines()
    in_table = False
    for l in lines:
        if l.startswith('| 영역 |') or l.startswith('| 참고 영역 |'):
            in_table = True
            continue
        if in_table:
            if l.startswith('|---'):
                continue
            if not l.startswith('|'):
                in_table = False
                continue
            yield l.split('|')[2].strip()


def expand(m):
    a, sa, b, sb = m.groups()
    if b is None:
        return [f'제{a}조' + (f'의{sa}' if sa else '')]
    a, b = int(a), int(b)
    if a == b:   # §47~§47의5
        return [f'제{a}조'] + [f'제{a}조의{k}' for k in range(2, int(sb) + 1)]
    return [f'제{k}조' for k in range(a, b + 1)]


def verified():
    out, law = set(), None
    for cell in table_cells():
        cell = cell.split(';')[0].replace('†', '').strip()
        if not cell or cell.startswith('(세지 않음:'):
            continue
        for seg in re.split(r',\s*', cell):
            seg = seg.replace(' 등', '').strip()
            name = re.match(r'(?:구 )?([가-힣ㆍ·]+?법(?:률)?)\s', seg + ' ')
            kind = '법률'
            if name and not name.group(1).startswith(('시행령', '시행규칙')):
                law = ALIAS.get(name.group(1), name.group(1))
            if re.search(r'(^| )시행령 ', seg):
                kind = '시행령'
            elif re.search(r'(^| )시행규칙 ', seg):
                kind = '시행규칙'
            if seg.startswith('구 ') or re.search(r'법 구 §', seg):
                continue
            for m in ART.finditer(seg):
                for a in expand(m):
                    out.add((law, kind, a))
    return out


def headings(text):
    return set(re.findall(r'^#+ (제\d+조(?:의\d+)?)', text, re.M))


def main(lk):
    kr = pathlib.Path(lk) / 'kr'
    files = [p for p in kr.rglob('*.md')]
    total = tax = 0
    for p in files:
        n = len(headings(p.read_text(encoding='utf-8')))
        total += n
        if p.parent.name in TAX:
            tax += n

    v = verified()
    for law, kind, a in sorted(v):
        # 같은 경로를 다른 법령ID가 쓰면 '법률(법률).md'처럼 갈라지므로 둘 다 본다.
        fs = [kr / law / f'{kind}.md', *(kr / law).glob(f'{kind}(*).md')]
        fs = [f for f in fs if f.exists()]
        if not fs:
            sys.exit(f'legalize-kr에 없는 법령: {law} {kind} (ALIAS 확인)')
        if not any(a in headings(f.read_text(encoding='utf-8')) for f in fs):
            sys.exit(f'현행 {law} {kind}에 {a}가 없음: README 표를 확인')
    vt = sum(law in TAX for law, _, _ in v)
    laws = {law for law, _, _ in v}

    st = ROOT / 'data' / 'statutes'
    collected = [p for p in st.glob('*/*/*') if p.is_dir()]

    pct = lambda a, b: f'{100 * a / b:.2f}%'
    print(f'legalize-kr: {len(files)} files, {total} 조문, 세법 {tax} 조문')
    print(f'verified: {len(v)} 조문 ({pct(len(v), total)}), 세법 {vt} ({pct(vt, tax)}), 법률 {len(laws)}/{MOLEG_LAWS} ({pct(len(laws), MOLEG_LAWS)})')
    print(f'collected: {len(collected)} 조문 ({pct(len(collected), total)}), 세법 '
          f'{sum(p.parent.parent.name in TAX for p in collected)}')
    print(f'법제처 {MOLEG_DATE}: 법률 {MOLEG_LAWS}, 법령 {MOLEG_ALL}')


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'lk')
