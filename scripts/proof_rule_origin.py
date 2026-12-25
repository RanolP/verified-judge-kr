#!/usr/bin/env python3
"""증명(`theorem holding`)이 부르는 규칙의 근거(S1/S2/S3)와 목표·전제(T1/T2)를 세어 docs/proof_rule_origin.md를 쓴다.

사용(저장소 루트에서, 각 영역의 Rules 모듈 olean이 있어야 함):
  lake build $(python3 -c "import json;print(*[v['rules_module'] for v in json.load(open('docs/ledger_areas.json'))['areas'].values()])") VerifiedJudgeKr.CIT52.Rules
  python3 scripts/proof_rule_origin.py <추출 캐시.json>

캐시가 없으면 추출하고(영역 2개씩, 약 7분), 있으면 그대로 쓴다. 추출: 영역마다 증명이 있는 사건 파일을 임시 파일
하나로 이어 붙여 `lake env lean`으로 올리고, 각 `holding` 증명 항이 직접(규칙 보조정리를 거쳐) 부르는 규칙 상수와 주석을 뽑는다.
'확정' 값은 아래 READ_* 목록(사람이 아니라 작업 에이전트가 대장 문장을 읽고 정한 것)과 인용 판정 정규식에서 나온다.
"""
import collections, glob, json, os, random, re, subprocess, sys, tempfile

AREAS = json.load(open('docs/ledger_areas.json'))['areas']
# ledger_areas.json에 없는 영역(cit52)은 그 영역의 rules.json에서 읽는다.
for _p in glob.glob('docs/*/ledger'):
    _a = _p.split('/')[1]
    if _a not in AREAS:
        AREAS[_a] = json.load(open(f'docs/{_a}/rules.json'))
ONLY = []

EXTRACT = r'''
open Lean Elab Command in
partial def vjkCollect (env : Environment) (n : Name) (seen used : NameSet) : NameSet × NameSet := Id.run do
  let mut seen := seen.insert n
  let mut used := used
  let some ci := env.find? n | return (seen, used)
  let cs := ci.type.getUsedConstants ++ (match ci with
    | .thmInfo v => v.value.getUsedConstants
    | .defnInfo v => v.value.getUsedConstants
    | _ => #[])
  for c in cs do
    if seen.contains c then continue
    if (env.getModuleIdxFor? c).isNone then
      (seen, used) := vjkCollect env c seen used
    else if (`VJK).isPrefixOf c then
      let last := match c with | .str _ s => s | _ => ""
      if last.startsWith "eq_" || last.startsWith "match_" || last == "casesOn" || last == "rec"
          || last == "recOn" || last == "noConfusion" || last == "brecOn" then
        used := used.insert c.getPrefix
      else
        used := used.insert c
        match env.find? c with
        | some (.thmInfo _) => (seen, used) := vjkCollect env c seen used
        | _ => pure ()
  return (seen, used)

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut all : NameSet := {}
  for (n, _) in env.constants.map₂.toList do
    match n with
    | .str _ "holding" =>
      let used := (vjkCollect env n {} {}).2
      for c in used.toList do all := all.insert c
      IO.println s!"@P\t{n}\t{used.toList}"
    | _ => pure ()
  for c in all.toList do
    let some ci := env.find? c | continue
    let kind := match ci with
      | .ctorInfo v => s!"ctor:{v.induct}"
      | .inductInfo v => s!"ind:{v.ctors}"
      | .thmInfo _ => "thm"
      | .defnInfo _ => "def"
      | _ => "other"
    let d ← findDocString? env c
    IO.println s!"@D\t{c}\t{kind}\t{(d.getD "").replace "\n" " "}"
    match ci with
    | .inductInfo v =>
      for k in v.ctors do
        let d ← findDocString? env k
        IO.println s!"@D\t{k}\tctor:{c}\t{(d.getD "").replace "\n" " "}"
    | _ => pure ()
'''


def proved():
    out = {}
    for a in [x for x in AREAS if not ONLY or x in ONLY]:
        for f in sorted(glob.glob(f'docs/{a}/ledger/*.json')):
            d = json.load(open(f))
            for i in d['issues']:
                if i['status'] == 'proved':
                    out[(a, i['id'])] = (d, i)
    return out


