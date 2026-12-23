export const meta = {
  name: 'area-ledger',
  description: '한 영역의 규칙을 새 구조로 설계하고, 판결문을 문장 대장과 Lean 명제로 옮긴 뒤 독립 검토한다',
  phases: [
    { title: 'Design', detail: '어휘 World, 법령 규칙, 목표를 설계하고 시범 판결을 옮김' },
    { title: 'RuleReview', detail: '규칙이 조문·판례를 넘지 않는지 독립 검토' },
    { title: 'Translate', detail: '묶음마다 판결문 문장 분류, 명제화, 증명' },
    { title: 'Review', detail: '다른 에이전트가 전제의 근거와 분류를 검토' },
  ],
}

const A = args
const ANN = `/tmp/claude-0/s/953254418520/scratchpad/ann/${A.area}`
const RULES = `${A.lean_dir}/Rules.lean`
const OLEAN = `.lake/build/lib/${A.lean_dir}/Rules.olean`
const COMPILE_RULES = `mkdir -p .lake/build/lib/${A.lean_dir} && lake env lean ${RULES} -o ${OLEAN}`

const BASE = `작업 폴더: /home/user/verified-judge-kr (영역: ${A.area}).
이 저장소는 판결의 결론을 Lean 4(core만, Mathlib 없음)로 증명한다. 옛 구조는 법적 판단을 Bool 입력으로 받아 'by decide'로 계산했다.
새 구조는 판결문 문장을 대장에 담고, 법원이 인정한 사실만 전제로 삼아, 조문을 옮긴 규칙으로 결론을 theorem으로 끌어낸다.
cit52 영역이 먼저 새 구조로 옮겨졌고, 그것이 본보기다.
Lean 실행: export PATH=/home/user/lean/lean-4.15.0-linux/bin:$PATH 후 'lake env lean <파일>'만 쓴다. 'lake build'는 금지. 이 저장소(/home/user/verified-judge-kr)에서는 git 명령을 전혀 쓰지 않는다. 단, 법령 저장소 /home/user/legalize-kr/legalize-kr 안에서는 옛 조문을 보기 위한 읽기 전용 git(log, show)만 써도 된다(이력이 얕아 없을 수 있다).
다른 영역의 파일, scripts/, 옛 Lean 파일(${A.legacy_lean.join(', ')})은 고치지 않는다.
판결 원문: /home/user/legalize-kr/precedent-kr, 법령 원문: /home/user/legalize-kr/legalize-kr/kr/<법명>/, 저장소 안 조문 자료: data/statutes/.
환경변수: export PRECEDENT_KR=/home/user/legalize-kr/precedent-kr`

