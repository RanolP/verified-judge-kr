import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2006-10-26 선고 2005두3714 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-10-26_2005두3714.md` (sha256 `77fe06cd83e4ff83…`).
문장 대장: `docs/inh60/ledger/2005두3714.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2005Du3714

namespace I1

/-!
## 쟁점 2005두3714-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s12] 원문: "같은 취지에서 원심이 위 주식 거래가액이 시가에 해당함을 전제로 하는 피고의 이 사건 처분은 위법하다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것)" -/
  f1 : w.act = some .ietga
  /-- [s9] 원문: "이 사건 상속개시일 무렵인 1999. 3. 12." -/
  f2 : w.cause = .inheritance
  /-- [s12] 원문: "위 주식 거래가액이 시가에 해당함을 전제로 하는 피고의 이 사건 처분" -/
  f3 : w.method = .market
  /-- [s11] 원문: "소외 2에게 신한생명 주식 30,000주를 1주당 3,000원에 매도한 거래" -/
  f4 : ∃ e, e ∈ w.used ∧ e.kind = .sale ∧ e.amount = 3000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 주식 거래의 1주당 가격 3,000원은 신한생명 주식의 객관적인 교환가치를 적정하게 반영하는 가액이라고 보기 어렵다" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .sale → e.amount = 3000 → ¬ w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hk, hamt⟩ := hf.f4
  exact not_lawful_market_of_not_market hf.f3 hu (not_market_of_not_sound (ha.a1 e hu hk hamt))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    method := .market
    used := [{ kind := .sale, amount := 3000, date := some 19990312, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2005두3714-3 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s21] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (rule_gap): 쟁점은 구 시행령 제50조 제6항(상속개시일 당시 고시되어 있는 개별공시지가를 적용)이 모법의 위임이 없거나 시가주의 원칙에 위배되어 무효인지다. 규칙은 법 제61조와 그 시행령의 산식을 옮기지 않고 suppApplied로만 받으며, 위임명령의 효력을 다루는 법리가 없다. 판결문에는 그 토지의 시가를 산정하기 어렵다는 판단, 과세관청이 보충적 평가방법(개별공시지가)으로 평가했다는 사실, 상속개시일의 날짜를 직접 적은 구절도 없다. 법원의 판단(s18, s21)은 규정의 효력에 관한 것이어서 '보충적 평가방법을 법령대로 적용했다'(suppApplied)는 판단 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제61조 제1항 제1호" -/
  f1 : w.act = some .ietga
  /-- [s27] 원문: "상속개시일 이후에 고시된 개별공시지가를 적용하여 상속세를 적게 납부한" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C2005Du3714