def extract(tmp):
    proofs, docs = {}, {}
    by_area = {}
    for (a, _), (d, _i) in proved().items():
        by_area.setdefault(a, set()).add(d['module'])
    jobs = []
    for a, mods in by_area.items():
        imports, bodies = set(), []
        for m in sorted(mods):
            src = open(f"{AREAS[a]['lean_dir']}/Cases/{m}.lean").read()
            imports |= set(re.findall(r'^import .*$', src, re.M))
            bodies.append(re.sub(r'^import .*$\n?', '', src, flags=re.M))
        p = os.path.join(tmp, a + '.lean')
        open(p, 'w').write('\n'.join(sorted(imports)) + '\n' + '\n'.join(bodies) + EXTRACT)
        jobs.append((a, p))
    running = []
    def finish():
        a, pr, out = running.pop(0)
        rc = pr.wait()
        text = open(out).read()
        if rc:
            sys.exit(f'{a}: lean rc={rc}\n{text[:3000]}')
        for line in text.splitlines():
            x = line.split('\t')
            if x[0] == '@P':
                proofs[(a, x[1])] = [c.strip() for c in x[2].strip('[]').split(',') if c.strip()]
            elif x[0] == '@D':
                docs[x[1]] = {'kind': x[2], 'doc': x[3] if len(x) > 3 else ''}
    for a, p in jobs:
        out = p + '.out'
        running.append((a, subprocess.Popen(['lake', 'env', 'lean', p], stdout=open(out, 'w'),
                                            stderr=subprocess.STDOUT), out))
        if len(running) >= 2:
            finish()
    while running:
        finish()
    return proofs, docs


def cache(path):
    if not os.path.exists(path):
        with tempfile.TemporaryDirectory() as tmp:
            proofs, docs = extract(tmp)
        res = []
        for (a, iid), (d, i) in proved().items():
            m = d['module']
            # 쟁점의 namespace는 사건 파일의 '## 쟁점 <id> —' 머리말에서 읽는다(cit52는 '2-가' 같은 번호가 있다).
            src = open(f"{AREAS[a]['lean_dir']}/Cases/{m}.lean").read()
            ns = dict((x[1], x[0]) for x in re.findall(r'^namespace (I\S+)\n\n/-!\n## 쟁점 (\S+) ', src, re.M))
            used = proofs[(a, f"{AREAS[a]['lean_ns']}.Cases.{m}.{ns[iid]}.holding")]
            res.append({'area': a, 'id': iid, 'case': d['case'], 'used': used})
        json.dump({'proofs': res, 'docs': docs}, open(path, 'w'), ensure_ascii=False)
    return json.load(open(path))