const DESIGN = `${BASE}

너는 이 영역의 규칙 설계자다. 먼저 전부 읽어라.
 1. docs/ledger_guide.md (대장·증명 지침), VerifiedJudgeKr/Basic.lean
 2. 본보기: VerifiedJudgeKr/CIT52/Rules.lean, docs/cit52/rules.json, docs/cit52/ledger/97누13184.json, VerifiedJudgeKr/CIT52/Cases/C97Nu13184.lean, VerifiedJudgeKr/CIT52/Cases/C2008Du150.lean
 3. scripts/ledger/build.py (머리말의 주석 형식과 검사, rules.json에서 읽는 키)
 4. 이 영역의 옛 자료: ${A.legacy_lean.join(', ')}, docs/${A.area}/ (README.md, versions.md 등), docs/${A.area}/issues.json(쟁점 목록. old_facts는 옛 구조가 입력으로 받은 값, old_expect는 옛 결론 값), ${A.legacy_scripts}/
 5. 조문: data/statutes/ 와 /home/user/legalize-kr/legalize-kr/kr/ 에서 이 영역의 조문과 개정 이력
 6. 대장 뼈대 docs/${A.area}/ledger/*.json 가운데 대여섯 건의 판결문 문장(어떤 사실이 실제로 적혀 있는지 본다)

만들 것:
 (가) ${RULES} — 'import VerifiedJudgeKr.Basic', 'namespace ${A.lean_ns}'.
   - 'structure World': 값 필드는 원자 사실만(날짜, 금액, 기간, 누가 무엇을 했는지 등. 판결문에 없을 수 있는 값은 Option).
     옛 구조가 Bool 입력으로 받던 법적·평가적 판단(예: '해당한다', '정당한 사유', '사실상', '실질')은 값 필드로 두지 않는다.
     조문이 숫자·날짜·열거된 사실로 요건을 정하면 그 원자 사실에서 끌어내는 규칙(Prop 정의나 귀납 술어)으로 쓴다.
     원자 사실로 풀 수 없는 평가적 요건만 World의 Prop 필드(평가적 원시 술어)로 둔다. 이것은 판례 쪽에서 '법원의 판단을 전제로 받음'으로 세어진다.
   - 규칙은 조문 문장을 하나씩 옮긴다. 정의마다 주석에 조문 위치(법명, 조·항·호, 적용 시기/법률·대통령령 번호)를 적는다. 조문 원문은 싣지 않고 참조만 한다.
     개정으로 요건이 달라지면 옛 Laws 파일처럼 버전(법률 번호·시행일)으로 가른다. 옛 Laws 파일의 버전 표는 사실 자료이므로 다시 써도 된다(검증하고 쓴다).
   - 단서·예외는 '없음'을 전제로 삼을 수 없으므로 본문 요건과 따로 둔다(cit52의 Excepted처럼).
   - 판례 법리는 법령 규칙과 따로 두고 주석에 '[법리]'와 출처 사건번호를 적는다. 이 영역 판결문이 실제로 말한 법리만 넣는다. 없는 법리를 지어내지 않는다.
     평가적 요건을 원자 사실로 환원하는 일반 법리가 판결문에 없으면 환원하지 않는다(판단 전제로 남긴다).
   - 옛 calibrated 규칙이 판례에 맞추려고 넣은 보정(조문에도 법리에도 근거가 없는 것)은 가져오지 않는다.
   - 'def World.base : World' (모든 필드의 기본값. Prop 필드는 True/False 가운데 하나), 자주 쓸 보조 정리.
   - sorry, axiom, native_decide 금지. structure 안에는 '/-! -/' 문서 주석을 쓰지 않는다('--' 주석만).
   - 결론 술어(goal)는 가능하면 규칙으로 정의된 Prop이어야 한다. 결론 전체가 평가적 원시 술어 하나뿐이면 그 판단을 전제로 받는 증명은 순환이라 금지된다는 점을 고려해, 요건을 실제 조문 구조대로 나눈다.
 (나) docs/${A.area}/rules.json — docs/cit52/rules.json과 같은 키: area, title, lean_ns("${A.lean_ns}"), lean_dir("${A.lean_dir}"), rules_module("${A.rules_module}"), world, base,
   goals(키는 issues.json의 old_expect에 나오는 결론 값 전부와 "undetermined". 값은 그 결론일 때 허용되는 Lean 목표 문자열 목록. undetermined는 []),
   weak_goals(goals에 넣은 목표 가운데 결론 전체가 아니라 요건 하나만 말하는 것의 목록. 법원이 그 요건만 판단한 쟁점에 쓰며 집계에서 따로 센다. 없으면 []),
   conclusion_ko, whole_text_fields(판결문 전체에 언급이 없음을 '= none'으로 둘 수 있는 필드. 없으면 []),
   evaluative(평가적 원시 술어 필드 이름 전부 — findings에 나오면 안 되는 이름), rule_predicates(규칙 술어 이름 전부 — findings에 나오면 안 되는 이름),
   doctrines({키: {text, sources:[사건번호]}}), statutes(참조: 경로·조문·시행일. sha256은 data/statutes에 있으면 적는다).
 (다) 컴파일: ${COMPILE_RULES}  (출력이 없어야 한다. Rules.lean을 고칠 때마다 다시 실행한다.)
 (라) 시범: 성격이 다른 판결 3건을 골라 지침대로 끝까지 옮긴다(주석 파일은 ${ANN}/<사건번호>.json, 'python3 scripts/ledger/build.py ${A.area} <사건번호> <주석>' 후 생성된 Lean 파일을 lake env lean으로 컴파일).
   어휘가 모자라면 Rules.lean을 고친다. 증명이 안 되면 전제를 지어내지 말고 미증명으로 둔다. 재현율은 목표가 아니다.
 (마) docs/${A.area}/rules_notes.md — 한국어로 짧게: 옛 구조의 어떤 Bool 입력이 무엇(원자 사실 규칙 / 평가적 원시 술어)으로 바뀌었는지, 가져오지 않은 옛 보정, 조문으로 확인하지 못한 점.
돌려줄 것: 시범 판결 목록(pilot_cases), 평가적 원시 술어 목록, 메모.`

const DESIGN_OUT = { type: 'object', properties: {
  pilot_cases: { type: 'array', items: { type: 'string' } },
  evaluative: { type: 'array', items: { type: 'string' } },
  rules_compiled: { type: 'boolean' },
  notes: { type: 'string' } }, required: ['pilot_cases', 'rules_compiled'] }

