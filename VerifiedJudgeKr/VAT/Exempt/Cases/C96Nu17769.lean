import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1997-08-26 선고 96누17769 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-08-26_96누17769.md` (sha256 `0d60365cdb6fa855…`).
문장 대장: `docs/vat26/ledger/96누17769.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C96Nu17769

namespace I2

/-!
## 쟁점 96누17769-2 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s24] 원문: "원심의 위와 같은 인정판단은 정당하고"

**미증명** (no_facts): 빠진 사실: 원고의 정관상 고유 목적(사회 일반의 복리 증진인지). '공익을 목적으로 하는 단체'·'실비'는 원심의 판단 문장뿐이고 수수료를 인건비·감가상각비 등을 고려해 정했다는 사실만으로 실비라고 할 기준이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "1964. 7. 6. 보사부장관의 허가를 받아 설립한 비영리사단법인인 원고는" -/
  f1 : w.authorityApproved = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.purpose = some .generalPublic → w.forOwnPurpose = true → w.atCost = true → Exempt w := by
  intro h1 h2 h3
  have h : PublicOrgExempt w := ⟨hf.f1, h1, h2, Or.inr (Or.inl h3)⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    authorityApproved := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C96Nu17769
