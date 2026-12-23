import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2009-09-24 선고 2009도7924 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2009-09-24_2009도7924.md` (sha256 `e2777ac722ad60f4…`).
문장 대장: `docs/dui44/ledger/2009도7924.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2009Do7924

namespace I1

/-!
## 쟁점 2009도7924-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s14] 원문: "헌법 제12조 제2항에 위반된다고 할 수 없다"

**미증명** (rule_gap): 쟁점은 측정거부 처벌 조항(제150조 제2호, 제44조 제2항)이 헌법 제12조 제2항(진술거부권)에 위반되는지다. 규칙에 위헌 여부 판단이 없다. 판결문은 이 사건의 운전, 측정 요구와 불응, 상당한 이유를 인정한 문장을 하나도 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m2] 원문: "제150조 제2호" -/
  f3 : w.penalty = some .art150

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art150 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2009Do7924
