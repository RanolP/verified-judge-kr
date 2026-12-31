import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2012-08-23 선고 2012두8151 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-08-23_2012두8151.md` (sha256 `dc4a83554c3a39f7…`).
문장 대장: `docs/gift45/ledger/2012두8151.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2012Du8151

namespace I1

/-!
## 쟁점 2012두8151-1 — 보정용

법원의 결론: 증여의제가 성립한다(과세 적법)
[s18] 원문: "그때까지 유지된 명의신탁에 대하여 이 사건 법률조항이 정한 증여의제규정의 적용이 배제된다거나"

이 판결이 스스로 세운 법리로 증명함: rescission_no_retroactivity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 9916
  /-- [s13] 원문: "소외 3 회사의 주식 18,200주(이하 ‘이 사건 주식’이라고 한다)를 취득하였다" -/
  f2 : w.asset = .share
  /-- [s16] 원문: "원고는 소외 2에게 위 주식양도계약의 취소를 원인으로 하는 주식명의개서절차를 이행하라"는 판결이 선고되어 확정됨에 따라, 2009. 7. 6. 이 사건 주식의 주주명부상 명의가 실제 소유자인 소외 2로 변경되었다" -/
  f3 : w.record = .shareRegister
  /-- [s16] 원문: "2009. 7. 6. 이 사건 주식의 주주명부상 명의가 실제 소유자인 소외 2로 변경되었다" -/
  f4 : w.returnDate = some 20090706
  /-- [s15] 원문: "2008. 6. 2. 원고에게 이 사건 주식에 대하여 이 사건 법률조항 본문을 적용하여 증여세 130,969,480원을 결정·고지하였다" -/
  f5 : w.assessedBeforeReturn = true
  /-- [s18] 원문: "사해행위취소 판결로 명의신탁이 취소되고 실제 소유자 앞으로 명의가 회복되었다" -/
  f6 : w.restoredByRescission = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 주식의 주주명부상 명의가 실제 소유자인 소외 2로 변경되었다" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Deemed w ∧ RescissionKeeps w ∧ ¬ Returned w := by
  have _ := hf.f4
  refine ⟨Or.inl ⟨?_, ?_, ?_, ha.a1⟩, ⟨hf.f6, hf.f5⟩, not_returned_of_assessed w hf.f5⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f2]
  · simp [Recorded, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    asset := .share
    record := .shareRegister
    returnDate := some 20090706
    assessedBeforeReturn := true
    ownerDiffers := True
    restoredByRescission := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2012Du8151