const COMMON = `${BASE}
먼저 다음을 전부 읽어라.
 1. docs/ledger_guide.md (지침. 절대 규칙을 반드시 지킨다. 예시는 cit52의 것이니 이 영역의 어휘로 바꿔 읽는다. '하급심 판결문' 절은 이번 작업에 해당 없음)
 2. ${RULES} (어휘 World와 법령 규칙), docs/${A.area}/rules.json (허용 목표, 평가적 술어, 법리 목록), docs/${A.area}/rules_notes.md
 3. scripts/ledger/build.py 머리말(주석 형식과 검사)
 4. 이 영역의 시범 판결: PILOT
Rules.lean, rules.json은 고치지 않는다. 다른 묶음의 파일도 고치지 않는다.
대장 issues의 old_facts·old_expect·old_note는 옛 구조의 값으로 참고일 뿐이다. 전제의 근거가 될 수 없다.`

const OUT = {
  type: 'object',
  properties: {
    cases: { type: 'array', items: { type: 'object', properties: {
      case: { type: 'string' },
      compiled: { type: 'boolean' },
      issues: { type: 'array', items: { type: 'object', properties: {
        id: { type: 'string' }, status: { type: 'string' }, note: { type: 'string' } },
        required: ['id', 'status'] } },
    }, required: ['case', 'compiled', 'issues'] } },
    vocabulary_gaps: { type: 'array', items: { type: 'string' } },
    changes: { type: 'array', items: { type: 'string' } },
  },
  required: ['cases'],
}

phase('Design')
const design = await agent(DESIGN, { label: `design:${A.area}`, phase: 'Design', schema: DESIGN_OUT })
if (!design || !design.rules_compiled) return { area: A.area, error: 'design failed', design }

phase('RuleReview')
const rr = await agent(`${BASE}

너는 규칙 검토자다. 설계자가 방금 만든 ${RULES}, docs/${A.area}/rules.json, docs/${A.area}/rules_notes.md와 시범 판결(${design.pilot_cases.join(', ')})을 독립적으로 검토한다.
먼저 docs/ledger_guide.md, VerifiedJudgeKr/CIT52/Rules.lean, docs/cit52/rules.json, scripts/ledger/build.py 머리말을 읽고, 이 영역의 조문 원문(data/statutes/, /home/user/legalize-kr/legalize-kr/kr/)과 옛 자료(docs/${A.area}/, ${A.legacy_lean.join(', ')})를 읽는다.
확인할 것:
 1. 규칙 하나하나가 조문 문장과 맞는가(요건의 논리곱·논리합, 숫자·기간·날짜, 적용 시기와 버전 경계). 조문에 없는 요건·보정이 들어 있지 않은가.
 2. '[법리]'로 표시된 규칙이 출처 판결문에 실제로 있는 법리인가. 판결문에 없는 법리는 지운다.
 3. World의 값 필드에 법적·평가적 판단이 숨어 있지 않은가(Bool/Option Bool/열거형으로 받는 '해당 여부'·'정당한 사유' 등). 있으면 원자 사실 규칙으로 풀거나 Prop 필드(평가적 원시 술어)로 옮기고 rules.json의 evaluative에 넣는다.
 4. rules.json의 evaluative·rule_predicates가 Rules.lean의 이름을 빠짐없이 담는가. goals가 issues.json의 old_expect 값 전부(와 undetermined)를 키로 가지는가. 목표가 평가적 원시 술어 하나를 그대로 되풀이하는 꼴이면 조문 구조대로 나눌 수 있는지 본다.
 4-1. 결론 전체가 아니라 요건 하나만 말하는 목표가 goals에 있으면 rules.json의 weak_goals에 빠짐없이 들어 있는가. 전제 하나를 그대로 되풀이해 닫히는 목표는 뺀다.
 5. sorry·axiom·native_decide가 없는가. World.base가 있는가.
틀린 것은 직접 고치고 다시 컴파일한다: ${COMPILE_RULES}
Rules.lean을 고쳤으면 시범 판결을 'python3 scripts/ledger/build.py ${A.area} <사건번호>'로 다시 만들고 lake env lean으로 컴파일한다. 깨지면 대장의 issues를 고친다(증명을 살리려고 전제를 더하지 않는다. 안 되면 미증명).
시범 판결의 전제도 지침의 '검토자가 보는 것'대로 검토한다.
끝나면 Rules가 컴파일되는지, 시범 판결이 전부 컴파일되는지, 고친 내용을 돌려준다.`,
  { label: `rule-review:${A.area}`, phase: 'RuleReview', schema: { type: 'object', properties: {
    rules_compiled: { type: 'boolean' }, pilots_compiled: { type: 'boolean' },
    changes: { type: 'array', items: { type: 'string' } } }, required: ['rules_compiled'] } })