# ── 읽고 정한 값 ─────────────────────────────────────────────
# S3: (근거 문장 번호, 이유). 전부 판결 원문 전문을 읽고 정했다.
# 원문을 읽고 S3에서 옮긴 것: 95누10150(시행령 요건을 일반 문장으로 말함 → S1), 93누74 두 쟁점(원심의 일반 정의를 수긍 → S2).
READ_S3 = {
    'acq7:64누84-1': ('s10', '원인 없는 등기가 남아 있어도 취득이 아니라는 말은 이 사건에 적용한 문장(원심 취지와 대법원의 적용)에만 있고 일반 문장이 없다'),
    'copyright:2015도3352-2': ('s19', "'기록에 의하면' 노래방 영업주들이 받은 허락은 인증을 전제로 한다는 이 사건 판단뿐이다"),
    'dui44:2002도4220-1': ('s6·s7', '시늉만 한 것이 불응이라는 말은 원심 판단(s6)과 그것을 수긍한 문장(s7)뿐이다'),
    'metro13:89누466-1': ('s8~s10', '계약이전으로 소속만 바꾼 이 사건 사무소는 지점 설치가 아니라는 적용 문장뿐이다'),
    'pit104:2011두18557-1': ('s26', '이 사건 사정 ①~④로 원고들이 예탁증서가 아니라 주식을 양도했다고 본 문장뿐이다'),
    'pit88:89누3175-1': ('s13·s16·s17', '이 사건 조합 탈퇴·임차인 지위 이전이 양도라는 적용 문장뿐이다'),
    'pit94:98두20018-3': ('s14', '이 사건 건설가계정은 토지의 일부라는 적용 문장뿐이다'),
    'pit_onehouse:95누17007-1': ('s9', '이 사건 이주자택지 분양권은 1세대1주택이 아니라는 원심 판단 수긍뿐이다'),
    'vat26:2003두13632-2': ('s10·s12', '주택은행장의 복권 업무가 대행이라는 원심 판단(s12)과 그 수긍(s10)뿐이다'),
    'gift2:96누5032-1': ('s11·s12', '95누13197은 보증금 출자비율이고, 증여가 확정되지 않았다는 말은 이 사건 적용 문장뿐이다'),
    'copyright:2010도4468-2': ('s10', '저작권법 문언은 허위표시 공표를 말할 뿐이고, 표지·소개문 게시가 공표가 아니라는 것은 이 사건 적용뿐이다'),
}
# 규칙이 조문 문언 그대로여서 S1
READ_STATUTE = set("""lux13:99두9919-2 acq7:94누4356-2 cit34:2007두10389-2 copyright:2017도18230-1 gift2:2001두10295-1
gift38:2011두18458-1 nts26:2002두9971-2 nts47:95누14602-2 nts47:95누15704-2 pit_onehouse:95누10723-1 pit_onehouse:95누10150-1 tort766:2011다54709-1
vat26:2000두4330-1 vat26:2003두13632-3 vat26:83누590-1 vat26:90누7272-3""".split())
# 문장 주변을 읽어 '인용 판례' S1로 본 것(정규식이 못 잡음)
READ_CITE = set("""acq7:85누1008-1 cit93:2015두50085-2  nts47:2018두34848-2
pit80:80누29-1 pit_onehouse:2008두2736-1
acq7:2003두7453-1 cit19:2006두1098-3 copyright:2010다66637-1 gift44:88누10916-1 lease3:87다카3093-1 vat17:2004두13844-1 vat6:96누5063-1 vat26:95누14428-2 nts15:95누13067-1 pit80:90누4655-1""".split())  # 끝 10건은 S2 원문을 읽다가 법리 문장에 붙은 인용을 보고 옮김
# 2차 원문 확인: S1로 돌렸던 128건 가운데 S2·S3로 옮긴 것, 애매, 못 읽음
MOVED_S2 = {
    'acq10:2012두1600-1': '95누4155는 간접비용 일반론이고 부수 시설물 설치비는 이 판결이 덧붙인 문장',
    'adm19:2009두23617-1': '2008두10461은 재조사 판결. 수인의무를 지운다는 말은 이 판결 것',
    'adm19:97누16329-1': "인용은 흡수설까지. 고지서의 '객관적 의미'대로 효력은 이 판결의 문장",
    'cit19:2005두9552-3': '96누17011은 자본전입 신주. 다시 재평가한 무상주는 이 판결 것',
    'cit28:2013두12645-1': '인용 판결은 비영리법인 소득의 과세 여부. 규정 적용 한정은 이 판결 것',
    'cit52:2013두12645-2': '위와 같은 규칙',
    'cit67:2000두3726-1': '97누19151·85누556은 매출누락 사외유출까지. 가수금 계상 부분이 없다',
    'pit127:2000두3726-1': '위와 같은 규칙',
    'copyright:2012도13748-1': '2009다80637은 링크가 복제·전송이 아니라는 것. 방조가 아니라는 말은 이 판결 것',
    'gift48:2007두26711-1': '2007두4438에서 그 문언을 찾지 못했고 이 판결의 해석 문장이 있다',
    'inh13:2012두720-1': '77누304는 가산·공제 계산. 이혼한 수증자의 공제 전 가액은 이 판결 것',
    'metro13:2007두26629-1': "조문의 '설립'만으로는 휴면법인 인수가 빠지는지 서지 않는다. 해석이 이 판결 것",
    'ntc9:2002두9971-1': '94누15189는 증액분만 무효까지. 확정분을 다시 못 다툰다는 말은 이 판결 것',
    'nts14:94누1234-1': '92다4581은 대상청구권. 경매 소득의 귀속은 이 판결 것',
    'nts22:97누18479-1': '91누5662는 당초 처분의 존속. 산출근거를 다시 적지 않아도 된다는 말은 이 판결 것',
    'nts81:2010두6083-2': '2008두10461은 명백한 자료의 뜻까지. 종전 조사 자료 제외는 이 판결 것',
    'pit104:2011두7557-1': "인용은 원칙 쪽이고 '그러나' 특별한 사정 부분은 이 판결 것",
    'pit127:2022두33507-1': '인용 판결에 그 규칙이 없다',
    'pit20:2010두29192-4': '2005헌바59 인용은 산업분류 의존까지(코퍼스에 없음). 매수인 지위 양도 포함은 이 판결 해석',
    'pit20:2012두3446-1': '91누8180은 지분환급금 지연손해금. 소송상 화해는 이 판결 것',
    'pit98:2010두22597-1': "인용은 권리확정주의. 양도시기 규정이 '예외 없는 일반원칙'이 아니라는 말은 이 판결 것",
    'pit98:96누525-1': '인용 판결들은 점유취득시효를 말하지 않는다',
    'pit98:99두165-1': '92누2967은 부담한 세액이 대가라는 것까지',
    'pit_onehouse:2006두16854-1': '2004두9456에 고가주택 판정이 없다. 이 판결의 해석',
    'prop107:2023두37315-1': '2005두15045는 사실상 소유자 일반론까지',
    'prop107:98두11458-2': '93누22043은 사실상 소유 일반론. 취소 판결 뒤 수익자라는 말은 이 판결 것',
    'wage36:2005도4462-1': '형법 제1조 제2항 문언에는 반의사불벌 조항이 없다. 적용한다는 해석은 이 판결 것',
}
AMBIG = """cit93:97누966-1 ltx106:2011두19963-1 lux13:2009두23938-1 nts14:2011두26046-1 nts15:2001두403-1 nts81:2016두49228-1
pit101:88누5228-1 pit17:2007두10211-1 pit80:80누29-1 pit_onehouse:2008두2736-1 vat17:2006두9900-1 vat21:99두9247-1 vat26:2026두30111-1
vat26:2003두13632-3""".split()
UNREAD = {
    'acq10:2013두11680-1': '2010두27592 없음(89누3960에는 단순교환 말이 없다)',
    'acq7:94누12241-1': '93누14158 없음',
    'adm19:2018두57490-2': '2010두9808 없음',
    'adm19:2018두57490-3': '2010두9808 없음',
    'copyright:2011도5835-3': '97다34839 없음',
    'nts47:2000두5944-2': '94누14551·96누18465 없음',
    'pit94:2013두10519-1': '2010두23408 없음',
    'pit98:98두9639-2': '94누6598 없음',
    'vat21:2007두18093-1': '2003두3642 없음',
    'acq7:94누4356-2': '구 지방세법 조문 원문을 못 열었다',
    'vat26:83누590-1': '구 부가가치세법 시행령 원문을 못 열었다',
    'gift2:2001두10295-1': '구 상속세법 §29의2 원문을 못 열었다',
}
# 근처에 '참조'가 있거나 판단 문장에 섞여 있지만 일반 법리는 이 판결 것이라 S2
READ_OWN = set("""adm19:2000두6657-1 cit19:85누821-2 cit19:88누3123-2 cit28:2013두12324-1 cit93:97누4005-1
copyright:2011도5835-2 pit101:2004두1261-1 pit104:2009두10840-1 pit127:85누451-3
traffic3:2016도21034-2 vat26:2007두15926-1 lux13:93누74-1 lux13:93누74-2""".split()) | set(MOVED_S2)
# 무작위 40건 표본(1차 T 규칙의 S1·T2에서 뽑음)을 읽은 결과
SAMPLE_S_WRONG = []
SAMPLE_T_WRONG = ['wage36:86도830-1', 'gift45:86누82-1', 'wage36:2006도300-1']

