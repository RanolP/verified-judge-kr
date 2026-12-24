import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2013-05-23 선고 2013두673 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-05-23_2013두673.md` (sha256 `4297d92951a9f0a0…`).
문장 대장: `docs/cit19/ledger/2013두673.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2013Du673

namespace I1

/-!
## 쟁점 2013두673-1 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s12] 원문: "원심판결 이유를 적법하게 채택된 증거들에 비추어 살펴보면, 원심의 이러한 판단은 위에서 본 법리에 기초한 것으로서, 거기에 상고이유의 주장과 같이 계약의 해석, 법인세법상 자산의 취득가액 산정, 조세법률주의, 손해배상액의 예정 및 실질과세의 원칙 등에 관한 법리를 오해하거나 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나 판결에 영향을 미친 위법이 없다"

**미증명** (rule_gap): 다툼은 쟁점금액이 주식 취득의 대가인가 손해배상금·이자비용인가다. 감자 목적 취득 사실만으로는 쟁점금액이 그 대가라는 것이 나오지 않는다(원심의 계약 해석이 필요하다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고는 2003년 정기주주총회에서 주식소각에 의한 감자결의를 하였고, 그 감자를 위하여 이 사건 주식을 취득하여" -/
  f1 : w.buybackForCancellation = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.buybackForCancellation = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    buybackForCancellation := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2013Du673
