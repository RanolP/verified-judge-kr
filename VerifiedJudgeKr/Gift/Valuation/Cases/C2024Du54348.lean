import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-05-08 선고 2024두54348 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-05-08_2024두54348.md` (sha256 `68683f78057c633f…`).
문장 대장: `docs/inh60/ledger/2024두54348.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2024Du54348

namespace I1

/-!
## 쟁점 2024두54348-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s41] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 조세법률주의 및 조세평등주의 등에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: office_appraisal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s11] 원문: "피상속인이 2019. 4. 22. 사망함에 따라" -/
  f2 : w.cause = .inheritance
  /-- [s11] 원문: "피상속인이 2019. 4. 22. 사망함에 따라" -/
  f3 : w.baseDate = 20190422
  /-- [s14] 원문: "위 2개 감정평가액의 평균액 18,236,387,650원(이하 ‘이 사건 감정가액’이라 한다)을 이 사건 부동산의 시가로 보아" -/
  f4 : w.method = .market
  /-- [s14] 원문: "2곳의 감정평가법인(주식회사 제일감정평가법인 및 감정평가법인 대일감정원)에 가격산정기준일을 2019. 10. 23.로 정하여 이 사건 부동산에 대한 감정평가를 의뢰하였고, 2020. 7. 15.경 위 2개 감정평가액의 평균액 18,236,387,650원" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 20191023 ∧ e.appraisers = 2 ∧ e.amount = 18236387650
  /-- [s15] 원문: "피고는 2020. 10. 5. 원고들의 상속세를 총 12,907,871,412원으로 결정한 후" -/
  f6 : w.assessedOn = some 20201005
  /-- [s14] 원문: "2020. 5.경 2곳의 감정평가법인(주식회사 제일감정평가법인 및 감정평가법인 대일감정원)에 가격산정기준일을 2019. 10. 23.로 정하여 이 사건 부동산에 대한 감정평가를 의뢰하였고" -/
  f7 : ∃ c, w.officeCommissionedOn = some c ∧ 20200501 ≤ c ∧ c ≤ 20200531

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s40] 원문: "이는 기존 감정가액이 존재하지 아니한 상태에서 과세관청이 구 상증세법 시행령 제49조 제1항 단서에 따라 적극적으로 감정을 의뢰하는 경우" -/
  a1 : w.priorAppraisal = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OfficeAppraisalAllowed w := by
  obtain ⟨c, hc, h1, h2⟩ := hf.f7
  refine ⟨by simp [NewLaw, hf.f1], by rw [hf.f3]; decide, ha.a1, c, hc, ?_, ?_⟩
  · rw [hf.f2, hf.f3]
    exact Nat.lt_of_lt_of_le (by decide) h1
  · rw [hf.f2, hf.f3]
    exact Nat.le_trans h2 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20190422
    method := .market
    used := [{ kind := .appraisal, amount := 18236387650, date := none, own := true, asOf := some 20191023, appraisers := 2 }]
    assessedOn := some 20201005
    officeCommissionedOn := some 20200515
    priorAppraisal := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2024두54348-3 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s65] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 구 상증세법 시행령 제49조 제1항 단서에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: special_change
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s11] 원문: "피상속인이 2019. 4. 22. 사망함에 따라" -/
  f2 : w.cause = .inheritance
  /-- [s11] 원문: "피상속인이 2019. 4. 22. 사망함에 따라" -/
  f3 : w.baseDate = 20190422
  /-- [s14] 원문: "위 2개 감정평가액의 평균액 18,236,387,650원(이하 ‘이 사건 감정가액’이라 한다)을 이 사건 부동산의 시가로 보아" -/
  f4 : w.method = .market
  /-- [s14] 원문: "2곳의 감정평가법인(주식회사 제일감정평가법인 및 감정평가법인 대일감정원)에 가격산정기준일을 2019. 10. 23.로 정하여 이 사건 부동산에 대한 감정평가를 의뢰하였고, 2020. 7. 15.경 위 2개 감정평가액의 평균액 18,236,387,650원" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 20191023 ∧ e.appraisers = 2 ∧ e.amount = 18236387650
  /-- [s15] 원문: "피고는 2020. 10. 5. 원고들의 상속세를 총 12,907,871,412원으로 결정한 후" -/
  f6 : w.assessedOn = some 20201005

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s64] 원문: "상속개시일과 가격산정기준일 사이에 가격변동의 특별한 사정이 없었다는 점에 대해 과세관청의 증명이 필요한데 이를 증명할 만한 자료가 없으므로" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .appraisal → ¬ w.stable e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hk, ho, hp⟩ := hf.f5
  refine not_lawful_market_of_not_market hf.f4 hu (not_market_of_unstable ho ?_ ?_)
  · intro h
    cases h with
    | inl h =>
      have h2 := h.2
      rw [hp.1, hf.f3] at h2
      exact absurd h2 (by decide)
    | inr h => exact ha.a1 e hu hk h
  · intro h
    cases h.2 hk with
    | inl h14 =>
      unfold Rule2014Off at h14
      rw [hf.f6] at h14
      exact absurd h14 (by decide)
    | inr hx =>
      obtain ⟨p, hp1, hp2⟩ := hx
      rw [hp.1] at hp1
      cases hp1
      exact not_inPeriod_of hf.f2 hf.f3 rfl hp2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20190422
    assessedOn := some 20201005
    method := .market
    used := [{ kind := .appraisal, amount := 18236387650, date := none, own := true, asOf := some 20191023, appraisers := 2 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl, rfl⟩, rfl⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2024두54348-4 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s78] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 구 상증세법 제60조 제2항 등에 관한 법리를 오해하는 등의 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: illustrative
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s77] 원문: "상속개시일인 2019. 4. 22." -/
  f2 : w.baseDate = 20190422
  /-- [s77] 원문: "원심이 선임한 감정인으로 하여금 가격산정기준일을 상속개시일인 2019. 4. 22.로 하여 이 사건 부동산에 관한 감정평가를 실시하게 한" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 20190422

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s77] 원문: "그 평가방법에 위법하거나 부당한 점이 없다고 보아 해당 감정 결과에 따라 이 사건 부동산의 시가를 인정하고" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → e.asOf = some 20190422 → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HardToAssess w := by
  obtain ⟨e, he, hk, ho, hd⟩ := hf.f3
  exact not_hard_of_market he (.general e ho (ha.a1 e he hk hd) (Or.inl ⟨hk, by rw [hd, hf.f2]⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    baseDate := 20190422
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 20190422 }]
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _
  trivial

#assert_no_extra_axioms consistent

end I4

end VJK.Gift.Valuation.Cases.C2024Du54348
