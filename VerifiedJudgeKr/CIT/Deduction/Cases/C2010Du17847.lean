import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2013-04-11 선고 2010두17847 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-04-11_2010두17847.md` (sha256 `456026764df500fa…`).
문장 대장: `docs/cit19/ledger/2010두17847.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2010Du17847

namespace I1

/-!
## 쟁점 2010두17847-1 — 보정용

법원의 결론: 손금에 산입한다
[s13] 원문: "이 사건 토지의 매매대금 중 미지급된 5,000만 원은 원고가 매입채무로 부담하는 것으로서 소외인 등에게 이를 현실로 지급하지 않았더라도 이 사건 분양수익이 익금에 산입된 2002 사업연도의 손금에 산입되어야 할 것이다"

이 판결이 스스로 세운 법리로 증명함: goods_payable
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 토지 등에 신축한 상가건물의 분양수익" -/
  f1 : w.goodsPurchase = true
  /-- [s13] 원문: "원고가 매입채무로 부담하는 것" -/
  f2 : w.owes = some true

theorem holding (w : World) (hf : Findings w) : Deductible w := by
  exact .goodsPayable hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    goodsPurchase := true
    owes := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두17847-2 — 보정용

법원의 결론: 손금에 산입하지 않는다
[s12] 원문: "원고가 당초 매매대금에서 공제받았던 계약금 18억 5,000만 원은 나중에 이를 지급하도록 확정되었다고 하더라도, 이 사건 분양수익이 익금에 산입된 이후로서 그 채무가 확정된 때의 손금으로 볼 수 있을지언정 2002 사업연도의 손금으로 볼 수는 없다"

**미증명** (rule_gap): 채무가 '나중에 확정되었다고 하더라도' 그때의 손금이라는 가정적 판단이다. 2002 사업연도에 확정되지 않았다는 점을 원자 사실에서 끌어내는 규칙이 없고, 그 말을 전제로 받으면 결론을 되풀이한다.
-/

end I2

end VJK.CIT.Deduction.Cases.C2010Du17847
