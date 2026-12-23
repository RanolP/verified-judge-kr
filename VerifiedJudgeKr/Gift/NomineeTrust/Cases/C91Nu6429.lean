import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1991-10-08 선고 91누6429 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-10-08_91누6429.md` (sha256 `df6627a2b4f9ddee…`).
문장 대장: `docs/gift45/ledger/91누6429.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C91Nu6429

namespace I1

/-!
## 쟁점 91누6429-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s26] 원문: "원심의 위와 같은 사실인정 및 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: avoidance_gift_tax_old
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s10] 원문: "이 사건 부동산에 관하여 1985.2.16. 원고 앞으로 1985.2.15. 매매를 원인으로 한 소유권이전등기가 경료되자" -/
  f3 : w.regDate = some 19850216
  /-- [s10] 원문: "원고 앞으로 1985.2.15. 매매를 원인으로 한 소유권이전등기가 경료되자" -/
  f4 : w.record = .landRegistry
  /-- [s10] 원문: "이 사건 부동산" -/
  f5 : w.asset = .land ∨ w.asset = .building
  /-- [s16] 원문: "원고 등과 상의해서 1985.2.경 이 사건 부동산은 원고 앞으로" -/
  f6 : w.consent = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "조세회피의 목적이 없이 그렇게 된 것이라 할 것이므로" -/
  a1 : ¬ w.avoidance
  /-- [s23] 원문: "재산보전의 목적에서 일시 명의신탁을 한 것에 불과하다" -/
  a2 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  refine Or.inl (Or.inr ⟨?_, ?_, Or.inr ha.a1⟩)
  · simp [Has, hf.f1, hf.f2, hf.f3]
  · simp [Lacks, hf.f1, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19850216
    record := .landRegistry
    asset := .land
    consent := some true
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C91Nu6429
