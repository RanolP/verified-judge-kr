import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2016-09-28 선고 2015두53046 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-09-28_2015두53046.md` (sha256 `3b981a4cf4ea953d…`).
문장 대장: `docs/inh60/ledger/2015두53046.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2015Du53046

namespace I1

/-!
## 쟁점 2015두53046-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s23] 원문: "이러한 원심판단에는 보험계약상 권리의 증여재산가액 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (rule_gap): 법원은 보험계약상 지위는 그 자체의 시가를 곧바로 산정할 수 없고 달리 평가 규정도 없으므로 양립할 수 없는 권리들의 가액 가운데 가장 높은 것(청약철회기간 안이면 납입보험료, 지난 뒤면 해지환급금)을 기준으로 과세한다는 법리로 판단했다. 규칙(Lawful)은 시가 평가(매매등 가액)와 법 제61조~제65조의 보충적 평가만 담고 있어 이 법리가 없다. 과세관청이 납입보험료로 평가한 방법도 Method(market·supplementary)의 어느 쪽에도 들지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2013. 1. 1. 법률 제11609호로 개정되기 전의 것) 제31조 제1항(현행 삭제), 제60조 제1항, 제2항, 제3항" -/
  f1 : w.act = some .ietga
  /-- [s13] 원문: "각 증여하면서" -/
  f2 : w.cause = .gift
  /-- [s13] 원문: "2012. 7. 3. 자녀인 원고들에게 이 사건 즉시연금보험 중 일시납 보험료 600,000,000원짜리 1건씩을" -/
  f3 : w.baseDate = 20120703
  /-- [s13] 원문: "이 사건 즉시연금보험 중 일시납 보험료 600,000,000원짜리 1건씩" -/
  f4 : w.asset = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "그 자체의 시가를 곧바로 산정할 적절한 방법이 없다" -/
  a1 : ∀ e, e ∈ w.evidence → ¬ MarketValue w e

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20120703
    asset := .other }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro e he hm
  exact not_market_of_not_sound (fun h => h) hm

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2015Du53046
