import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대전지방법원 2020-10-22 선고 2018노3735 (병역법위반)

원문: precedent-kr `형사/하급심/대전지방법원_2020-10-22_2018노3735.md` (sha256 `97eabc5678c1712b…`).
문장 대장: `docs/mil88/ledger/2018노3735.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2018No3735

namespace I1

/-!
## 쟁점 2018노3735-1 — 검증용(사후 검증)

법원의 결론: (그 부분) 죄가 성립하지 않거나 처벌할 수 없다
[s33] 원문: "병역법 제89조의2 제1호에 정해진 ‘정당한 사유’에 해당한다고 보이고"

**미증명** (rule_conflict): 군사훈련을 면제받은 사회복무요원의 거부에 정당한 사유가 있다고 했다. 규칙은 이를 파기한 대법원 2020도15554를 따르므로 그 이유는 정당한 사유가 아니라는 반대 결론(NotCause)이 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "사회복무요원으로 복무를 시작하여" -/
  f1 : w.service = some .social
  /-- [s38] 원문: "‘국방부 산하 병무청장 관할에 사회복무요원 신분으로 복무한다는 것이 군과 무관하다고 보기 어려워 양심적으로 용납이 안 된다’는 이유로" -/
  f2 : w.reason = some .conscience
  /-- [s38] 원문: "군사훈련을 면제받고" -/
  f3 : w.militaryTraining = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    service := some .social
    reason := some .conscience
    militaryTraining := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2018No3735
