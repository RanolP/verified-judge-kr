import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2009-04-09 선고 2007두19331 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-04-09_2007두19331.md` (sha256 `d596cdffdfe4ade8…`).
원심: 대구고등법원 2007-08-24 선고 2006누1662, precedent-kr `세무/하급심/대구고등법원_2007-08-24_2006누1662.md` (sha256 `086d7f7c5b52db69…`).
문장 대장: `docs/gift45/ledger/2007두19331.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2007Du19331

namespace I1

/-!
## 쟁점 2007두19331-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: avoidance_mixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제41조의2 제1항" -/
  f1 : w.lawBefore = some 7010
  /-- [원심 대구고등법원 2007-08-24 선고 2006누1662 · a19] 원문: "굿모닝증권 등 상장주식 총 504,500주"
  상급심에서 파기·배척되지 않음: 원심이 처분의 경위로 적은 사실이다. 상고이유는 조세회피 목적에 관한 법리오해뿐이고(s8~s10) 대법원은 원심 판단을 수긍했다. -/
  f2 : w.asset = .share
  /-- [원심 대구고등법원 2007-08-24 선고 2006누1662 · a19] 원문: "원고 1 명의로 명의개서를 한 것을 포함하여 그때부터 2002. 12. 31.까지 같은 방법으로"
  상급심에서 파기·배척되지 않음: 원심이 처분의 경위로 적은 사실이다. 상고이유는 조세회피 목적에 관한 법리오해뿐이고(s8~s10) 대법원은 원심 판단을 수긍했다. -/
  f3 : w.record = .shareRegister

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 주식의 배당소득에 대한 종합소득세의 부담을 경감시키려는 의도도 있었다고 보아야 한다" -/
  a1 : w.saving = .alsoIntended
  /-- [원심 대구고등법원 2007-08-24 선고 2006누1662 · a19] 원문: "자신 소유의 굿모닝증권 등 상장주식"
  상급심에서 파기·배척되지 않음: 원심이 처분의 경위로 적은 사실이다. 상고이유는 조세회피 목적에 관한 법리오해뿐이고(s8~s10) 대법원은 원심 판단을 수긍했다. -/
  a2 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ ¬ NoAvoidance w := by
  refine ⟨Or.inl ⟨?_, ?_, ?_, ha.a2⟩, not_noAvoidance_of_avoidance w ?_ ?_⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]
  · simp [Lacks, hf.f1]
  · cases h : w.reason <;> simp [h, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    asset := .share
    record := .shareRegister
    ownerDiffers := True
    saving := .alsoIntended }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2007Du19331
