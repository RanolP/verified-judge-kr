import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1990-11-09 선고 90도1872 (특정경제범죄가중처벌등에관한법률위반,사기,부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1990-11-09_90도1872.md` (sha256 `0c7243e72b5af94d…`).
문장 대장: `docs/broker33/ledger/90도1872.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C90Do1872

namespace I1

/-!
## 쟁점 90도1872-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s11] 원문: "위 법조 소정의 죄책을 면할 수 없는 것이라고 판단하였는바, 원심의 이와 같은 판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: agent_is_client
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "중개업의 허가를 받은 중개업자로서" -/
  f1 : w.isBrokerEtc = some true
  /-- [s7] 원문: "공소외 엄준섭으로부터 공소외 김기원 소유의 부동산을 매도하여 달라는 의뢰를 받고" -/
  f2 : w.requestedByAgent = some true
  /-- [s7] 원문: "공소외 안정희와 공동으로 (자신이 금 5,500,000원, 안정희가 금 6,000,000원을 출자하여) 매수한 사실" -/
  f3 : w.dealRole = some .principal
  /-- [s12] 원문: "부동산중개업법 제15조 제5호" -/
  f4 : w.charge = some .selfDeal
  /-- [s11] 원문: "위 부동산의 소유자인 김기원을 대리한 엄준섭과 직접거래를 한 이상" -/
  f5 : w.requestedByAgent = some true

theorem holding (w : World) (hf : Findings w) : Violation w := by
  simp only [Violation, hf.f4]
  exact ⟨hf.f1, Or.inr hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    isBrokerEtc := some true
    requestedByAgent := some true
    dealRole := some .principal
    charge := some .selfDeal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C90Do1872
