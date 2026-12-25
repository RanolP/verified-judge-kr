import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2004-03-12 선고 2002두5146 (부가가치세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-03-12_2002두5146.md` (sha256 `eb2a1b4ce9a1795b…`).
문장 대장: `docs/vat17/ledger/2002두5146.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2002Du5146

namespace I1

/-!
## 쟁점 2002두5146-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s11] 원문: "정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: exempt_registration
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "1998. 12. 28. 법률 제5585호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 5585
  /-- [s11] 원문: "원고의 전신인 수도권신공항건설공단이 면세사업자로 사업자등록을 하고 있던 기간 중에 발생한 이 사건 매입세액" -/
  f2 : w.exemptRegistrationOnly = some true

theorem holding (w : World) (hf : Findings w) : Barred w := by
  have h : PreRegistration w := ⟨Or.inr hf.f2, Or.inl ⟨_, hf.f1, by decide⟩⟩
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5585
    exemptRegistrationOnly := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2002Du5146
