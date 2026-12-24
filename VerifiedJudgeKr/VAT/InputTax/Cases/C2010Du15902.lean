import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2013-05-09 선고 2010두15902 (부가가치세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2013-05-09_2010두15902.md` (sha256 `e3f77dad94fd5937…`).
문장 대장: `docs/vat17/ledger/2010두15902.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2010Du15902

namespace I1

/-!
## 쟁점 2010두15902-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s15] 원문: "불공제대상 매입세액에 해당하지 않는다고 봄이 상당하다"

**미증명** (rule_gap): 다툼은 자금조달 자문·실사 용역의 사업 관련성이다. 규칙에는 평가 요건인 사업 관련성의 긍정에서 결론을 끌어내는 목표가 없고, 그 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "소외 1 회사는 이 사건 시장정비구역 내 토지면적의 약 75%를 소유하고 있어" -/
  f1 : w.supplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2010Du15902
