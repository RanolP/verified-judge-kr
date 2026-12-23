import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 2014-06-12 선고 2012두20915 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2014-06-12_2012두20915.md` (sha256 `b7d15c5b25eed8cc…`).
문장 대장: `docs/gift35/ledger/2012두20915.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C2012Du20915

namespace I1

/-!
## 쟁점 2012두20915-1 — 보정용

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s14] 원문: "원심의 위와 같은 판단은 정당하여 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: justification_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제35조 제2항" -/
  f1 : w.article = .itgta35
  /-- [m1] 원문: "구 상속세 및 증여세법(2010. 1. 1. 법률 제9916호로 개정되기 전의 것) 제35조 제2항" -/
  f2 : w.lawBefore = some 9916
  /-- [m1] 원문: "구 상속세 및 증여세법 시행령(2010. 2. 18. 대통령령 제22042호로 개정되기 전의 것) 제26조 제6항" -/
  f3 : w.decreeBefore = some 22042
  /-- [s13] 원문: "원고들이 2007. 9.경 소외 4에게 소외 6 회사의 주식 599,490주(원고 1 156,361주, 원고 2 338,171주, 원고 3 104,958주)를 1주당 6,962원에 장외 양도한 사실" -/
  f4 : w.direction = .highSale ∧ w.price = 6962 ∧ w.qty = 599490
  /-- [s13] 원문: "코스닥상장법인인 소외 6 회사" -/
  f5 : w.listedShare = true
  /-- [s13] 원문: "1주당 6,962원에 장외 양도한 사실" -/
  f6 : w.onExchange = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고들이 특수관계에 있지 아니한 소외 4에게 소외 6 회사의 주식을 시가보다 현저히 높은 가액으로 양도한 것" -/
  a1 : ¬ Related w
  /-- [s13] 원문: "‘거래의 관행상 정당한 사유가 없다’고 볼 수 없으므로" -/
  a2 : ¬ w.noJustification

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Taxable w := by
  exact not_taxable_of_unrelated_justified w ha.a1 (not_unjustified_of_justified w ha.a2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9916
    decreeBefore := some 22042
    direction := .highSale
    price := 6962
    qty := 599490
    listedShare := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨rfl, rfl, rfl⟩, rfl, rfl⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Related]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.LowHigh.Cases.C2012Du20915
