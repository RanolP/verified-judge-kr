import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-04-27 선고 89누7443 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-04-27_89누7443.md` (sha256 `9863e545142a5a53…`).
문장 대장: `docs/gift45/ledger/89누7443.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C89Nu7443

namespace I1

/-!
## 쟁점 89누7443-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s9] 원문: "증여로 의제할 수 없다고 판단하였는 바, 원심의 위와 같은 인정판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s9] 원문: "1984.7.16. 그 이사인 원고 개인에게 명의신탁하여 소유권이전등기를 경료하였다가" -/
  f3 : w.regDate = some 19840716
  /-- [s9] 원문: "이 사건 임야를 매수하려 하였던 바" -/
  f4 : w.asset = .land
  /-- [s9] 원문: "원고 개인에게 명의신탁하여 소유권이전등기를 경료하였다가" -/
  f5 : w.record = .landRegistry
  /-- [s9] 원문: "다시 실질소유자인 위 형제복지원 앞으로 이전등기를 경료하였다고 인정하고" -/
  f6 : w.returnKind = .assetToTrustor
  /-- [s9] 원문: "1985.8.22. 다시 실질소유자인 위 형제복지원 앞으로 이전등기를 경료하였다" -/
  f7 : w.returnDate = some 19850822

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고 개인에게 명의신탁하여 소유권이전등기를 경료하였다가 1985.8.22. 다시 실질소유자인 위 형제복지원 앞으로" -/
  a1 : w.ownerDiffers
  /-- [s9] 원문: "원고 명의로의 등기이전에 있어서는 조세회피의 목적이 없었으므로" -/
  a2 : ¬ w.avoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  refine Or.inl (Or.inr ⟨?_, ?_, Or.inr ha.a2⟩)
  · simp [Has, hf.f1, hf.f2, hf.f3]
  · simp [Lacks, hf.f1, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19840716
    asset := .land
    record := .landRegistry
    returnKind := .assetToTrustor
    returnDate := some 19850822
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C89Nu7443