STAT = re.compile(r'제\s?\d+조|시행령|시행규칙|부칙|법률 제|[가-힣]법(?![리원])|별표|협약|조약|민법|상법')
CASE = re.compile(r'(?<!\d)(?:19|20)?\d{2}[가-힣]{1,3}\d+')
CITE = re.compile(r'(선고|당원|대법원|\d{2}[가-힣]{1,2}\d+)[^\n]{0,80}?참조')
REF = r'\b(?:hf|ha)\.\w+'


def bigrams(t):
    t = re.sub(r'\W', '', t)
    return {t[i:i + 2] for i in range(len(t) - 1)}


def cited(ledger, text):
    """법리 글과 가장 가까운 판결 문장(및 다음 문장 머리)이 판례를 인용하는가."""
    S, b = ledger['sentences'], bigrams(text)
    order = sorted(range(len(S)), key=lambda j: (-len(b & bigrams(S[j]['text'])) / max(1, len(b)), j))
    j = order[0]
    dj = next((z for z in order if S[z]['class'] == 'doctrine'), None)
    if dj is not None and len(b & bigrams(S[dj]['text'])) >= 0.7 * len(b & bigrams(S[j]['text'])):
        j = dj
    return bool(CITE.search(S[j]['text'] + ' ' + (S[j + 1]['text'][:80] if j + 1 < len(S) else '')))


