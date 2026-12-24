import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2011-02-24 선고 2009두15791 (매입세액 공제 신청 거부처분 취소등)

원문: precedent-kr `세무/대법원/대법원_2011-02-24_2009두15791.md` (sha256 `0c4fb71185bf988f…`).
문장 대장: `docs/vat17/ledger/2009두15791.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2009Du15791

namespace I2

/-!
## 쟁점 2009두15791-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s44] 원문: "필요한 심리를 다하지 아니함으로써 판결 결과에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 원고가 부정거래를 알았거나 중대한 과실로 몰랐는지 더 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "귀금속의 제조, 판매 및 수출입업을 목적으로 설립된 법인" -/
  f1 : w.zeroRatedSales = some true
  /-- [s33] 원문: "국가에 부가가치세를 납부하지 않은 채 사실상 폐업하였으며" -/
  f2 : w.upstreamFraud = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    zeroRatedSales := some true
    upstreamFraud := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2009Du15791
