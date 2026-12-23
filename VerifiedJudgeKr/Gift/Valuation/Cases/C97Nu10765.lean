import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1998-07-10 선고 97누10765 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-10_97누10765.md` (sha256 `d397d08574b7e0f4…`).
문장 대장: `docs/inh60/ledger/97누10765.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C97Nu10765

namespace I1

/-!
## 쟁점 97누10765-1 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s13] 원문: "원심이 위 매매가액을 이 사건 부동산의 시가로 본 것은 상속재산의 평가에 관한 법리를 오해한 위법을 저지른 것이라 할 것이다"

**미증명** (no_facts): 과세관청이 어떤 방법으로 평가했는지(매매가액을 시가로 보아 과세했는지) 말하는 사실 구절이 없다. 판결문은 원심이 매매가액을 시가로 보았다고만 한다. 그래서 w.method·w.used를 전제로 둘 수 없어 ¬ Lawful w를 끌어낼 수 없고, 법원이 다른 가액을 시가라고 한 것도 아니어서 ¬ HardToAssess w도 아니다. 매매가액이 시가가 아니라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호로 전문 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s8] 원문: "상속개시일인 1994. 6. 28." -/
  f2 : w.cause = .inheritance
  /-- [s8] 원문: "상속개시일인 1994. 6. 28." -/
  f3 : w.baseDate = 19940628
  /-- [s8] 원문: "상속개시일인 1994. 6. 28.로부터 약 4개월 25일 후인 같은 해 11. 22. 이 사건 부동산에 관하여 대금 9,660,000,000원에 매매가 이루어진 것이라고 인정한 것은 정당하고" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.date = some 19941122 ∧ e.amount = 9660000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 매매가액은 이 사건 부동산의 객관적 교환가격을 반영하는 적정가액이라고 단정하기는 어렵다" -/
  a1 : ∀ e, e ∈ w.evidence → e.amount = 9660000000 → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∀ e, e ∈ w.evidence → e.amount = 9660000000 → ¬ MarketValue w e := by
  intro e he h
  exact not_market_of_not_sound (ha.a1 e he h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    baseDate := 19940628
    evidence := [{ kind := .sale, amount := 9660000000, date := some 19941122, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C97Nu10765
