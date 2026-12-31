import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2013-07-12 선고 2012다105161 (채무존재확인)

원문: precedent-kr `민사/대법원/대법원_2013-07-12_2012다105161.md` (sha256 `7759e5f04b3fe927…`).
문장 대장: `docs/seiz246/ledger/2012다105161.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2012Da105161

namespace I1

/-!
## 쟁점 2012다105161-1 — 검증용(사후 검증)

법원의 결론: 보험계약이 해지되어 압류·전부된 보험금 채권이 소멸한다
[s14] 원문: "이 사건 보험계약이 해지된 이상 그 계약에 의하여 발생한 보험금 채권은 소멸하게 될 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "보험금 청구채권에 관한 채권압류 및 전부명령" -/
  f1 : w.kind = some .insurance
  /-- [s7] 원문: "이 사건 각 전부명령이 그 무렵 피고에게 송달된 사실" -/
  f2 : w.thirdServed = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.rectified = none
  /-- [s7] 원문: "채권압류 및 전부명령(이하 ‘이 사건 각 전부명령’이라 한다)을 받아" -/
  f4 : w.order = some .transfer
  /-- [s7] 원문: "중도해지 시 해약반환금 채권에 관한 채권압류 및 추심명령(이하 ‘이 사건 추심명령’이라 한다)을 받았고" -/
  f5 : w.surrenderCollected = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.terminationBarred = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "송금요청서에는 추심권에 기초한 보험계약 해지의 의사가 담겨 있다" -/
  a1 : w.terminationNotice

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : InsuranceClaimGone w := by
  exact ⟨hf.f1, hf.f4, hf.f5, ha.a1, by simp [hf.f6]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .insurance
    thirdServed := some true
    order := some .transfer
    surrenderCollected := some true
    terminationNotice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2012Da105161
