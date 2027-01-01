import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2017-04-07 선고 2012두13207 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-07_2012두13207.md` (sha256 `030a001c24841336…`).
문장 대장: `docs/gift45/ledger/2012두13207.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2012Du13207

namespace I1

/-!
## 쟁점 2012두13207-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s12] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8828
  /-- [s15] 원문: "이 사건 주식을 취득하면서" -/
  f2 : w.asset = .share
  /-- [s15] 원문: "원고 1 명의로 명의개서를 마친 것" -/
  f3 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고 2가 원고 1에게 이 사건 주식을 명의신탁한 것으로 봄이 상당하고" -/
  a1 : w.ownerDiffers
  /-- [s11] 원문: "이 사건 명의신탁이 조세회피와 상관없는 뚜렷한 목적에서 이루어졌다고 볼 수 없으며" -/
  a2 : w.reason = .notShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_⟩
  · refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f2]
    · simp [Recorded, hf.f3]
  · intro h; rcases h with h | h
    · exact h.2 (by simp [ha.a2])
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    ownerDiffers := True
    reason := .notShown }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두13207-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s16] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (vocab_gap): 이 쟁점의 판단은 ‘다른 명의수탁자(소외인) 이름으로 된 주식의 매각대금으로 취득해 새 명의자(원고 1) 이름으로 명의개서한 주식에는 재과세 배제 법리(2011두10232)가 미치지 않는다’는 것이다. Origin에 이 유래(다른 명의자 명의 주식의 매각대금으로 취득해 다른 사람 이름으로 명의개서)를 나타낼 값이 없고(saleProceeds는 같은 명의자, initial은 기존 명의신탁재산에서 나오지 않은 것), 배제 사유가 없다는 것(¬ Repeated w)을 말하는 목표도 없다. 본문 요건(NameLent w)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8828
  /-- [s15] 원문: "이 사건 주식을 취득하면서" -/
  f2 : w.asset = .share
  /-- [s15] 원문: "원고 1 명의로 명의개서를 마친 것" -/
  f3 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고 2가 원고 1에게 이 사건 주식을 명의신탁한 것으로 봄이 상당하고" -/
  a1 : w.ownerDiffers

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NameLent w := by
  refine ⟨?_, ?_, ?_, ha.a1⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2012Du13207
