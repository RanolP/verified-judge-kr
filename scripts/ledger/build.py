"""에이전트 주석(annotation)을 대장에 합치고 검사한 뒤 Lean 판례 파일을 만든다.

사용: python3 scripts/ledger/build.py <영역> <사건번호> [주석.json]
  주석.json이 있으면 대장(docs/<영역>/ledger/<사건번호>.json)에 합친다. 없으면 대장만으로 다시 만든다.

주석 형식:
{
 "classes": {"fact": ["s5", "s7-s9"], "judgment": ["s10"], …},   # 모든 s문장을 빠짐없이 하나의 분류에
 "issues": [{
   "id": "97누13184-1",
   "court_conclusion": "deny",                    # rules.json의 goals 키
   "conclusion": {"src": "s9", "quote": "…"},     # 법원이 결론을 말한 문장
   "findings":    [{"name": "f1", "src": "s9", "quote": "…", "prop": "w.form = .transfer"}],
   "assessments": [{"name": "a1", "src": "s9", "quote": "…", "prop": "¬ w.rational"}],
   "goal": "Denied w",
   "doctrines_used": ["rationality"],            # 증명이 실제로 기대는 법리만
   "strength": {"reviewed": "2027-01", "goal_matches": "…", "basis_law": ["…"]},   # strength.py 머리말
   "status": "proved" | "unproved",
   "proof": "Lean 전술 줄들",                     # status = proved일 때
   "model": "World.base에서 바꿀 필드 줄들",       # 가정을 만족하는 모델
   "consistent_proof": "(선택) Lean 전술",
   "unproved_kind": "no_facts|vocab_gap|rule_gap|rule_conflict|court_undetermined|circular|other",
   "unproved_reason": "…",
   "partial": {"goal": "TypeMet w ∧ ¬ w.rational", "proof": "…"}   # (선택) 미증명일 때 증명되는 부분
 }]
}

검사(하나라도 어기면 실패):
 1. 모든 s문장에 분류가 하나씩 있다. 문장 글자는 원문과 같다(원문 저장소가 있으면 다시 잘라 대조).
 2. 모든 quote는 src 문장의 부분 문자열이다(공백 정규화).
 3. findings의 src는 fact·lower·meta·judgment 분류 문장이다(판단 문장 안의 사실 구절은 quote로 집는다).
    당사자 주장(claim)·법령·법리 문장은 인정사실의 출처가 될 수 없다.
    src가 "whole"이면 prop이 whole_text_fields의 `= none`이어야 한다.
 4. findings의 prop에는 평가적 술어·규칙 술어가 나오지 않는다(원자 사실만).
 5. goal은 court_conclusion에 허용된 목표 가운데 하나다.
 6. proof·model에 sorry, axiom, native_decide 등이 없다.
 7. 하급심 문장(a…: 원심, b…: 제1심)을 출처로 쓰는 명제에는 accepted가 있다.
    {"how": "affirmed", "src": "s12", "quote": "…"}   # 상급심이 그 인정을 수긍한 구절
    {"how": "undisturbed", "note": "…"}                # 상고이유로 다투어지지 않았고 파기되지 않았다는 설명
    상급심이 파기했거나 받아들이지 않은 인정은 쓸 수 없다.
"""
import re, sys
from common import *

BANNED = ['sorry', 'axiom', 'admit', 'native_decide', 'unsafe', 'implemented_by', 'opaque', 'ofReduceBool',
          'set_option', 'macro', 'elab', 'open ', 'import ', 'theorem ', 'instance ', 'end ', 'namespace ',
          # 규칙이 결론을 모르는 부분(opaque). 대장이 전제·가정으로 받으면 그 상한이 풀린다.
          'Undetermined']
# 모르는 값을 담는 가려진 필드와 상수. 전제가 값을 말하면 미정이어야 할 결론이 어느 쪽으로든 증명된다.
HIDDEN = re.compile(r'undetermined[A-Za-z0-9_]*|unknown(Listing|Measure|Dominated|Before|StateException)')
SET_KO = {'calibration': '보정용', 'validation': '검증용(사후 검증)', 'holdout': 'hold-out(사후 검증)',
          'holdout2': '두 번째 hold-out(사후 검증)', 'post_holdout': '옛 hold-out(사후 검증)',
          'post_validation': '옛 검증용(사후 검증)', 'transfer': '이전 시험(사후 검증)'}


