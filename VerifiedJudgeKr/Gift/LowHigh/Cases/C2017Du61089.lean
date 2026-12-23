import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2018-03-15 선고 2017두61089 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-03-15_2017두61089.md` (sha256 `e51286386c638a7c…`).
문장 대장: `docs/gift35/ledger/2017두61089.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2017Du61089

namespace I1

/-!
## 쟁점 2017두61089-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s26] 원문: "원심으로서는 이 점에 관하여 나아가 심리하여 이 사건 주식 양도에 거래의 관행상 정당한 사유가 없었는지를 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 정당한 사유가 있었다고 볼 여지가 많다고만 하고(s25), 정당한 사유가 없었는지를 원심이 다시 심리·판단하도록 파기환송했다(s26, s28, s29). 과세 여부의 결론을 내지 않았다. 시가도 판결문에 인정된 금액이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2015. 12. 15. 법률 제13557호로 개정되기 전의 것) 제35조 제2항" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2015. 12. 15. 법률 제13557호로 개정되기 전의 것) 제35조 제2항" -/
  f2 : w.lawBefore = some 13557
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2016. 2. 5. 대통령령 제26960호로 개정되기 전의 것) 제26조 제5항" -/
  f3 : w.decreeBefore = some 26960
  /-- [s14] 원문: "2013. 2. 28. 위 회사의 주식 2,000주(이하 ‘이 사건 주식’이라 한다)를 1주당 15,000원(이하 ‘이 사건 거래가액’이라 한다)에 양수하였다" -/
  f4 : w.dealDate = some 20130228 ∧ w.direction = .lowPurchase ∧ w.price = 15000 ∧ w.qty = 2000
  /-- [s14] 원문: "대주회계법인의 평가결과(1주당 18,884원)" -/
  f5 : 18884 ∈ w.appraisals

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "원고는 특수관계인이 아닌 소외 1로부터" -/
  a1 : ¬ Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 13557
    decreeBefore := some 26960
    dealDate := some 20130228
    price := 15000
    qty := 2000
    appraisals := [18884] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨rfl, rfl, rfl, rfl⟩, by simp [model, World.base]⟩, ⟨?_⟩⟩
  simp [model, World.base, Related]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C2017Du61089
