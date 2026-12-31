import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2018-05-11 선고 2014두44342 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-05-11_2014두44342.md` (sha256 `2952e02d00fd0679…`).
문장 대장: `docs/cit28/ledger/2014두44342.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2014Du44342

namespace I1

/-!
## 쟁점 2014두44342-1 — 검증용(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s34] 원문: "유예기간이 지난 다음 날부터 양도를 통하여 직접 사용하기 전까지의 기간만을 업무와 관련이 없는 기간으로 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: dealer_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "부동산매매업을 주업으로 하는 법인으로" -/
  f1 : w.realtyDealer = true
  /-- [s29] 원문: "순차적으로 매매용부동산(이하 ‘이 사건 토지’라 한다)을 취득하여 보유하다가" -/
  f2 : w.tradingProperty = true
  /-- [s29] 원문: "2009. 12. 30. 주택건설사업 부문 등에 관한 물적분할을 하여 주식회사 부영주택(이하 ‘부영주택’이라 한다)을 설립한 다음, 이 사건 토지를 회사분할을 원인으로 부영주택에 이전" -/
  f3 : w.splitOffOn = some 20091230

theorem holding (w : World) (hf : Findings w) : ¬ WholeHoldingCounted w := by
  rintro ⟨_, _, h⟩
  exact h ⟨hf.f1, hf.f2, Or.inr ⟨20091230, hf.f3⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    realtyDealer := true
    tradingProperty := true
    splitOffOn := some 20091230 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2014Du44342