def classify(data):
    rows = {}
    led = proved()
    rules = {a: json.load(open(f'docs/{a}/rules.json')).get('doctrines', {}) for a in AREAS}
    for p in data['proofs']:
        key = f"{p['area']}:{p['id']}"
        x, i = led[(p['area'], p['id'])]
        case, doc = p['case'], rules[p['area']]
        stat = other = False
        D = set(i.get('doctrines_used') or [])
        for u in p['used']:
            t = data['docs'].get(u, {}).get('doc') or ''
            D |= {q for q in re.findall(r'\[법리[ :]+([A-Za-z_]\w*)\]', t) if q in doc}
            stat |= bool(STAT.search(t))
            other |= any(c != case for c in CASE.findall(t))
        own = sorted(q for q in D if q in doc and set(doc[q]['sources']) == {case})
        ext = any(set(doc[q]['sources']) - {case} for q in D if q in doc)
        cand = bool(own) or not (stat or other or ext)
        ms = 'S1' if not cand else ('S2' if any(s['class'] == 'doctrine' for s in x['sentences']) else 'S3')
        incite = False
        cs = ms
        if cand:
            if key in READ_S3:
                cs = 'S3'
            elif key in READ_STATUTE:
                cs = 'S1'
            elif key in READ_OWN:
                cs = 'S2'
            elif key in READ_CITE or (own and all(cited(x, doc[q]['text']) for q in own)):
                cs, incite = 'S1', True
            else:
                cs = 'S2'
        n0 = len(set(re.findall(REF, i['proof'])))
        n = len(set(re.findall(REF, re.sub(r'have _ := (?:hf|ha)\.\w+', '', i['proof']))))
        t = 'T1' if n <= 1 else 'T2'
        rows[key] = dict(area=p['area'], id=p['id'], cand=cand, ms=ms, cs=cs, incite=incite, stat=stat, t=t, t0='T1' if n0 <= 1 else 'T2')
    return rows


