import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2013-08-23 선고 2013두5081 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-08-23_2013두5081.md` (sha256 `a5efbff2687c13d4…`).
문장 대장: `docs/gift35/ledger/2013두5081.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2013Du5081

namespace I1

/-!
## 쟁점 2013두5081-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "원심으로서는 이 점에 관하여 나아가 심리하여 이 사건 양도에 거래의 관행상 정당한 사유가 없었는지를 판단하였어야 했다"

**미증명** (court_undetermined): 대법원은 양수인에게 합리적인 경제인의 관점에서 비정상적이지 않은 객관적인 사유가 있었다고 볼 여지가 많다고만 하고, 정당한 사유가 없었는지를 더 심리하라며 파기환송했다. 과세할 수 있는지에 관한 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제35조 제2항" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제35조 제2항" -/
  f2 : w.lawBefore = some 9916
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2010. 2. 18. 대통령령 제22042호로 개정되기 전의 것) 제26조 제6항" -/
  f3 : w.decreeBefore = some 22042
  /-- [s8] 원문: "원고가 2007. 3. 2. 특수관계가 없는 소외 1 등으로부터 비상장법인인 소외 3 회사의 발행주식 합계 300,000주(이하 ‘이 사건 주식’이라 한다)를 1주당 5,000원에 매수하여 이를 같은 날 특수관계가 없는 소외 2에게 1주당 10,000원에 양도한 사실" -/
  f4 : w.dealDate = some 20070302 ∧ w.direction = .highSale ∧ w.price = 10000 ∧ w.qty = 300000 ∧ w.listedShare = false
  /-- [s8] 원문: "원고가 2007. 3. 2. 특수관계가 없는 소외 1 등으로부터 비상장법인인 소외 3 회사의 발행주식 합계 300,000주(이하 ‘이 사건 주식’이라 한다)를 1주당 5,000원에 매수하여 이를 같은 날 특수관계가 없는 소외 2에게 1주당 10,000원에 양도한 사실" -/
  f5 : 5000 ∈ w.comparables

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "같은 날 특수관계가 없는 소외 2에게 1주당 10,000원에 양도한 사실" -/
  a1 : ¬ Related w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : (w.comparableFit 5000 → UnrelatedGap w) ∧ (w.counterpartyRational → ¬ Taxable w) := by
  refine ⟨fun h => ⟨5000, .comparable 5000 hf.f5 h, ?_, ?_⟩, fun h => not_taxable_of_unrelated_justified w ha.a1 (not_unjustified_of_counterpartyRational w h)⟩ <;> simp [Diff, hf.f4.2.1, hf.f4.2.2.1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    decreeBefore := some 22042
    dealDate := some 20070302
    direction := .highSale
    price := 10000
    qty := 300000
    comparables := [5000] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨rfl, rfl, rfl, rfl, rfl⟩, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Related]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C2013Du5081
