import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2004-10-15 선고 2003두5723 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-10-15_2003두5723.md` (sha256 `0e78647541c0ad6f…`).
문장 대장: `docs/gift45/ledger/2003두5723.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2003Du5723

namespace I1

/-!
## 쟁점 2003두5723-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s12] 원문: "주권의 발행 여부에 관계없이 상속세및증여세법상 증여의제에 해당한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: uncertificated_share
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 6780
  /-- [s9] 원문: "비상장주식인 소외 회사의 주식 123,423주를 대금 50억 원(주당 40,511원)에 매수한 다음, 이 중 이 사건 주식 13,423주를" -/
  f2 : w.asset = .share
  /-- [s9] 원문: "주주명부상 원고를 취득자로 하여 명의개서한 사실" -/
  f3 : w.record = .shareRegister
  /-- [s9] 원문: "원고의 동의를 얻어" -/
  f4 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 중 이 사건 주식 13,423주를 원고 앞으로 명의신탁하기로 하고" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ Unilateral w := by
  refine ⟨?_, ?_⟩
  · refine Or.inl ⟨?_, ?_, ?_, ha.a1⟩
    · simp [Has, hf.f1]
    · simp [Target, hf.f2]
    · simp [Recorded, hf.f3]
  · simp [Unilateral, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    asset := .share
    record := .shareRegister
    consent := some true
    ownerOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2003Du5723
