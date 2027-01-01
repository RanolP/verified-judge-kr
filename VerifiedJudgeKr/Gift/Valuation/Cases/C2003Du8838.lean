import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2005-06-23 선고 2003두8838 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-06-23_2003두8838.md` (sha256 `ec265d53ee40fca9…`).
문장 대장: `docs/inh60/ledger/2003두8838.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2003Du8838

namespace I2

/-!
## 쟁점 2003두8838-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍이 가고, 거기에 장외등록법인 주식의 시가에 관한 법리 등을 오해한 위법이 있다고 할 수 없다"

**미증명** (no_facts): 법원은 장외시장 거래가격을 시가로 인정하기 어렵다고만 판단했다. HardToAssess w(시가 후보 가운데 시가인 것이 없다)를 끌어내려면 '달리 시가로 볼 자료가 없다'는 판단 구절이 있어야 하는데 판결문에 없다. 보충적 평가방법을 법령대로 적용했다는 판단(suppApplied)도 이 쟁점에는 없다. 장외시장 거래가격이 시가가 아니라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s19] 원문: "이 사건 평가기준일(합병등기일인 1996. 12. 2.)" -/
  f2 : w.baseDate = 19961202
  /-- [s17] 원문: "이 사건 증여의제일" -/
  f3 : w.cause = .gift
  /-- [s12] 원문: "장외등록법인인 주식회사 △△△(이하 ‘소외 회사’라 한다)의 주식" -/
  f4 : w.asset = .listedShare
  /-- [s19] 원문: "피고가 위 감정가액을 기초로 하여 소외 회사의 순자산가액을 산정한 것" -/
  f5 : w.method = .supplementary
  /-- [s12] 원문: "소외 회사’라 한다)의 주식은 이 사건 합병 무렵인 1996. 1.경부터 1997. 1.경까지 사이에 장외시장에서 매월 1회씩(1, 2월 및 11월에는 거래가 없었다) 약 100주 정도만이 거래된 점" -/
  f6 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ ∃ t, e.date = some t ∧ 19960101 ≤ t ∧ t ≤ 19970131

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "위 거래는 정상적이고 일반적인 거래(증권업협회가 정하는 투자유의종목 지정사유에 해당되지 않도록 하기 위하여 의도적으로 거래된 것이 아닌가하고 의심되기도 한다)가 아니어서 그 거래가격을 객관적 교환가치를 적정하게 반영한 시가로 인정하기 어렵다" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → (∃ t, e.date = some t ∧ 19960101 ≤ t ∧ t ≤ 19970131) → ¬ w.sound e

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ ¬ MarketValue w e := by
  obtain ⟨e, he, hk, ho, ht⟩ := hf.f6
  exact ⟨e, he, hk, not_market_of_not_sound (ha.a1 e he hk ht)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    baseDate := 19961202
    cause := .gift
    asset := .listedShare
    method := .supplementary
    evidence := [{ kind := .sale, amount := 15000, date := some 19960301, own := true }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, 19960301, rfl, by decide, by decide⟩⟩, ⟨?_⟩⟩
  intro e _ _ _ h
  exact h

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2003두8838-3 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s17] 원문: "앞서 본 법리와 관계 법령 및 기록에 비추어 정당한 것으로 수긍이 가고, 거기에 장외등록법인 주식의 가액 평가방법에 관한 법리를 오해한 위법 등이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: otc_rule_within_mandate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s19] 원문: "이 사건 평가기준일(합병등기일인 1996. 12. 2.)" -/
  f2 : w.baseDate = 19961202
  /-- [s17] 원문: "이 사건 증여의제일" -/
  f3 : w.cause = .gift
  /-- [s12] 원문: "장외등록법인인 주식회사 △△△(이하 ‘소외 회사’라 한다)의 주식" -/
  f4 : w.asset = .listedShare
  /-- [s19] 원문: "피고가 위 감정가액을 기초로 하여 소외 회사의 순자산가액을 산정한 것" -/
  f5 : w.method = .supplementary
  /-- [s17] 원문: "이 사건 증여의제일의 직전 달인 1996. 11.에 월간 매매거래실적이 전혀 없다는 이유로 당시 증권업협회가 정하는 기준에 의하여 투자유의종목으로 지정·고시된 사실이 있으므로" -/
  f6 : ∃ d, w.otcCautionOn = some d ∧ 19961101 ≤ d ∧ d ≤ 19961231

theorem holding (w : World) (hf : Findings w) : OtcPriceBarred w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f6
  refine ⟨by simp [OldLaw, hf.f1], hf.f4, d, hd, ?_, ?_⟩
  · rw [hf.f2]
    exact Nat.le_trans (by decide) h1
  · rw [hf.f2]
    exact Nat.le_trans h2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .gift
    baseDate := 19961202
    asset := .listedShare
    method := .supplementary
    otcCautionOn := some 19961115 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2003두8838-4 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s20] 원문: "위와 같은 원심의 판단은 정당한 것으로 수긍이 가고, 거기에 실질과세의 원칙 또는 순자산가액의 산정방법에 관한 법리를 오해한 위법 등이 있다고 할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1996. 12. 30. 법률 제5193호 상속세및증여세법으로 전문 개정되기 전의 것) 제9조" -/
  f1 : w.act = some .old
  /-- [s19] 원문: "이 사건 평가기준일(합병등기일인 1996. 12. 2.)" -/
  f2 : w.baseDate = 19961202
  /-- [s19] 원문: "피고가 위 감정가액을 기초로 하여 소외 회사의 순자산가액을 산정한 것" -/
  f3 : w.method = .market
  /-- [s19] 원문: "공신력 있는 감정기관인 ○○○○○이 소외 회사 소유 부동산의 가액을 감정평가한 감정가액은 그 평가시점을 1997. 1. 1.로 한 것이어서" -/
  f4 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 19970101
  /-- [s19] 원문: "피고가 위 감정가액을 기초로 하여 소외 회사의 순자산가액을 산정한 것" -/
  f5 : ∀ e, e ∈ w.used → e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 19970101

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "위 감정가액은 합병등기일 당시의 부동산의 가액을 적정하게 반영하고 있다고 봄이 상당하므로" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .appraisal → w.sound e
  /-- [s19] 원문: "위와 같은 짧은 기간 동안에라도 급격한 지가상승을 초래할 만한 특별한 사정이 존재하였다고 볼만한 아무런 자료가 없는" -/
  a2 : ∀ e, e ∈ w.used → e.kind = .appraisal → w.stable e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w := by
  simp only [Lawful, hf.f3]
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have hn := h.1
    simp [NewLaw, hf.f1] at hn
  · obtain ⟨e, he, _⟩ := hf.f4
    intro h
    rw [h] at he
    cases he
  · intro e he
    obtain ⟨hk, ho, _⟩ := hf.f5 e he
    exact .general e ho (ha.a1 e he hk) (Or.inr (ha.a2 e he hk))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    baseDate := 19961202
    method := .market
    used := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 19970101 }]
    sound := fun _ => True
    stable := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩, ?_⟩, ⟨?_, ?_⟩⟩
  · intro e he
    simp [model, World.base] at he
    subst he
    exact ⟨rfl, rfl, rfl⟩
  · intro e _ _
    trivial
  · intro e _ _
    trivial

#assert_no_extra_axioms consistent

end I4

end VJK.Gift.Valuation.Cases.C2003Du8838
