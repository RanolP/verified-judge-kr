import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-05-14 선고 2024두31963 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-05-14_2024두31963.md` (sha256 `6fe000781569a0b4…`).
문장 대장: `docs/inh60/ledger/2024두31963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2024Du31963

namespace I1

/-!
## 쟁점 2024두31963-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s31] 원문: "시가로 인정할 수 없다고 본 원심의 판단은 결론에 있어 정당하다"

이 판결이 스스로 세운 법리로 증명함: special_change
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s10] 원문: "이 사건 부동산을 증여하였다" -/
  f2 : w.cause = .gift
  /-- [s10] 원문: "2019. 7. 29. 아들인 원고 1, 원고 3과 며느리인 원고 2, 원고 4에게 이 사건 부동산을 증여하였다" -/
  f3 : w.baseDate = 20190729
  /-- [s15] 원문: "이 사건 부동산의 시가에 해당함을 전제로 증여세를 산정하여" -/
  f4 : w.method = .market
  /-- [s15] 원문: "피고는 이 사건 부동산에 관한 위 감정가액 평균인 6,191,081,776원(이하 ‘이 사건 감정가액’이라 한다)이 이 사건 부동산의 시가에 해당함을 전제로" -/
  f5 : ∃ e, e ∈ w.used ∧ e.kind = .appraisal ∧ e.own = true ∧ e.amount = 6191081776
  /-- [s14] 원문: "삼일감정평가법인은 2020. 4. 27. 6,228,116,160원으로, 태평양감정평가법인은 같은 달 28일 6,154,047,392원으로 각각 평가하였다" -/
  f6 : ∀ e, e ∈ w.used → e.amount = 6191081776 → e.date = some 20200427 ∨ e.date = some 20200428
  /-- [s13] 원문: "가격산정 기준일을 2019. 10. 27.로 정하여 이 사건 부동산에 관한 감정평가를 의뢰하였다" -/
  f7 : ∀ e, e ∈ w.used → e.amount = 6191081776 → e.asOf = some 20191027

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s31] 원문: "이 사건 감정가액의 경우 가격변동의 특별한 사정이 없다고 볼 수 없어" -/
  a1 : ∀ e, e ∈ w.used → e.amount = 6191081776 → ¬ w.stable e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, hu, hk, ho, hamt⟩ := hf.f5
  refine not_lawful_market_of_not_market hf.f4 hu (not_market_of_unstable ho ?_ ?_)
  · intro h
    cases h with
    | inl h =>
      have h2 := h.2
      rw [hf.f7 e hu hamt, hf.f3] at h2
      simp at h2
    | inr h => exact ha.a1 e hu hamt h
  · cases hf.f6 e hu hamt with
    | inl hd => exact not_datesIn_of hd (not_inPeriod_of hf.f2 hf.f3 rfl)
    | inr hd => exact not_datesIn_of hd (not_inPeriod_of hf.f2 hf.f3 rfl)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 20190729
    method := .market
    used := [{ kind := .appraisal, amount := 6191081776, date := some 20200428, own := true, asOf := some 20191027, appraisers := 2 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl⟩, ?_, ?_⟩, ⟨?_⟩⟩
  · intro e he _
    rw [List.mem_singleton.mp he]
    exact Or.inr rfl
  · intro e he _
    rw [List.mem_singleton.mp he]
  · intro e _ _ h
    exact h

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2024Du31963