if (!rr || !rr.rules_compiled) return { area: A.area, error: 'rule review failed', design, rr }

const pilots = new Set(design.pilot_cases)
const C = COMMON.replace('PILOT', design.pilot_cases.map(c => `docs/${A.area}/ledger/${c}.json`).join(', ') + ` 와 그에 대응하는 ${A.lean_dir}/Cases/ 의 Lean 파일`)
const batches = A.batches.map(b => b.filter(c => !pilots.has(c))).filter(b => b.length)

const results = await pipeline(
  batches,
  (batch, _b, i) => agent(`${C}

너는 옮기는 작업자다. 담당 판결(사건번호): ${batch.join(', ')}
판결마다:
 1. docs/${A.area}/ledger/<사건번호>.json을 읽는다. sentences가 판결문의 모든 문장이다(글자를 고치지 못한다). issues가 쟁점 목록이다.
 2. 모든 s문장을 분류하고, 쟁점마다 결론 문장, findings, assessments, goal, 증명(또는 미증명 이유), model을 적은 주석 파일을
    ${ANN}/<사건번호>.json 에 쓴다.
 3. python3 scripts/ledger/build.py ${A.area} <사건번호> <주석 파일> 을 실행하고, 생성된 Lean 파일(${A.lean_dir}/Cases/<모듈>.lean)을 lake env lean으로 컴파일한다.
    통과할 때까지 고친다. 증명이 안 되면 전제를 지어내지 말고 미증명으로 둔다.
재현율은 목표가 아니다. 판결문 구절이 뒷받침하지 않는 전제는 하나도 넣지 않는다. 판결문이 사실을 적지 않아 미증명이 많은 것은 정상이다.
평가적 판단은 findings가 아니라 assessments(법원의 판단을 전제로 받음)에 넣고, 결론 자체를 assessments로 받지 않는다.
World 어휘로 옮기지 못한 사실이 있으면 vocabulary_gaps에 적는다.
끝나면 판결별 컴파일 여부와 쟁점별 상태를 돌려준다.`,
    { label: `translate:${A.area}:${i}`, phase: 'Translate', schema: OUT }),
  (prev, batch, i) => agent(`${C}

너는 검토자다. 다른 작업자가 방금 옮긴 판결을 독립적으로 검토한다. 담당 판결: ${batch.join(', ')}
작업자의 결과를 믿지 말고, 판결마다 docs/${A.area}/ledger/<사건번호>.json(문장 전체, 분류, 쟁점별 명제)과
${A.lean_dir}/Cases/<모듈>.lean을 읽고 지침의 "검토자가 보는 것" 항목을 쟁점의 모든 명제에 대해 확인한다.
특히: (가) findings의 quote가 당사자 주장·과세관청(또는 검사·상대방)의 평가·배척된 원심 인정이 아닌지, (나) 명제가 quote보다 더 말하지 않는지,
(다) 평가적 판단이 findings에 숨어 있지 않은지, (라) assessments가 결론을 되풀이하지 않는지, (마) court_conclusion이 맞는지,
(바) 대장의 sentences에 class가 null로 남은 판결(작업자가 끝내지 못한 것)이 없는지.
틀린 것은 대장의 issues(와 필요하면 sentences의 class)를 직접 고치고 'python3 scripts/ledger/build.py ${A.area} <사건번호>'로 다시 만든 뒤
lake env lean으로 컴파일을 확인한다. 고친 뒤 증명이 안 되면 미증명으로 바꾼다(전제를 더해 살리지 않는다).
작업자가 끝내지 못한 판결은 네가 지침대로 끝낸다(주석 파일을 ${ANN}/ 에 쓰고 build.py에 넘긴다).
반대로, 작업자가 미증명으로 둔 쟁점 가운데 판결문 구절만으로 정당하게 증명되는 것이 있으면 증명해도 된다(새 전제는 같은 기준으로).
끝나면 판결별 최종 컴파일 여부와 쟁점별 최종 상태, 고친 내용(changes)을 돌려준다.`,
    { label: `review:${A.area}:${i}`, phase: 'Review', schema: OUT }),
)
const gaps = results.filter(Boolean).flatMap(r => r.vocabulary_gaps || [])
return { area: A.area, design, rule_review: rr, batches: batches.length, failed_batches: results.filter(r => !r).length, vocabulary_gaps: gaps }