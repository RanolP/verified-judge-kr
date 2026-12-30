import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2020-06-18 선고 2015므8351 (친생자관계존부확인[친생자관계존부확인의 소의 원고적격])

원문: precedent-kr `가사/대법원/대법원_2020-06-18_2015므8351.md` (sha256 `f22969b5a5ec7e4e…`).
문장 대장: `docs/parent847/ledger/2015므8351.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2015Meu8351

namespace I1

/-!
## 쟁점 2015므8351-1 — hold-out(사후 검증)

법원의 결론: 그 소(청구)는 허용되지 않는다
[s93] 원문: "이 사건 소는 원고적격을 갖추지 못한 사람이 제기한 것으로 부적법하다고 보아야 한다"

**미증명** (rule_gap): 원고는 부(소외 1)의 직계비속(증손자)이다. 규칙의 NoInterest는 원고가 third(그 밖의 제3자)일 때만 서고, 직계비속(lineal)이 제851조의 요건을 갖추지 못하면 당연한 원고적격이 없어 이해관계를 따로 보아야 한다는 이 판결의 법리를 담고 있지 않다. 원고를 third로 옮기면 증명되지만 판결문이 직계비속이라고 적었으므로 그렇게 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "소외 1과 소외 2 사이에 친생자관계가 존재하지 않는다는 확인을 구하는 등의 이 사건 소를 제기하였다" -/
  f1 : w.suit = some .nonParentage
  /-- [s88] 원문: "원고는 소외 1의 직계비속(증손자)으로" -/
  f2 : w.plaintiff = some .lineal
  /-- [s11] 원문: "원고가 검사를 상대로" -/
  f3 : w.defendant = some .prosecutor
  /-- [s10] 원문: "소외 1(1909. 8. 10. 사망)" -/
  f4 : w.parentAlive = some false
  /-- [s11] 원문: "소외 1의 장녀 소외 2(사망)" -/
  f5 : w.childAlive = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s92] 원문: "원고는 이에 대해 법률상 이해관계를 가진다고 할 수 없다" -/
  a1 : ¬ w.interested

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage,
    plaintiff := some .lineal,
    defendant := some .prosecutor,
    parentAlive := some false,
    childAlive := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2015Meu8351
