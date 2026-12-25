import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2003-11-27 선고 2002두318 (부가가치세부과처분무효확인등)

원문: precedent-kr `세무/대법원/대법원_2003-11-27_2002두318.md` (sha256 `2757264b56fbfa81…`).
문장 대장: `docs/vat17/ledger/2002두318.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2002Du318

namespace I1

/-!
## 쟁점 2002두318-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s9] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (no_facts): 매입(공급)이 적법한 사업자등록신청 뒤에 있었다는 구절(매입일과 신청일의 선후)이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "1998. 12. 28. 법률 제5585호로 개정되기 전의 것" -/
  f1 : w.lawBefore = some 5585

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5585 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2002Du318