UNPROVED_KINDS = {
    'no_facts': '판결문에 필요한 인정사실·판단 문장이 없음',
    'vocab_gap': '사실은 있으나 규칙의 어휘로 옮길 수 없음',
    'rule_gap': '규칙이 이 쟁점의 법리를 담고 있지 않음',
    'rule_conflict': '규칙이 법원과 반대 결론을 냄',
    'court_undetermined': '법원이 결론을 내지 않음(파기환송 등)',
    'circular': '다툰 판단을 그대로 전제로 받아야만 증명됨',
    'other': '그 밖',
}


class Bad(Exception):
    pass


def expand(ids):
    out = []
    for x in ids:
        m = re.fullmatch(r'([sab])(\d+)-\1(\d+)', x)
        if m:
            out += [f'{m.group(1)}{i}' for i in range(int(m.group(2)), int(m.group(3)) + 1)]
        else:
            out.append(x)
    return out


def merge(led, ann):
    cls = {}
    for c, ids in ann.get('classes', {}).items():
        if c not in CLASSES or c == 'meta':
            raise Bad(f'알 수 없는 분류 {c}')
        for i in expand(ids):
            if i in cls:
                raise Bad(f'{i}에 분류가 둘: {cls[i]}, {c}')
            cls[i] = c
    for s in led['sentences']:
        if s['id'][0] != 'm':
            if s['id'] in cls:
                s['class'] = cls.pop(s['id'])
            elif s.get('class') is None:
                raise Bad(f'{s["id"]}에 분류가 없음')
    if cls:
        raise Bad(f'없는 문장 번호: {sorted(cls)}')
    old = {i['id']: i for i in led['issues']}
    new = []
    for it in ann['issues']:
        if it['id'] not in old:
            raise Bad(f'쟁점 목록에 없는 id {it["id"]}')
        base = {k: old[it['id']].get(k) for k in ('id', 'set', 'old_expect', 'old_note')}
        base.update({k: v for k, v in it.items() if k not in ('set', 'old_expect', 'old_note')})
        new.append(base)
    if {i['id'] for i in new} != set(old):
        raise Bad(f'쟁점 누락: {sorted(set(old) - {i["id"] for i in new})}')
    led['issues'] = new


def idents(prop):
    return set(re.findall(r'[A-Za-z_][A-Za-z0-9_]*', prop))


DECL = re.compile(r'^(?:@\[[^\]]*\][ \t]*)?(?:(?:private|protected|noncomputable|partial)[ \t]+)*'
                  r'(def|abbrev|inductive|opaque|structure|class|instance|theorem|example|namespace|section|end|'
                  r'variable|open|import|mutual|set_option)\b[ \t]*([^\s:({\[]*)', re.M)


def words(text):
    return set(re.findall(r"[^\W\d][\w'?!]*", text))


def undetermined(module):
    """`module`(과 그것이 import하는 이 저장소의 모듈)에서 규칙이 값을 정하지 않는 이름들.

    `opaque` 선언, 그것을 값으로 받는 `World` 필드(`x := unknownX`), 정의를 따라가 그 둘에 기대는 정의다.
    대장이 이것을 전제로 받으면 상한이 풀린다. 이름은 마지막 마디로 센다(`o.heldAt`처럼 점 표기로 부를 수 있어서다.
    그래서 같은 이름이 있으면 넓게 막는다).
    반환: (opaque 이름들, 그것에 기대는 필드·정의 이름들)"""
    texts, todo, seen = [], [module], set()
    while todo:
        m = todo.pop()
        if m in seen:
            continue
        seen.add(m)
        text = (ROOT / (m.replace('.', '/') + '.lean')).read_text()
        text = re.sub(r'--[^\n]*', '', re.sub(r'/-.*?-/', '', text, flags=re.S))
        todo += re.findall(r'^import (VerifiedJudgeKr\.\S+)', text, re.M)
        texts.append(text)
    opaque = {n.split('.')[-1] for t in texts for kind, n in DECL.findall(t) if kind == 'opaque'}
    fields, decls = set(), []
    for text in texts:
        if opaque:
            holder = re.compile(r'(\w+)(?:[ \t]*:[^\n=,{}]*)?[ \t]*:=[ \t]*(?:%s)\b' % '|'.join(map(re.escape, opaque)))
            fields |= set(holder.findall(text))
            text = holder.sub('', text)  # 기본값을 담는 `World.base`까지 걸리지 않게 뺀다
        found = list(DECL.finditer(text))
        for d, nxt in zip(found, found[1:] + [None]):
            body = text[d.end():nxt.start() if nxt else len(text)]
            # structure는 명제인 것만 센다. `World` 같은 자료 structure를 세면 그 타입을 쓰는 술어가 모두 걸린다.
            is_pred = d[1] in ('def', 'abbrev', 'inductive') or (
                d[1] in ('structure', 'class') and re.search(r':\s*Prop\b', body.split('where')[0]))
            if is_pred and d[2]:
                decls.append((d[2].split('.')[-1], words(body)))
    tainted = opaque | fields
    while new := {n for n, used in decls if n not in tainted and used & tainted}:
        tainted |= new
    return opaque, tainted - opaque


