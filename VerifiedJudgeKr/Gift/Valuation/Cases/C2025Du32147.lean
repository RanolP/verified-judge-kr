import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-08-12 선고 2025두32147 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2025두32147.md` (sha256 `6c0c42b255465e0a…`).
문장 대장: `docs/inh60/ledger/2025두32147.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2025Du32147

namespace I1

/-!
## 쟁점 2025두32147-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s34] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 이 사건 규정에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: determined_value_open
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세 및 증여세법 제60조" -/
  f1 : w.act = some .ietga
  /-- [s10] 원문: "소외 1이 2014. 12. 3. 사망함에 따라" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "소외 1이 2014. 12. 3. 사망함에 따라" -/
  f3 : w.baseDate = 20141203
  /-- [s10] 원문: "답 1,064㎡(이하 ‘이 사건 토지’라 한다)를 상속하였다" -/
  f4 : w.asset = .land
  /-- [s11] 원문: "피고는 2015. 11. 24. 유일한 상속재산인 이 사건 토지의 가액을 보충적 평가방법에 따라 71,075,200원으로 평가하고" -/
  f5 : w.method = .supplementary
  /-- [s11] 원문: "피고는 2015. 11. 24. 유일한 상속재산인 이 사건 토지의 가액을 보충적 평가방법에 따라 71,075,200원으로 평가하고" -/
  f6 : w.assessedOn = some 20151124
  /-- [s11] 원문: "원고가 상속세를 신고하지 않자" -/
  f7 : w.filedOn = none
  /-- [s14] 원문: "이 사건 토지의 취득가액으로 반영하여 달라는 취지로 경정청구를 하였으나, 피고는 2022. 7. 4. 이를 거부하였다" -/
  f8 : w.determinedCost = true

theorem holding (w : World) (hf : Findings w) : DeterminedValueContestable w := by
  exact ⟨by simp [NewLaw, hf.f1], hf.f2, hf.f8, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20141203
    asset := .land
    method := .supplementary
    assessedOn := some 20151124
    determinedCost := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025두32147-2 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s48] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 이 사건 규정 및 유사재산의 매매사례가액에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세 및 증여세법 제60조" -/
  f1 : w.act = some .ietga
  /-- [s10] 원문: "소외 1이 2014. 12. 3. 사망함에 따라" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "소외 1이 2014. 12. 3. 사망함에 따라" -/
  f3 : w.baseDate = 20141203
  /-- [s10] 원문: "답 1,064㎡(이하 ‘이 사건 토지’라 한다)를 상속하였다" -/
  f4 : w.asset = .land
  /-- [s11] 원문: "피고는 2015. 11. 24. 유일한 상속재산인 이 사건 토지의 가액을 보충적 평가방법에 따라 71,075,200원으로 평가하고" -/
  f5 : w.method = .supplementary
  /-- [s11] 원문: "피고는 2015. 11. 24. 유일한 상속재산인 이 사건 토지의 가액을 보충적 평가방법에 따라 71,075,200원으로 평가하고" -/
  f6 : w.assessedOn = some 20151124
  /-- [s11] 원문: "원고가 상속세를 신고하지 않자" -/
  f7 : w.filedOn = none
  /-- [s47] 원문: "2015. 1.경 매매된 비교 대상 토지의 거래가액" -/
  f8 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = false ∧ ∃ t, e.date = some t ∧ 20150101 ≤ t ∧ t ≤ 20150131
  /-- [s14] 원문: "2곳의 감정평가법인으로부터 받은 감정가액 평균인 169,176,000원" -/
  f9 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.appraisers = 2 ∧ e.amount = 169176000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s47] 원문: "이 사건 토지와 비교 대상 토지의 면적이 다소 차이는 있지만 위 각 토지의 가액 산정 과정에서 그 면적 자체가 중요한 요인이 되었다고 볼 만한 사정이 확인되지 않는다" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.own = false → w.similar e
  /-- [s47] 원문: "비교 대상 토지의 거래가액을 기준으로 산정한 이 사건 토지의 가액은 객관성과 합리성을 갖추어" -/
  a2 : ∀ e, e ∈ w.evidence → e.kind = .sale → e.own = false → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, he, hk, ho, t, hd, h1, h2⟩ := hf.f8
  have hnew : NewLaw w := by simp [NewLaw, hf.f1]
  have hb : monthsBefore 20141203 (monthsBack .inheritance 20141203) = 20140603 := rfl
  have hfw : monthsAfter 20141203 (monthsFwd .inheritance) = 20150603 := rfl
  have hin : InPeriod w t := by
    refine inPeriod_of hf.f2 hf.f3 ?_
    unfold inPeriodOf
    rw [hb, hfw, decide_eq_true_eq]
    exact ⟨Nat.le_trans (by decide) h1, Nat.le_trans h2 (by decide)⟩
  have hfiled : FiledOk w t := by simp [FiledOk, hf.f7]
  have hm : MarketValue w e := by
    refine .similar e hnew (by rw [hf.f3]; decide) ho (Or.inr ⟨Or.inl (by rw [hf.f3]; decide), ha.a1 e he hk ho⟩) (by simp [KindOk, hk]) ⟨⟨t, hd, hin, hfiled⟩, fun h => ?_⟩ (ha.a2 e he hk ho)
    rw [hk] at h
    cases h
  refine not_lawful_supp_of_market hf.f5 (not_hard_of_market he hm) ?_
  intro hdm
  have h := hdm.2
  rw [hf.f4] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20141203
    asset := .land
    method := .supplementary
    assessedOn := some 20151124
    filedOn := none
    evidence := [{ kind := .sale, amount := 0, date := some 20150115, own := false }, { kind := .appraisal, amount := 169176000, date := none, own := true, appraisers := 2 }]
    similar := fun _ => True
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl, rfl, 20150115, rfl, by decide, by decide⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ _
    exact True.intro
  · intro e _ _ _
    exact True.intro

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2025Du32147
