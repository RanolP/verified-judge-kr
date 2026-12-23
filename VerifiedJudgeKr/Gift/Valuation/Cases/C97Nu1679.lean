import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2000-06-23 선고 97누1679 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-06-23_97누1679.md` (sha256 `3238eade9d236b03…`).
문장 대장: `docs/inh60/ledger/97누1679.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C97Nu1679

namespace I1

/-!
## 쟁점 97누1679-1 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s12] 원문: "이 사건 부동산의 상속개시 당시의 가액을 위 감정가액 금 1,771,722,500원으로 평가한 원심의 판단은 위와 같은 법리를 따른 것으로서 정당하고"

**미증명** (rule_gap): 이 쟁점은 구 상속세법 제9조 제4항, 구 시행령 제5조의2 제3호(저당권이 설정된 재산의 평가 특례, 현행 법 제66조)에 따라 근저당권 설정 때의 감정가액으로 평가한 것이 정당한지다. 규칙은 이 특례를 담고 있지 않다(Lawful의 보충적 평가는 HardToAssess와 suppApplied만 본다). 또 달리 시가로 볼 자료가 없다는 구절, 과세관청의 평가방법을 말하는 사실 구절이 없어 HardToAssess w·Lawful w도 끌어낼 수 없다. 처분가액이 시가가 아니라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호로 개정되기 전의 것) 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s10] 원문: "이 사건 피상속인인 소외 1" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "소외 망인'이라 한다)이 1993. 11. 8. 사망한 후" -/
  f3 : w.baseDate = 19931108
  /-- [s10] 원문: "원고 1, 원고 2는 1993. 12. 27. 소외 2에게 이 사건 부동산을 금 1,200,000,000원에 긴급히 매도하고" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 19931227 ∧ e.amount = 1200000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 부동산의 처분가액 금 1,200,000,000원은 토지의 공시지가와 건물의 과세시가표준액으로 평가한 금액은 물론 매도 직후의 감정평가액에도 훨씬 못 미치는 것으로서 일반적이고 정상적인 거래에 의하여 형성된 객관적 교환가격을 적절하게 반영하지 못한 지나치게 저렴한 가격이라 할 것이다" -/
  a1 : ∀ e, e ∈ w.evidence → e.amount = 1200000000 → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → e.amount = 1200000000 → ¬ MarketValue w e := by
  intro e he h
  exact not_market_of_not_sound (ha.a1 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19931108
    evidence := [{ kind := .sale, amount := 1200000000, date := some 19931227, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C97Nu1679