def write_doc(rows):
    R = rows.values()
    N = len(rows)
    cnt = lambda f, v, rs=R: sum(r[f] == v for r in rs)
    pool = sorted((k for k, r in rows.items() if not r['cand'] and r['t0'] == 'T2'), key=lambda k: (rows[k]['area'], rows[k]['id']))
    sample = random.Random(20261225).sample(pool, 40)
    kept = [k for k in sample if rows[k]['t'] == 'T2']
    cand = [r for r in R if r['cand']]
    final_pool = sum(not r['cand'] and r['t'] == 'T2' for r in R)
    L = []
    w = L.append
    w('# 증명의 규칙 출처(S)와 목표·전제(T)\n')
    w(f'기준: `d7911d5e`의 대장(61개 영역, 증명 {N}건). 상태는 바꾸지 않았다. 재현: `scripts/proof_rule_origin.py`(사용법은 머리말).\n')
    w('## 분류 기준\n')
    w('- S1: 결론을 가르는 규칙에 조문이나 다른 판결의 근거가 있다. 판결이 앞선 판례를 인용하며 법리를 말한 것은 S1 "인용 판례".')
    w('- S2: 근거가 이 판결의 일반 법리 문장뿐이다. 조문 문구를 이 판결이 새로 해석한 것도 S2로 두었다(조문 문언 그대로인 규칙만 S1).')
    w('- S3: 근거가 이 판결의 적용 문장(이 사건 사정에 대한 결론, 원심 판단 수긍 포함)뿐이다.')
    w('- T1: 전제(Findings·Assessments) 하나에서 정의·규칙만 펴서 목표가 나온다. T2: 둘 이상을 조합한다.\n')
    w('**스크립트 값**: S는 증명이 부르는 규칙 상수의 주석과 `rules.json` doctrines로 정한다. 출처가 자기 판결뿐인 법리를 쓰거나 근거 표시가 없으면 후보(대장에 doctrine 문장이 있으면 S2, 없으면 S3), 나머지는 S1. T는 증명이 쓰는 `hf.*`·`ha.*`가 1개 이하면 T1(`have _ :=`로 적기만 한 것은 세지 않는다).\n')
    w('**확정 값**: 후보를 읽고 다시 정한 값. 후보가 아닌 것은 스크립트 값 그대로다.\n')
    w('## 합계\n')
    w('| | S1 | S2 | S3 | T1 | T2 | 합 |\n|---|---|---|---|---|---|---|')
    w(f"| 스크립트 | {cnt('ms','S1')} | {cnt('ms','S2')} | {cnt('ms','S3')} | {cnt('t','T1')} | {cnt('t','T2')} | {N} |")
    w(f"| 확정 | {cnt('cs','S1')} | {cnt('cs','S2')} | {cnt('cs','S3')} | {cnt('t','T1')} | {cnt('t','T2')} | {N} |\n")
    w(f"후보 {len(cand)}건의 확정 결과: S1 {cnt('cs','S1',cand)}(그중 인용 판례 {sum(r['incite'] for r in cand)}), S2 {cnt('cs','S2',cand)}, S3 {cnt('cs','S3',cand)}. "
      f"확정 S2 가운데 {sum(r['cs']=='S2' and r['stat'] for r in R)}건은 부르는 다른 규칙·조문 주석에 조문 표시도 있다(조문 해석이 이 판결뿐인 경우).\n")
    w('### 빼면 남는 수(확정 값)\n')
    w('| 빼는 것 | 빠짐 | 남음 |\n|---|---|---|')
    sets = {'S2': {k for k, r in rows.items() if r['cs'] == 'S2'}, 'S3': {k for k, r in rows.items() if r['cs'] == 'S3'},
            'T1': {k for k, r in rows.items() if r['t'] == 'T1'}}
    for names in (['S2'], ['S3'], ['T1'], ['S2', 'S3'], ['S2', 'T1'], ['S3', 'T1'], ['S2', 'S3', 'T1']):
        u = set().union(*(sets[n] for n in names))
        w(f"| {'+'.join(names)} | {len(u)} | {N - len(u)} |")
    w(f"\n겹침: S2∩T1 {len(sets['S2'] & sets['T1'])}, S3∩T1 {len(sets['S3'] & sets['T1'])}.\n")
    w('## 표본 오차\n')
    w(f"스크립트가 S1·T2로 둔 것에서 무작위 40건(seed 20261225)을 목표·증명·전제·규칙 주석으로 읽었다(판결 원문은 다시 읽지 않았다).")
    w(f"- S: 틀림 {len(SAMPLE_S_WRONG)}/40.")
    w(f"- T: 처음 규칙(`have _ :=`까지 셈)은 {len(SAMPLE_T_WRONG)}/40이 T1이었다({', '.join(SAMPLE_T_WRONG)}). 규칙을 고치고 새로 T1이 된 것은 모두 읽었다. "
      f"고친 규칙의 S1·T2({final_pool}건)에 남는 표본은 {len(kept)}건이고 틀림 0/{len(kept)}. 0건이어도 95% 상한은 약 {300/len(kept):.0f}%다.\n")
    w('## 읽은 범위와 못 읽은 범위\n')
    w(f"- 읽음: S 후보 {len(cand)}건 전부(법리 글과 가장 가까운 대장 문장. 애매한 것은 대장의 판단 문장 전체), T1 {cnt('t','T1')}건 전부(목표·전제·증명 첫머리), 표본 40건.")
    w(f"- 판결 원문: 1차에서 S3은 확정 9건과 원문을 읽고 S3에서 옮긴 3건의 판결 11건을 전문으로 읽었다. T1 {cnt('t','T1')}건은 전제 인용 주변 구절을 읽었다(전문 아님). "
      f"S2는 확정 227건과 원문을 읽고 S2에서 옮긴 10건의 법리 문장과 바로 뒤 70자를 읽었다(긴 문장은 가운데를 생략해 읽었고 전문은 아니다. cit28 2013두12324-1, pit127 87누102-1, wage36 2023도188-1은 원문에서 문장을 못 찾아 대장 문장으로 읽었다). "
      "T1 가운데 adm19 2007두18284-2, cit41 2016두64722-1, ntc9 83누22-1, cit52 2005두9552-2는 전제 인용이 하급심 문장이라 대법원 원문의 판단 구절을 읽었다. 원문을 읽고 T가 바뀐 것은 없다. S2에서는 10건을 S1 \"인용 판례\"로 옮겼다.")
    w(f"- 2차 원문 확인: 후보에서 S1로 돌리고 원문을 읽지 않았던 128건(규칙 116묶음과 조문 근거 9건). 규칙마다 이 판결의 가까운 문장과 인용된 판결의 가장 가까운 문장을 뽑아 읽고 일부는 낱말 검색을 더했다(인용 판결 전문을 다 읽은 것은 아니다). "
      f"결과: S1 유지 {128 - len(MOVED_S2) - 2 - len(AMBIG) - len(UNREAD)}, S2로 {len(MOVED_S2)}, S3로 2, 애매 {len(AMBIG)}, 못 읽음 {len(UNREAD)}. 애매·못 읽음은 S1에 남겨 두었다. 조문은 저장소 밖 현행 법령으로만 보았고 구법과 문언이 같은지는 확인하지 않았다.")
    w(f"- 애매({len(AMBIG)}, S1에 둠. 인용 근거가 규칙의 일부만 말하거나 유추를 거친다): {', '.join(k.replace(':', ' ') for k in AMBIG)}")
    w(f"- 못 읽음({len(UNREAD)}, S1에 둠): " + '; '.join(f"{k.replace(':', ' ')}({v})" for k, v in UNREAD.items()))
    w("- S2 무작위 30건(seed 20261226, 2차 확인 전의 S2 227건을 `area:id` 정렬해 `random.Random(20261226).sample`): 이 판결의 가장 가까운 법리 문장을 다시 읽고 조문·앞선 판결 근거를 찾았다(인용 판결은 열지 않았다). S1로 옮김 1(lux13 99두9919-2: 판결이 옮겨 적은 시행령 문언이 '활용되고 있는' 조경지를 말한다), 애매 1(vat26 82누312-1: 현행 시행령은 같은 취지이나 구 (타)목 원문을 못 열어 S2에 둠), 나머지 28은 S2 유지.")
    w("- 뽑힌 30건: cit67 89누8231-1, pit127 2015두2710-2, pit17 2026두30733-1, vat26 82누312-1, tort766 2013다201844-2, traffic3 99도3716-1, cit25 2005두8924-1, lux13 2017두56681-2, gift2 2018두65538-1, traffic3 2022도12175-1, nts22 79누145-1, pit127 2013두10267-1, ltx106 2011두5551-1, cit19 2008두2330-1, copyright 2011도5835-4, cit19 86누121-2, inh13 2008두13569-2, nts81 2014두8360-1, traffic3 2003도1895-1, adm19 83누112-1, nts81 2014두43257-2, metro13 2011두12726-1, ltx106 2013두10687-1, wage36 2023도188-1, lux13 99두9919-2, acq10 2009두23570-1, ltx106 2026두30417-1, pit104 91누8548-2, nts47 2015두46963-2, cit19 88누3123-2")
    ten = """acq7:2003두7453-1 cit19:2006두1098-3 copyright:2010다66637-1 gift44:88누10916-1 lease3:87다카3093-1 vat17:2004두13844-1 vat6:96누5063-1 vat26:95누14428-2 nts15:95누13067-1 pit80:90누4655-1""".split()
    skip = {*AMBIG, *UNREAD, *ten, 'pit_onehouse:95누10150-1', 'lux13:99두9919-2'}
    part = sorted(k for k, r in rows.items() if r['cand'] and r['cs'] == 'S1' and k not in skip)
    assert len(part) == 73, len(part)
    w(f"- 2차 확인에서 S1로 유지했지만 전문은 못 읽은 {len(part)}건(인용 판결은 가까운 문장만, 조문은 현행 문언만 봄): {', '.join(k.replace(':', ' ') for k in part)}")
    w(f"- 판결 원문 못 읽음: 그 밖에 후보가 아니었던 표본 40건: {', '.join(k.replace(':', ' ') for k in sorted(sample))}")
    w(f"- 못 읽음: 후보가 아닌 S1 {N - len(cand)}건과 T2 {cnt('t','T2')}건은 표본 밖을 읽지 않았다.")
    w('- S 후보의 S2·S3·S1은 대장의 문장으로 먼저 정하고 원문으로는 위 범위만 확인했다. 자기 판결뿐인 법리가 정말 결론을 가르는지(다른 근거 있는 규칙만으로 서는지)는 건별로 확인하지 않았다. S2·S3은 그만큼 많게 잡혔을 수 있다.')
    w('- "인용 판례"는 읽은 문장과 다음 문장의 `… 참조` 표기로 정했다(정규식. 원문을 읽고 옮긴 것은 인용이 그 법리 문장에 붙어 있는 것만). 인용이 바로 그 법리에 대한 것인지는 건마다 따지지 않았다. S1이 그만큼 많게 잡혔을 수 있다.')
    w('- T1은 전제가 하나이면 날짜·금액 계산이 끼어도 T1로 두었다. 목표가 가정(`→`)을 달고 있는 것도 전제 수에는 넣지 않았다.')
    w('- 후보가 아닌 S1의 조문 근거는 주석의 표시를 믿었고 조문 원문과 대조하지 않았다.\n')
    w('## 대장이 HEAD와 다른 쟁점\n')
    w('cit93·cit40·cit25·nts14·pit17의 일부 쟁점은 HEAD의 대장(주석·unproved 종류)이 `d7911d5e`와 다르다. 증명 여부가 바뀐 쟁점은 없어 위 수는 같다(proved 가운데 글이 다른 것: cit93 2016두42883-1, nts14 83누531-1).\n')
    w('## 사람이 정할 것\n')
    w('- S2·S3·T1을 증명으로 셀지.')
    w('- 조문 문구의 새 해석을 S2로 둔 기준이 맞는지(S1로 보면 S2가 줄어든다).')
    w('- T1에는 평가 전제가 결론과 거의 같은 것(cit52 "경제적 합리성", dui44 "기준치 초과 아님", nts39 "포괄 승계 아님")이 들어 있다.\n')
    w('## S3 전체\n')
    w('| 쟁점 | 근거 문장 | 이유 | T |\n|---|---|---|---|')
    for k, (sid, why) in READ_S3.items():
        w(f"| {k.replace(':', ' ')} | {sid} | {why} | {rows[k]['t']} |")
    w('\n## 2차 확인에서 S2로 옮긴 것\n')
    w('| 쟁점 | 이유 |\n|---|---|')
    for k, why in MOVED_S2.items():
        w(f"| {k.replace(':', ' ')} | {why} |")
    w('\n## 영역별 수\n')
    w('값은 `스크립트/확정`. T는 읽은 T1에서 바뀐 것이 없어 두 값이 같다.\n')
    w('| 영역 | 증명 | S1 | S2 | S3 | T1 | T2 |\n|---|---|---|---|---|---|---|')
    by = collections.defaultdict(list)
    for r in R:
        by[r['area']].append(r)
    for a in sorted(by):
        rs = by[a]
        c = ' | '.join(f"{cnt('ms', s, rs)}/{cnt('cs', s, rs)}" for s in ('S1', 'S2', 'S3'))
        w(f"| {a} | {len(rs)} | {c} | {cnt('t','T1',rs)} | {cnt('t','T2',rs)} |")
    for title, f in (('S2 전체(확정)', lambda r: r['cs'] == 'S2'), ('T1 전체(확정)', lambda r: r['t'] == 'T1'),
                     ('S1 "인용 판례"(후보에서 S1로 돌린 것)', lambda r: r['incite'])):
        w(f"\n## {title}: {sum(map(f, R))}건\n")
        for a in sorted(by):
            ids = sorted(r['id'] for r in by[a] if f(r))
            if ids:
                w(f"- **{a}** ({len(ids)}): {', '.join(ids)}")
    open('docs/proof_rule_origin.md', 'w').write('\n'.join(L) + '\n')
    for line in L[:60]:
        print(line)


def main():
    rows = classify(cache(sys.argv[1]))
    for k in [*READ_S3, *READ_STATUTE, *READ_CITE, *READ_OWN, *AMBIG, *UNREAD]:
        assert rows[k]['cand'], k
    assert all(rows[k]['cs'] == 'S1' for k in [*AMBIG, *UNREAD])
    assert all(rows[k]['cs'] == 'S2' for k in MOVED_S2)
    write_doc(rows)


if __name__ == '__main__':
    main()
