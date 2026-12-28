import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2011-04-14 선고 2010다101486 (손해배상청구권등)

원문: precedent-kr `민사/대법원/대법원_2011-04-14_2010다101486.md` (sha256 `90607c238365704e…`).
문장 대장: `docs/broker33/ledger/2010다101486.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2010Da101486

namespace I1

/-!
## 쟁점 2010다101486-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s11] 원문: "원심은 제1심 공동피고 1의 위 행위가 중개행위에 해당함을 전제로 피고는 제1심 공동피고 1의 중개행위로 거래당사자인 원고가 입게 된 손해에 대하여 공제금을 지급할 책임이 있다고 판단하였으니, 이러한 원심판결에는 중개행위에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: principal_not_broker
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고에게 자신이 위 오피스텔 1522호를 소유하고 있는 것처럼 가장하여, 이를 임대보증금 3,000만 원, 월 차임 30만 원에 임대하면서" -/
  f1 : w.dealRole = some .principal
  /-- [s9] 원문: "오피스텔을 임차하기 위하여 위 중개사무소를 방문한 원고에게" -/
  f2 : w.auctionAid = some false
  /-- [s9] 원문: "피고는 중개업자의 손해배상책임을 보장하기 위하여 설립된 공제사업자" -/
  f3 : w.defendant = some .association
  /-- [s9] 원문: "오피스텔 1522호" -/
  f4 : w.object = some .building

theorem holding (w : World) (hf : Findings w) : ¬ PoolLiable w := by
  apply not_poolLiable_of_act
  rintro (h | h)
  · exact not_brokerageAct_of_principal w hf.f1 h
  · simp [hf.f2] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .principal
    auctionAid := some false
    defendant := some .association
    object := some .building }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2010Da101486
