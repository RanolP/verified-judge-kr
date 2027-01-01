import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-04-30 선고 2024두61780 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-30_2024두61780.md` (sha256 `a83fdae03cd4008c…`).
문장 대장: `docs/inh60/ledger/2024두61780.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2024Du61780

namespace I1

/-!
## 쟁점 2024두61780-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s43] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 구 상증세법상 시가주의의 원칙 및 조세법률주의와 조세평등주의에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: office_appraisal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s10] 원문: "피상속인’이라 한다)가 사망함에 따라" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "원고는 2019. 4. 9. 모친인 소외인(이하 ‘피상속인’이라 한다)가 사망함에 따라" -/
  f3 : w.baseDate = 20190409
  /-- [s17] 원문: "이 사건 토지의 시가에 해당함을 전제로 상속세 과세표준을 산정한 다음" -/
  f4 : w.method = .market
  /-- [s17] 원문: "피고는 이 사건 토지에 관한 4개의 감정가액 평균인 11,549,988,450원(이하 ‘이 사건 감정가액’이라 한다)이 이 사건 토지의 시가에 해당함을 전제로" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ (e.appraisers = 4 ∧ e.amount = 11549988450)
  /-- [s17] 원문: "2020. 12. 1. 원고에 대하여 상속세 2,193,847,660원(납부불성실가산세 10,911,882원, 일반과소신고가산세 10,710,265원 포함)을 부과·고지하였다" -/
  f6 : w.assessedOn = some 20201201
  /-- [s15] 원문: "가격산정기준일을 서울지방국세청장과 동일하게 2019. 10. 10.로 정하여 이 사건 토지에 관한 감정평가(이하 ‘원고 측 감정평가’라 한다)를 의뢰하였다" -/
  f7 : ∀ e, e ∈ w.used → e.kind = .appraisal → e.asOf = some 20191010
  /-- [s10] 원문: "대 366.3㎡ 중 99/100 지분(이하 ‘이 사건 토지’라 한다)" -/
  f8 : w.asset = .land
  /-- [s13] 원문: "2020. 6.경 주식회사 ○○감정평가법인(이하 ‘○○감정평가법인’이라 한다)과 감정평가법인 △△감정원(이하 ‘△△감정원’이라 한다)에 가격산정기준일을 2019. 10. 10.로 정하여 이 사건 토지에 관한 감정평가(이하 ‘피고 측 감정평가’라 한다)를 의뢰하였다" -/
  f9 : ∃ c, w.officeCommissionedOn = some c ∧ 20200601 ≤ c ∧ c ≤ 20200630

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s42] 원문: "이는 기존 감정가액이 존재하지 아니한 상태에서 과세관청이 구 상증세법 시행령 제49조 제1항 단서에 따라 감정을 의뢰하는 경우" -/
  a1 : w.priorAppraisal = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OfficeAppraisalAllowed w := by
  obtain ⟨c, hc, h1, h2⟩ := hf.f9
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
    baseDate := 20190409
    asset := .land
    method := .market
    used := [{ kind := .appraisal, amount := 11549988450, date := none, own := true, asOf := some 20191010, appraisers := 4 }]
    assessedOn := some 20201201
    officeCommissionedOn := some 20200615
    priorAppraisal := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024두61780-2 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s64] 원문: "이 사건 감정가액의 경우 가격변동의 특별한 사정이 없다고 볼 수 없어 시가로 인정할 수 없다고 본 원심의 판단은 결론에 있어 정당하다"

이 판결이 스스로 세운 법리로 증명함: special_change
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s10] 원문: "피상속인’이라 한다)가 사망함에 따라" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "원고는 2019. 4. 9. 모친인 소외인(이하 ‘피상속인’이라 한다)가 사망함에 따라" -/
  f3 : w.baseDate = 20190409
  /-- [s17] 원문: "이 사건 토지의 시가에 해당함을 전제로 상속세 과세표준을 산정한 다음" -/
  f4 : w.method = .market
  /-- [s17] 원문: "피고는 이 사건 토지에 관한 4개의 감정가액 평균인 11,549,988,450원(이하 ‘이 사건 감정가액’이라 한다)이 이 사건 토지의 시가에 해당함을 전제로" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ (e.appraisers = 4 ∧ e.amount = 11549988450)
  /-- [s17] 원문: "2020. 12. 1. 원고에 대하여 상속세 2,193,847,660원(납부불성실가산세 10,911,882원, 일반과소신고가산세 10,710,265원 포함)을 부과·고지하였다" -/
  f6 : w.assessedOn = some 20201201
  /-- [s15] 원문: "가격산정기준일을 서울지방국세청장과 동일하게 2019. 10. 10.로 정하여 이 사건 토지에 관한 감정평가(이하 ‘원고 측 감정평가’라 한다)를 의뢰하였다" -/
  f7 : ∀ e, e ∈ w.used → e.kind = .appraisal → e.asOf = some 20191010
  /-- [s10] 원문: "대 366.3㎡ 중 99/100 지분(이하 ‘이 사건 토지’라 한다)" -/
  f8 : w.asset = .land

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s64] 원문: "이 사건 감정가액의 경우 가격변동의 특별한 사정이 없다고 볼 수 없어" -/
  a1 : ∀ e, e ∈ w.used → e.kind = .appraisal → ¬ w.stable e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hk, ho, _⟩ := hf.f5
  refine not_lawful_market_of_not_market hf.f4 hu (not_market_of_unstable ho ?_ ?_)
  · intro h
    cases h with
    | inl h =>
      have h2 := h.2
      rw [hf.f7 e hu hk, hf.f3] at h2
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
      rw [hf.f7 e hu hk] at hp1
      cases hp1
      exact not_inPeriod_of hf.f2 hf.f3 rfl hp2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20190409
    assessedOn := some 20201201
    asset := .land
    method := .market
    used := [{ kind := .appraisal, amount := 11549988450, date := none, own := true, asOf := some 20191010, appraisers := 4 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩, rfl, (by
    intro e he _
    rw [List.mem_singleton.mp he]), rfl⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2024두61780-3 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s78] 원문: "이러한 원심의 판단에 상고이유 주장과 같이 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나는 등의 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: court_appraisal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s77] 원문: "상속개시일인 2019. 4. 9." -/
  f2 : w.baseDate = 20190409
  /-- [s77] 원문: "원심이 선임한 감정인으로 하여금 가격산정기준일을 상속개시일인 2019. 4. 9.로 하고 공시지가기준법을 적용하여 이 사건 토지에 관한 감정평가를 실시하게 한" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 20190409

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s77] 원문: "그 평가방법에 위법하거나 부당한 점이 없다고 보아" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → e.asOf = some 20190409 → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HardToAssess w := by
  obtain ⟨e, he, hk, ho, hd⟩ := hf.f3
  exact not_hard_of_market he (.general e ho (ha.a1 e he hk hd) (Or.inl ⟨hk, by rw [hd, hf.f2]⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    baseDate := 20190409
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 20190409 }]
    sound := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ _
  trivial

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C2024Du61780
