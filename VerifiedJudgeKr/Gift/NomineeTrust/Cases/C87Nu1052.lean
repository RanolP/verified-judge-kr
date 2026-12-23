import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1988-04-25 선고 87누1052 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-04-25_87누1052.md` (sha256 `effbc0f50e3c5d32…`).
문장 대장: `docs/gift45/ledger/87누1052.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C87Nu1052

namespace I1

/-!
## 쟁점 87누1052-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s14] 원문: "기록에 의하여 살펴보아도 원심의 위와 같은 판단조처는 정당한 것으로 수긍되고"

**미증명** (no_facts): 원고 명의로 소유권이전등기를 한 날이 판결문에 없고 법률 공포번호 표기도 없다. 그래서 1982. 1. 1. 시행 개정법(제3474호)이 적용된다는 것(Has w 3474 19820101)과 토지가 대상 재산이라는 것(Target w는 1997년 전 법임을 요구)을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s13] 원문: "이 사건 27필지의 토지 중 그 설시의 일부 토지들" -/
  f3 : w.asset = .land
  /-- [s13] 원문: "일부 토지들에 대하여 경료된 원고명의의 소유권이전등기" -/
  f4 : w.record = .landRegistry
  /-- [s13] 원문: "원고의 의사와는 관계없이 그 실질소유자인 소외 권 태균에 의하여 일방적으로 이루어진 것이라는 원고의 주장사실은 이를 인정할 증거가 없다하여 적법히 배척" -/
  f5 : w.consent = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "그 실질소유자인 소외 권 태균으로부터 그 명의자인 원고에게" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers := by
  refine ⟨?_, ha.a1⟩
  simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 87누1052-2 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s27] 원문: "그 매수명의자 앞으로 소유권이전등기를 경료하지 아니한 이상 위의 증여의제 규정은 적용될 여지가 없다"

이 판결이 스스로 세운 법리로 증명함: no_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s22] 원문: "이 사건 토지 27필지 중 일부 토지에 대하여는" -/
  f2 : w.asset = .land
  /-- [s22] 원문: "원고의 명의를 빌어 매수만 하였을 뿐 원고명의로의 소유권이전등기는 경료하지 아니한 채 이를 타에 전매한 사실" -/
  f3 : w.record = .none
  /-- [s22] 원문: "원고명의로의 소유권이전등기는 경료하지 아니한 채" -/
  f4 : w.regDate = none

theorem holding (w : World) (hf : Findings w) : ¬ Deemed w := by
  have _ := hf.f2
  apply not_deemed_of_not_recorded
  · simp [Recorded, hf.f3]
  · simp [hf.f3]
  · simp [Lacks, hf.f1, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C87Nu1052
