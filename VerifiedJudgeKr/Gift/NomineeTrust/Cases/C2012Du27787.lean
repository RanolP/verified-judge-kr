import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2018-03-29 선고 2012두27787 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-29_2012두27787.md` (sha256 `c38a55a56fb1137e…`).
문장 대장: `docs/gift45/ledger/2012두27787.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2012Du27787

namespace I2

/-!
## 쟁점 2012두27787-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s31] 원문: "이 사건 법률조항을 적용하여 증여로 의제하여 과세할 수 있으나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s30] 원문: "스타엠의 주식을 인수하고" -/
  f2 : w.asset = .share
  /-- [s31] 원문: "원고 1 등의 명의로 인수한 스타엠 주식은 소외인이 원고 1 등 앞으로 명의개서한" -/
  f3 : w.record = .shareRegister
  /-- [s16] 원문: "유상증자(이하 ‘이 사건 유상증자’라고 한다)에 참여하여, 소외인은 원고 1, 원고 3, 원고 4(이하 ‘원고 1 등’이라고 한다) 명의로 각 5,000주를" -/
  f4 : w.origin = .paidInIncrease

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "소외인이 원고 1 등 앞으로 명의개서한 최초의 명의신탁 주식이므로" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w := by
  have _ := hf.f4
  refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    origin := .paidInIncrease
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2012두27787-3 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s31] 원문: "이 사건 법률조항을 다시 적용하여 과세할 수는 없다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: merger_exchange_conversion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s18] 원문: "원고들로부터 스타엠 주식을 인수하는 대가로 원고들에게 반포텍의 신주를 발행하였다" -/
  f2 : w.origin = .shareExchange
  /-- [s30] 원문: "이 사건 법률조항을 적용하여 원고 1 등에게 스타엠 주식에 관한 증여세를 과세하는 한편" -/
  f3 : w.priorTaxed = true
  /-- [s18] 원문: "반포텍은 2006. 2. 27. 이에 따라 원고들로부터 스타엠 주식을 인수하는 대가로 원고들에게 반포텍의 신주를 발행하였다" -/
  f4 : w.asset = .share

theorem holding (w : World) (hf : Findings w) : Repeated w := by
  have _ := hf.f4
  refine Or.inl ?_
  simp only [hf.f2]
  exact Or.inl hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    origin := .shareExchange
    priorTaxed := true
    asset := .share }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.NomineeTrust.Cases.C2012Du27787
