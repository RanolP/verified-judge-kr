import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2008-06-12 선고 2008도2092 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2008-06-12_2008도2092.md` (sha256 `91e5c5e9fb03b4ee…`).
문장 대장: `docs/traffic3/ledger/2008도2092.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2008Do2092

namespace I1

/-!
## 쟁점 2008도2092-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s10] 원문: "이러한 원심판결에는 특례법 제4조 제1항의 ‘보험’ 등에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: policy_full
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 가해차량은 이른바 ‘대포차’로서 무보험 차량이긴 하지만, 피고인이 별도의 차량을 피보험차량으로 하여 자동차보험에 들면서 피보험자인 피고인이 운전한 다른 자동차를 위 자동차보험 보통약관의 ‘대인배상Ⅱ’, ‘대물배상’, ‘자기신체사고’, ‘자동차상해’ 규정 관련 피보험자동차로 간주하여 보통약관에서 정하는 바에 따라 보상하여 주기로 하는 ‘다른 자동차 운전담보 특별약관’에 가입한 사실" -/
  f1 : ∀ p, p ∈ w.policies → p.kind = .otherCarRider
  /-- [s8] 원문: "이 사건 업무상과실치상죄의 공소를 기각한 제1심판결" -/
  f2 : w.charge = .injury
  /-- [s8] 원문: "피고인이 그 판시 가해차량을 운전하다가" -/
  f3 : w.accusedDrove = true
  /-- [s8] 원문: "피고인이 그 판시 가해차량을 운전하다가" -/
  f4 : w.whileDriving = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.raised = none
  /-- [s9] 원문: "위 특별약관에서 보장하는 대인배상Ⅱ의 경우 대인배상Ⅰ로 지급되는 금액 또는 피보험차가 대인배상Ⅰ에 가입되어 있지 아니한 때에는 대인배상Ⅰ로 지급될 수 있는 금액을 공제한 금액만을 보험금으로 지급하도록 되어 있음을 알 수 있으므로" -/
  f6 : ∀ p, p ∈ w.policies → p.kind = .otherCarRider → p.excludesPart = true

theorem holding (w : World) (hf : Findings w) : ¬ Insured w := by
  intro ⟨p, hp, _, hx, _⟩
  have h := hf.f6 p hp (hf.f1 p hp)
  simp [hx] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    policies := [{ kind := .otherCarRider, excludesPart := true }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2008Do2092
