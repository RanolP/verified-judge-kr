import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2020-04-29 선고 2019다226135 (구상금)

원문: precedent-kr `민사/대법원/대법원_2020-04-29_2019다226135.md` (sha256 `6164f82c7d77557f…`).
문장 대장: `docs/guar428/ledger/2019다226135.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2019Da226135

namespace I1

/-!
## 쟁점 2019다226135-1 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s26] 원문: "연대보증채무도 동일한 비율로 감경·면제된다는 결론을 도출할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: no_analogy_regional_fund
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "주채무자의 회생계획상 출자전환에 따라 주채무자가 신주를 발행하였더라도" -/
  f1 : w.cut = .plan
  /-- [s25] 원문: "원고와 같은 지역신용보증재단에 적용되는 지역신용보증재단법" -/
  f2 : w.nationalFund = false

theorem holding (w : World) (hf : Findings w) : ¬ CutReaches w := by
  exact not_cutReaches_of_plan w hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cut := .plan }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019다226135-2 — 검증용(사후 검증)

법원의 결론: 주채무의 감소가 보증채무에 미치지 않는다
[s37] 원문: "피고의 보증채무가 동일한 범위에서 소멸하였다고 볼 것은 아니라고 판단하였다"

**미증명** (rule_gap): 다툰 점은 출자전환이 채권자의 만족(변제)으로서 보증채무도 소멸시키는지다. 법원은 신주의 시가에 상응하는 이익을 얻었다는 증거가 없다고 보아 부정했는데, 규칙에는 출자전환 신주의 시가를 한도로 변제를 인정하는 법리가 없다. 출자전환을 계획에 따른 감면(w.cut = .plan)으로 옮기면 만족이 아니라는 다툰 결론을 전제로 넣는 것(순환)이어서 전제로 두지 않았다. 계획에 따른 감면이라면 미치지 않는다는 것까지만 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "원고와 같은 지역신용보증재단에 적용되는 지역신용보증재단법" -/
  f1 : w.nationalFund = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.cut = .plan → ¬ CutReaches w := by
  intro h
  exact not_cutReaches_of_plan w h hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Guarantee.Cases.C2019Da226135
