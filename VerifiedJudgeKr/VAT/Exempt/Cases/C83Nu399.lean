import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1985-04-09 선고 83누399 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-04-09_83누399.md` (sha256 `098ce53a199a2849…`).
문장 대장: `docs/vat26/ledger/83누399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C83Nu399

namespace I2

/-!
## 쟁점 83누399-2 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s22] 원문: "소정의 부가가치세 면제대상이 된다고 할 것"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "농수산부장관의 허가를 얻어 설립등기하였다가" -/
  f1 : w.authorityApproved = true
  /-- [s19] 원문: "환지업무의 대행을 사업목적으로 하여" -/
  f2 : w.forOwnPurpose = true
  /-- [s19] 원문: "아무런 이익을 남기지 않고 실비로 공익사업인 환지사업을 수행하여 왔으며" -/
  f3 : w.atCost = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "농지개량사업이라는 공익을 목적으로 하는 단체" -/
  a1 : w.purpose = some .generalPublic

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have h : PublicOrgExempt w := ⟨hf.f1, ha.a1, hf.f2, Or.inr (Or.inl hf.f3)⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    authorityApproved := true
    forOwnPurpose := true
    atCost := true
    purpose := some .generalPublic }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C83Nu399
