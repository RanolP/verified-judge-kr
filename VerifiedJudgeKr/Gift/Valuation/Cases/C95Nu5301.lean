import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1996-05-10 선고 95누5301 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-05-10_95누5301.md` (sha256 `583099047a9d6ce3…`).
문장 대장: `docs/inh60/ledger/95누5301.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C95Nu5301

namespace I3

/-!
## 쟁점 95누5301-3 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s19] 원문: "위 ○○사옥은 한라건설의 주식을 평가함에 있어 이를 그 자산으로 취급할 수 없다고 할 것이므로, 원심판단은 정당하고"

**미증명** (no_facts): 판결문은 과세관청이 ○○사옥을 한라건설의 자산으로 보고 저당권의 채권최고액을 적용해 1주당 1,637원으로 평가했다고만 적고(s12), 그 평가가 보충적 평가방법(구 시행령 제5조 제5항)에 의한 것인지 시가로 본 것인지를 말하는 구절이 없다(w.method의 근거가 없다). 자산 산입이 잘못이라는 판단(¬ w.suppApplied)만으로는 ¬ Lawful w가 나오지 않는다. 저당권 채권최고액에 의한 평가(구 상속세법 제9조 제4항)는 규칙에 옮겨져 있지도 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990. 12. 31. 법률 제4283호로 개정되기 전의 것) 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s10] 원문: "원고는 1986. 9. 11. 자신이 소유하고 있던 소외 한라건설 주식회사(이하 한라건설이라 한다)의 발행주식 542,000주를 1주당 금 500원으로 계산하여 특수관계에 있는 소외 1에게 금 271,000,000원에 양도하였다" -/
  f2 : w.baseDate = 19860911

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "피고가 이를 한라건설의 자산으로 본 것은 부당하다고 판단하였는바, 사실이 위와 같다면 위 ○○사옥은 한라건설의 주식을 평가함에 있어 이를 그 자산으로 취급할 수 없다고 할 것이므로, 원심판단은 정당하고" -/
  a1 : ¬ w.suppApplied

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.method = .supplementary → ¬ Lawful w := by
  intro hm
  exact not_lawful_supp_of_misapplied hm ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    baseDate := 19860911 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 95누5301-4 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s29] 원문: "이는 저가양도에 해당하지 아니한다고 본 원심의 결론은 정당하고, 거기에 기업공개가 예정된 주식의 시가에 관한 법리오해"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "상속세법시행령(1990. 5. 1. 대통령령 제12993호로 개정되기 전의 것, 이하 같다) 제5조 제5항 제1호 (나)목에 의하여 평가한 가액에 의할 수밖에 없고" -/
  f1 : w.act = some .old
  /-- [s22] 원문: "기업공개가 예정되어 있던 소외 현대해상화재보험의 각 발행주식" -/
  f2 : w.asset = .unlistedShare
  /-- [s25] 원문: "피고는 현대해상화재보험 주식의 양도 당시 시가를 유가증권인수업무에관한규정 및 유가증권분석에관한기준에 따라 평가된 위 공모주가액인 금 26,000원으로 보고" -/
  f3 : w.method = .market
  /-- [s27] 원문: "피고가 위 양도주식의 시가로 본 공모주가액 주당 금 26,000원" -/
  f4 : ∃ e, e ∈ w.used ∧ e.amount = 26000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "위 공모주식가액을 이 사건 주식양도가 이루어진 1988. 5. 25. 및 1988. 6. 25. 당시의 주식의 시가를 객관적이고 합리적으로 반영한 것이라고 보기는 어렵다" -/
  a1 : ∀ e, e ∈ w.used → e.amount = 26000 → ¬ w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hamt⟩ := hf.f4
  exact not_lawful_market_of_not_market hf.f3 hu (not_market_of_not_sound (ha.a1 e hu hamt))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    asset := .unlistedShare
    method := .market
    used := [{ kind := .sale, amount := 26000, date := none, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I4

namespace I6

/-!
## 쟁점 95누5301-6 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s40] 원문: "이 점에 관한 논지 역시 이유 없다"

**미증명** (no_facts): s39의 법리(담보재산 평가 규정은 주식 자체가 담보인 경우에만 적용하고 순자산가액 산정에는 적용하지 않는다)는 규칙(`Misapplied`)에 옮겼다. 그러나 s37은 과세관청이 1주당 가액을 산정하며 법 제9조 제4항·시행령 제5조의2를 적용했다고만 하고, 그 적용이 순자산가액 산정에 관한 것이며 주식 자체에는 담보가 없었다는 사실 문장이 없다(`netAssetPledgeRule`). 그 사실이 있으면 위법 사유가 된다는 것만 부분 증명했다. 쓴 가액이 시가가 아니라는 말도 없다(99두8459에 따라 2027-01에 더한 요건).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "상속세법(1990. 12. 31. 법률 제 4283호로 개정되기 전의 것, 이하 같다) 제9조 제4항" -/
  f1 : w.act = some .old
  /-- [s36] 원문: "1988. 5. 31. 특수관계자인 소외 4에게 주당 8,500원씩 1,800,000주를 양도하였다" -/
  f2 : w.baseDate = 19880531
  /-- [s37] 원문: "피고는 현대엔진 주식의 양도 당시의 가액을 상속세법시행령 제5조 제5항의 평가방법에 따라 평가하면서" -/
  f3 : w.method = .supplementary

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.netAssetPledgeRule = true → (∃ e, e ∈ w.netAssetUsed ∧ ¬ MarketValue w e) → Misapplied w := by
  intro h he
  exact ⟨hf.f3, Or.inr ⟨by simp [OldLaw, hf.f1], h, he⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    baseDate := 19880531
    method := .supplementary }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I6

end VJK.Gift.Valuation.Cases.C95Nu5301
