import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2021-11-25 선고 2018다287898 (공제금등청구의소)

원문: precedent-kr `민사/대법원/대법원_2021-11-25_2018다287898.md` (sha256 `178c2db6058bd98d…`).
문장 대장: `docs/broker33/ledger/2018다287898.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2018Da287898

namespace I1

/-!
## 쟁점 2018다287898-1 — 검증용(사후 검증)

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s20] 원문: "원심판결에 상고이유 주장과 같이 상당인과관계에 대한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 순환: 확인·설명의무 위반과 손해 사이의 상당인과관계가 바로 쟁점이라 ¬ causation을 전제로 받을 수 없고, 매각가·선순위 채권액 등 여러 사정에서 인과관계를 끌어내는 규칙이 없다. 중개행위라는 점과, 인과관계가 없으면 공제금 지급책임이 없다는 점은 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "중개업자인 소외 1의 중개로" -/
  f1 : w.actor = some .broker
  /-- [s9] 원문: "다가구주택인 이 사건 건물 중" -/
  f2 : w.object = some .building
  /-- [s9] 원문: "소외 1의 중개로" -/
  f3 : w.dealRole = some .intermediary
  /-- [s9] 원문: "임차하는 임대차계약(이하 ‘이 사건 임대차계약’이라 한다)을 체결하였다" -/
  f4 : w.stage = some .forming
  /-- [s9] 원문: "원고는 2012. 9. 5." -/
  f5 : w.actDate = some 20120905
  /-- [s9] 원문: "보증금을 90,000,000원" -/
  f6 : w.deposit = some 90000000
  /-- [s18] 원문: "잔여 세대수와 먼저 체결된 임대차계약의 보증금을 제대로 고지하지 않아" -/
  f7 : w.item = some .otherTenancies
  /-- [s9] 원문: "총 11가구로 구성된 다가구주택인 이 사건 건물 중" -/
  f8 : w.multiHousehold = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BrokerageAct w ∧ (¬ w.causation → ¬ PoolLiable w) := by
  refine ⟨brokerageAct_of_forming w (objectOk_of w hf.f2 (by simp [Obj.Covered])) hf.f3 hf.f4, ?_⟩
  rintro hc ⟨_, _, h1 | h2⟩
  · exact hc h1.2.2.2.2.2
  · exact hc h2.1.2.2.2.2.2.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actor := some .broker
    object := some .building
    dealRole := some .intermediary
    stage := some .forming
    actDate := some 20120905
    deposit := some 90000000
    item := some .otherTenancies
    multiHousehold := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2018Da287898
