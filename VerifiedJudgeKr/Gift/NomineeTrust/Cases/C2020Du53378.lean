import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2023-09-21 선고 2020두53378 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-09-21_2020두53378.md` (sha256 `66f130566d604b6f…`).
문장 대장: `docs/gift45/ledger/2020두53378.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2020Du53378

namespace I1

/-!
## 쟁점 2020두53378-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s24] 원문: "원심의 이러한 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: neglect_scope, reuse_existing_register
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제4조 제4항(현행 제4조 제2항 참조), 제41조의2 제1항" -/
  f1 : w.lawBefore = some 7010
  /-- [s13] 원문: "구 「상속세 및 증여세법」(2002. 12. 18. 법률 제6780호로 개정되고 2003. 12. 30. 법률 제7010호로 개정되기 전의 것, 이하 ‘구 상증세법’이라 한다)" -/
  f2 : w.lawAs = some 6780
  /-- [s10] 원문: "총발행주식 46,000주" -/
  f3 : w.asset = .share
  /-- [s11] 원문: "2017. 3. 31.까지 원고 앞으로 명의개서를 하지 않은 채 소외 1 등의 명의를 그대로 유지하였다" -/
  f4 : w.record = .stale
  /-- [s11] 원문: "2017. 3. 31.까지 원고 앞으로 명의개서를 하지 않은 채" -/
  f5 : w.unregisteredUntil = some 20170331
  /-- [s11] 원문: "소외 1과 위 46,000주 전부에 관하여 30억 원에 주식양수도 계약을 체결한 후" -/
  f6 : w.acquiredHow = .purchase
  /-- [s22] 원문: "원고와 소외 1 사이에 1992. 5. 12. 이 사건 주식 중 소외 1 명의 주식에 대한 명의신탁 합의가 있었다고 인정한 다음" -/
  f7 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "원고와 소외 1 사이에 1992. 5. 12. 이 사건 주식 중 소외 1 명의 주식에 대한 명의신탁 합의가 있었다고 인정한 다음" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Repeated w := by
  refine Or.inr ⟨hf.f4, Or.inr ⟨?_, ?_, ?_, ha.a1⟩⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f3]
  · simp [Recorded, hf.f4, hf.f7]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    lawAs := some 6780
    asset := .share
    record := .stale
    unregisteredUntil := some 20170331
    acquiredHow := .purchase
    consent := some true
    ownerOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020두53378-2 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s29] 원문: "명의개서해태 증여의제 규정이 다시 적용될 수는 없다"

이 판결이 스스로 세운 법리로 증명함: neglect_scope, reuse_existing_register
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2003. 12. 30. 법률 제7010호로 개정되기 전의 것) 제4조 제4항(현행 제4조 제2항 참조), 제41조의2 제1항" -/
  f1 : w.lawBefore = some 7010
  /-- [s13] 원문: "구 「상속세 및 증여세법」(2002. 12. 18. 법률 제6780호로 개정되고 2003. 12. 30. 법률 제7010호로 개정되기 전의 것, 이하 ‘구 상증세법’이라 한다)" -/
  f2 : w.lawAs = some 6780
  /-- [s10] 원문: "총발행주식 46,000주" -/
  f3 : w.asset = .share
  /-- [s11] 원문: "2017. 3. 31.까지 원고 앞으로 명의개서를 하지 않은 채 소외 1 등의 명의를 그대로 유지하였다" -/
  f4 : w.record = .stale
  /-- [s11] 원문: "2017. 3. 31.까지 원고 앞으로 명의개서를 하지 않은 채" -/
  f5 : w.unregisteredUntil = some 20170331
  /-- [s11] 원문: "소외 1과 위 46,000주 전부에 관하여 30억 원에 주식양수도 계약을 체결한 후" -/
  f6 : w.acquiredHow = .purchase
  /-- [s28] 원문: "원고와 소외 2, 소외 3 사이에 새로운 명의신탁 합의를 한 사실" -/
  f7 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고와 소외 2, 소외 3 사이에 새로운 명의신탁 합의를 한 사실" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Repeated w := by
  refine Or.inr ⟨hf.f4, Or.inr ⟨?_, ?_, ?_, ha.a1⟩⟩
  · simp [Has, hf.f1]
  · simp [Target, hf.f3]
  · simp [Recorded, hf.f4, hf.f7]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7010
    lawAs := some 6780
    asset := .share
    record := .stale
    unregisteredUntil := some 20170331
    acquiredHow := .purchase
    consent := some true
    ownerOverall := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2020Du53378
