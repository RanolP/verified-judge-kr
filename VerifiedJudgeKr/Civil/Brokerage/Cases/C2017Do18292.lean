import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2018-02-13 선고 2017도18292 (공인중개사법위반(인정된죄명:공인중개사의업무및부동산거래신고에관한법률위반))

원문: precedent-kr `형사/대법원/대법원_2018-02-13_2017도18292.md` (sha256 `f0ca39eb06831956…`).
문장 대장: `docs/broker33/ledger/2017도18292.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2017Do18292

namespace I1

/-!
## 쟁점 2017도18292-1 — 검증용(사후 검증)

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s12] 원문: "원심의 판단에 상고이유 주장과 같이 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어나 사실을 오인하거나 구 공인중개사법 제48조 제1호의 처벌대상에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 중개를 업으로 했다는 점과 다른 사람의 의뢰를 받았다는 점을 말하는 구절이 없다. 판결문에 나오는 것은 한 번의 알선뿐이다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고인이 구 공인중개사법 제48조 제1호, 제9조를 위반하였다고 본 제1심판결을 그대로 유지하였다" -/
  f1 : w.charge = some .unregistered
  /-- [s11] 원문: "중개사무소 개설등록을 하지 않은 채" -/
  f2 : w.registered = some false
  /-- [s11] 원문: "공인중개사가 아닌 피고인이" -/
  f3 : w.licensed = some false
  /-- [s11] 원문: "포천시 (주소 생략) 토지를" -/
  f4 : w.object = some .land
  /-- [s11] 원문: "공소외 2 주식회사 소유의 포천시 (주소 생략) 토지를 공소외 3에게 매도하도록 알선하고" -/
  f5 : w.dealRole = some .intermediary
  /-- [s11] 원문: "토지를 공소외 3에게 매도하도록 알선하고" -/
  f6 : w.stage = some .forming
  /-- [s11] 원문: "중개수수료 명목으로 1,550만 원을 지급받은 사실" -/
  f7 : w.feeActuallyReceived = some true
  /-- [s11] 원문: "대표이사 공소외 1로부터 중개수수료 명목으로 1,550만 원을 지급받은 사실" -/
  f8 : w.feeReceived = some 15500000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.registered = some false ∧ BrokerageAct w ∧ w.feeActuallyReceived = some true := by
  exact ⟨hf.f2, brokerageAct_of_forming w (objectOk_of w hf.f4 (by simp [Obj.Covered])) hf.f5 hf.f6, hf.f7⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .unregistered
    registered := some false
    licensed := some false
    object := some .land
    dealRole := some .intermediary
    stage := some .forming
    feeActuallyReceived := some true
    feeReceived := some 15500000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2017Do18292