def check(led, rules):
    opaque, derived = undetermined(rules['rules_module'])
    sent = {s['id']: s for s in led['sentences']}
    src_path = PK / led['source']
    if src_path.exists():
        _, sents, sha = split_judgment(src_path)
        for ls in led.get('lower_sources', []):
            sents += split_judgment(PK / ls['source'], ls['key'])[1]
        if [(s['id'], s['text']) for s in sents] != [(s['id'], s['text']) for s in led['sentences']]:
            raise Bad('대장의 문장이 원문과 다름')
    for s in led['sentences']:
        if s.get('class') not in CLASSES:
            raise Bad(f'{s["id"]} 분류 없음')

    def quote_ok(p, where):
        if p.get('src') == 'whole':
            return
        if p.get('src') not in sent:
            raise Bad(f'{where}: 없는 문장 {p.get("src")}')
        if not p.get('quote') or norm(p['quote']) not in norm(sent[p['src']]['text']):
            raise Bad(f'{where}: quote가 {p["src"]}의 부분 문자열이 아님: {p.get("quote")!r}')
        if p['src'][0] in 'ab':
            # 하급심 문장을 전제로 쓰려면 상급심이 그 인정을 파기·배척하지 않았다는 근거를 적는다.
            acc = p.get('accepted') or {}
            if acc.get('how') not in ('affirmed', 'undisturbed'):
                raise Bad(f'{where}: 하급심 출처에는 accepted.how (affirmed|undisturbed)가 있어야 함')
            if sent[p['src']]['class'] not in ('fact', 'judgment'):
                raise Bad(f'{where}: 하급심 출처 {p["src"]}가 {sent[p["src"]]["class"]} 분류임')
            if acc['how'] == 'affirmed':
                if acc.get('src', '')[:1] != 's' or acc['src'] not in sent or \
                        norm(acc.get('quote', '')) not in norm(sent[acc['src']]['text']) or not acc.get('quote'):
                    raise Bad(f'{where}: accepted(affirmed)에는 대법원 문장 src와 quote가 있어야 함')
            elif not acc.get('note'):
                raise Bad(f'{where}: accepted(undisturbed)에는 다투어지지 않았다는 설명 note가 있어야 함')

    for it in led['issues']:
        w = it['id']
        cc = it.get('court_conclusion')
        if cc not in rules['goals']:
            raise Bad(f'{w}: court_conclusion {cc!r}')
        if it.get('status') not in ('proved', 'unproved'):
            raise Bad(f'{w}: status')
        if it.get('conclusion'):
            quote_ok(it['conclusion'], f'{w} conclusion')
        elif it['status'] == 'proved':
            raise Bad(f'{w}: 결론 문장(conclusion)이 없음')
        names = set()
        for kind in ('findings', 'assessments'):
            for p in it.get(kind, []):
                where = f'{w} {p.get("name")}'
                if not re.fullmatch(r'[fa]\d+', p.get('name', '')) or p['name'] in names:
                    raise Bad(f'{where}: 이름은 f1, a1 꼴이고 겹치면 안 됨')
                names.add(p['name'])
                quote_ok(p, where)
                if open_names := sorted(words(p['prop']) & (opaque | derived)):
                    raise Bad(f'{where}: 전제가 정해지지 않은 술어에 기댐 {open_names}')
                ids = idents(p['prop'])
                if any(b.strip() in ids for b in BANNED) or '--' in p['prop'] or '\n' in p['prop']:
                    raise Bad(f'{where}: prop에 금지된 글자')
                hidden = sorted(i for i in ids if HIDDEN.fullmatch(i))
                if hidden:
                    raise Bad(f'{where}: 가려진 값 {hidden}은 전제에 적을 수 없음')
                if kind == 'findings':
                    if p['src'] == 'whole':
                        if not any(re.fullmatch(rf'w\.{f}\s*=\s*none', p['prop'].strip())
                                   for f in rules.get('whole_text_fields', [])):
                            raise Bad(f'{where}: src=whole은 {rules.get("whole_text_fields")} = none에만')
                    elif sent[p['src']]['class'] not in ('fact', 'lower', 'meta', 'judgment'):
                        raise Bad(f'{where}: 인정사실의 출처 {p["src"]}가 {sent[p["src"]]["class"]} 분류임')
                    bad = ids & (set(rules['evaluative']) | set(rules['rule_predicates']))
                    if bad:
                        raise Bad(f'{where}: 인정사실에 평가·규칙 술어 {sorted(bad)}')
        if it['status'] == 'proved':
            if it.get('goal') not in rules['goals'][cc]:
                raise Bad(f'{w}: goal {it.get("goal")!r}은 {cc}에 허용된 {rules["goals"][cc]}가 아님')
            if not it.get('proof', '').strip():
                raise Bad(f'{w}: proof 없음')
            if not it.get('findings') and not it.get('assessments'):
                raise Bad(f'{w}: 전제 없이 증명됨')
        else:
            if not it.get('unproved_reason') or it.get('unproved_kind') not in UNPROVED_KINDS:
                raise Bad(f'{w}: 미증명 이유·종류({sorted(UNPROVED_KINDS)}) 없음')
            for k in ('goal', 'proof'):
                it.pop(k, None)
            pt = it.get('partial')
            if pt and (pt.get('goal') in sum(rules['goals'].values(), []) or not pt.get('proof')
                       or '\n' in pt['goal'] or '--' in pt['goal']):
                raise Bad(f'{w}: partial의 goal은 결론 전체가 아닌 부분 명제여야 하고 proof가 있어야 함')
        for k in ('proof', 'model', 'consistent_proof', 'partial_proof'):
            t = it.get(k) or ''
            if k == 'partial_proof':
                t = (it.get('partial') or {}).get('proof', '') + ' ' + (it.get('partial') or {}).get('goal', '')
            for b in BANNED:
                if re.search(rf'(?<![A-Za-z0-9_]){re.escape(b.strip())}(?![A-Za-z0-9_])', t):
                    raise Bad(f'{w}: {k}에 금지어 {b.strip()!r}')
            if open_names := sorted(words(t) & opaque):
                raise Bad(f'{w}: {k}에 정해지지 않은 술어 {open_names}')
        for d in it.get('doctrines_used', []):
            if d not in rules['doctrines']:
                raise Bad(f'{w}: 알 수 없는 법리 {d}')
        it['same_case_doctrine'] = sorted(d for d in it.get('doctrines_used', [])
                                          if led['case'] in rules['doctrines'][d]['sources'])


