"""판결문 문장 대장(ledger) 공용 함수.

대장은 판결문 `## 판례내용`의 모든 문장을 번호(s1, s2, …)와 함께 그대로 담는다.
`## 참조조문`의 줄은 편집자가 붙인 것이므로 m1, m2, …로 따로 담는다(class는 meta 고정).
하급심 판결문이 있으면 같은 대장에 원심은 a1, a2, …, 제1심은 b1, b2, …로 담는다(`lower_sources`).
문장 분리는 이 스크립트가 기계적으로 하고, 에이전트는 문장 글자를 고치지 못한다.
"""
import hashlib, json, os, pathlib, re, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent.parent
PK = pathlib.Path(os.environ.get('PRECEDENT_KR', '/home/user/legalize-kr/precedent-kr'))

CLASSES = ['fact', 'lower', 'law', 'doctrine', 'claim', 'judgment', 'procedure', 'other', 'meta']
CLASS_KO = {
    'fact': '인정사실', 'lower': '원심의 인정·판단 소개', 'law': '법령', 'doctrine': '법리',
    'claim': '당사자 주장', 'judgment': '판단', 'procedure': '절차·주문·당사자 표시', 'other': '기타',
    'meta': '참조조문(편집자 표기)',
}

_CHO = ['G', 'Kk', 'N', 'D', 'Tt', 'R', 'M', 'B', 'Pp', 'S', 'Ss', '', 'J', 'Jj', 'Ch', 'K', 'T', 'P', 'H']
_JUNG = ['a', 'ae', 'ya', 'yae', 'eo', 'e', 'yeo', 'ye', 'o', 'wa', 'wae', 'oe', 'yo', 'u', 'wo', 'we',
         'wi', 'yu', 'eu', 'ui', 'i']
_JONG = ['', 'k', 'kk', 'ks', 'n', 'nj', 'nh', 't', 'l', 'lk', 'lm', 'lb', 'ls', 'lt', 'lp', 'lh', 'm',
         'p', 'ps', 's', 'ss', 'ng', 'j', 'ch', 'k', 't', 'p', 'h']


def romanize(s):
    out = []
    for ch in s:
        o = ord(ch)
        if 0xAC00 <= o <= 0xD7A3:
            o -= 0xAC00
            syl = _CHO[o // 588] + _JUNG[(o % 588) // 28] + _JONG[o % 28]
            out.append(syl[0].upper() + syl[1:])
        elif ch.isascii() and ch.isalnum():
            out.append(ch)
        elif ch.isascii():
            out.append('_')
        else:
            out.append(f'u{o:x}')
    return ''.join(out)


def module_name(case):
    """사건번호 → Lean 모듈 이름(ASCII). 예: 2008두150 → C2008Du150"""
    return 'C' + romanize(case)


def find_judgment(case, hint=None):
    """사건번호로 precedent-kr 파일을 찾는다. hint는 '세무/대법원' 같은 하위 경로."""
    roots = [PK / hint] if hint else []
    roots.append(PK)
    for r in roots:
        hits = sorted(r.rglob(f'*_{case}.md')) or sorted(r.rglob(f'*_{case}_*.md'))
        if hits:
            return hits[0]
    return None


def _split_line(line):
    """한 줄을 문장으로 나눈다. 괄호 밖의 '다.' '까?' 뒤 공백에서 자른다."""
    out, depth, start, i, n = [], 0, 0, 0, len(line)
    while i < n:
        ch = line[i]
        if ch in '([（「『':
            depth += 1
        elif ch in ')]）」』':
            depth = max(0, depth - 1)
        elif ch in '.?' and depth == 0 and i > 0 and line[i - 1] in '다까요음함임됨' \
                and i + 1 < n and line[i + 1].isspace():
            out.append(line[start:i + 1])
            start = i + 1
        i += 1
    out.append(line[start:])
    return [s.strip() for s in out if s.strip()]


def split_judgment(path, prefix='s'):
    """판결문 파일 → (메타, 문장 목록). 문장은 원문 그대로(양끝 공백만 제거)."""
    raw = pathlib.Path(path).read_text(encoding='utf-8')
    meta = {}
    m = re.match(r'---\n(.*?)\n---\n', raw, re.S)
    if m:
        for ln in m.group(1).splitlines():
            if ':' in ln:
                k, v = ln.split(':', 1)
                meta[k.strip()] = v.strip().strip("'")
    sections = dict(re.findall(r'^## (\S+)\n(.*?)(?=^## |\Z)', raw, re.S | re.M))
    sents = []
    if prefix == 's':
        for i, ln in enumerate([l.strip() for l in sections.get('참조조문', '').splitlines() if l.strip()], 1):
            sents.append({'id': f'm{i}', 'text': ln, 'class': 'meta'})
    body = sections.get('판례내용', '')
    k = 0
    for ln in re.split(r'\n|<br\s*/?>', body):
        for s in _split_line(ln):
            k += 1
            sents.append({'id': f'{prefix}{k}', 'text': s, 'class': None})
    squash = lambda t: re.sub(r'\s+|<br\s*/?>', '', t)
    assert squash(''.join(s['text'] for s in sents if s['id'][0] != 'm')) == squash(body), path
    return meta, sents, hashlib.sha256(raw.encode('utf-8')).hexdigest()


def norm(t):
    return re.sub(r'\s+', ' ', t).strip()


def load_json(p):
    p = pathlib.Path(p) if isinstance(p, str) else p  # snapshot.SnapshotPath는 그대로 쓴다
    try:
        return json.loads(p.read_text(encoding='utf-8'))
    except json.JSONDecodeError as e:
        sys.exit(f'{p}: JSON 오류: {e}')


def dump_json(p, obj):
    p = pathlib.Path(p) if isinstance(p, str) else p
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(obj, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
