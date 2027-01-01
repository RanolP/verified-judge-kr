import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2019-06-13 선고 2018두47974 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-06-13_2018두47974.md` (sha256 `a120362efd619d61…`).
문장 대장: `docs/gift45/ledger/2018두47974.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2018Du47974

namespace I1

/-!
## 쟁점 2018두47974-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립한다(과세 적법)
[s17] 원문: "원심의 위와 같은 판단에 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 조세회피목적에 관한 법리를 오해하는 등의 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2" -/
  f1 : w.lawBefore = some 8828
  /-- [s10] 원문: "합계 170,000주의 비상장주식을 발행하였는데" -/
  f2 : w.asset = .share
  /-- [s10] 원문: "그즈음 비앤테크 주식 51,000주가 원고 2 앞으로, 45,900주가 원고 3 앞으로, 34,000주가 원고 4 앞으로, 39,100주가 소외 1 앞으로 각 명의개서되었다" -/
  f3 : w.record = .shareRegister
  /-- [s10] 원문: "명의신탁하는 약정을 체결하였고" -/
  f4 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고 1은 각 발행주식을 원고 2, 원고 3, 원고 4와 소외 1에게 명의신탁하는 약정을 체결하였고" -/
  a1 : w.ownerDiffers
  /-- [s16] 원문: "이 사건 각 명의신탁에 조세회피의 목적이 없었다고 볼 수 없다" -/
  a2 : w.avoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ NoAvoidance w := by
  refine ⟨?_, ?_⟩
  · have _ := hf.f4
    refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f2]
    · simp [Recorded, hf.f3]
  · intro h; rcases h with h | h
    · exact h.2 ha.a2
    · simp [Lacks, hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    asset := .share
    record := .shareRegister
    consent := some true
    ownerDiffers := True
    purposeOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2018Du47974