def doc(s):
    return s.replace('-/', '-∕').replace('/-', '∕-')


def indent(t, n):
    return '\n'.join(' ' * n + ln if ln.strip() else '' for ln in t.strip('\n').splitlines())


def render(led, rules):
    sent = {s['id']: s for s in led['sentences']}
    W, base = rules['world'], rules['base']
    lower = {ls['key']: ls for ls in led.get('lower_sources', [])}
    o = [f'import {rules["rules_module"]}', '', '/-!',
         f'# {led["court"]} {led["date"]} 선고 {led["case"]} ({led["title"]})', '',
         f'원문: precedent-kr `{led["source"]}` (sha256 `{led["source_sha256"][:16]}…`).',
         *[f'{ls["level"]}: {ls["court"]} {ls["date"]} 선고 {ls["case"]}, precedent-kr `{ls["source"]}` '
           f'(sha256 `{ls["source_sha256"][:16]}…`).' for ls in led.get('lower_sources', [])],
         f'문장 대장: `docs/{led["area"]}/ledger/{led["case"]}.json` (판결문의 모든 문장과 분류).', '',
         '**에이전트가 옮긴 명제다. 사람 검토 전이다.**',
         '이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.', '-/', '',
         'set_option linter.unusedVariables false', '',
         f'namespace {rules["lean_ns"]}.Cases.{led["module"]}', '']
    for it in led['issues']:
        ns = 'I' + romanize(it['id'][len(led['case']) + 1:])
        cc_ko = rules['conclusion_ko'][it['court_conclusion']]
        o += [f'namespace {ns}', '', '/-!', f'## 쟁점 {it["id"]} — {SET_KO[it["set"]]}', '',
              f'법원의 결론: {cc_ko}']
        if it.get('conclusion'):
            o += [f'[{it["conclusion"]["src"]}] 원문: "{doc(norm(it["conclusion"]["quote"]))}"']
        if it['status'] == 'unproved':
            o += ['', f'**미증명** ({it["unproved_kind"]}): {doc(it["unproved_reason"])}']
        if it.get('same_case_doctrine') and it['status'] == 'proved':
            o += ['', f'이 판결이 스스로 세운 법리로 증명함: {", ".join(it["same_case_doctrine"])}']
        o += ['-/', '']
        hyps, parts = [], []
        for kind, name, title in (('findings', 'Findings', '인정사실: 법원이 인정한 사실 문장만 옮겼다.'),
                                  ('assessments', 'Assessments',
                                   '법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단.')):
            ps = it.get(kind, [])
            if not ps:
                continue
            o += [f'/-- {title} ({len(ps)}개) -/', f'structure {name} (w : {W}) : Prop where']
            for p in ps:
                if p['src'] == 'whole':
                    q = '[판결문 전체] 해당 표기가 없다.'
                elif p['src'][0] in lower:
                    ls, acc = lower[p['src'][0]], p['accepted']
                    q = f'[{ls["level"]} {ls["court"]} {ls["date"]} 선고 {ls["case"]} · {p["src"]}] 원문: ' \
                        f'"{doc(norm(p["quote"]))}"\n  '
                    if acc['how'] == 'affirmed':
                        q += f'상급심이 수긍함: [{acc["src"]}] "{doc(norm(acc["quote"]))}"'
                    else:
                        q += f'상급심에서 파기·배척되지 않음: {doc(norm(acc["note"]))}'
                else:
                    q = f'[{p["src"]}] 원문: "{doc(norm(p["quote"]))}"'
                o += [f'  /-- {q} -/', f'  {p["name"]} : {p["prop"]}']
            o.append('')
            hyps.append(f'(h{name[0].lower()} : {name} w)')
            parts.append(name)
        if it['status'] == 'proved':
            o += [f'theorem holding (w : {W}) {" ".join(hyps)} : {it["goal"]} := by',
                  indent(it['proof'], 2), '', '#assert_no_extra_axioms holding', '']
        elif it.get('partial'):
            o += ['/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/',
                  f'theorem partial_holding (w : {W}) {" ".join(hyps)} : {it["partial"]["goal"]} := by',
                  indent(it['partial']['proof'], 2), '', '#assert_no_extra_axioms partial_holding', '']
        if parts:
            o += ['/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/',
                  f'def model : {W} :=']
            if (it.get('model') or '').strip():
                o += [f'  {{ {base} with', indent(it['model'], 4) + ' }']
            else:
                o += [f'  {base}']
            cp = it.get('consistent_proof')
            if not cp:
                cp = 'refine ⟨' + ', '.join(
                    '⟨' + ', '.join('?_' for _ in it[k.lower()]) + '⟩' for k in parts) + \
                    f'⟩ <;> simp [model, {base}]'
                if len(parts) == 1:
                    cp = 'refine ⟨' + ', '.join('?_' for _ in it[parts[0].lower()]) + \
                         f'⟩ <;> simp [model, {base}]'
            o += ['', f'theorem consistent : {" ∧ ".join(p + " model" for p in parts)} := by',
                  indent(cp, 2), '', '#assert_no_extra_axioms consistent', '']
        o += [f'end {ns}', '']
    o += [f'end {rules["lean_ns"]}.Cases.{led["module"]}', '']
    return '\n'.join(o)


def main():
    area, case = sys.argv[1], sys.argv[2]
    rules = load_json(ROOT / 'docs' / area / 'rules.json')
    lp = ROOT / 'docs' / area / 'ledger' / f'{case}.json'
    led = load_json(lp)
    try:
        if len(sys.argv) > 3:
            merge(led, load_json(sys.argv[3]))
        check(led, rules)
    except Bad as e:
        sys.exit(f'[{case}] 검사 실패: {e}')
    dump_json(lp, led)
    out = ROOT / rules['lean_dir'] / 'Cases' / f'{led["module"]}.lean'
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(render(led, rules), encoding='utf-8')
    print(f'[{case}] {out.relative_to(ROOT)}')


if __name__ == '__main__':
    main()
