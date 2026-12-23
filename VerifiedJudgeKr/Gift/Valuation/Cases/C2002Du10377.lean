import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2004-03-12 선고 2002두10377 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-03-12_2002두10377.md` (sha256 `719e1329ac859a8e…`).
문장 대장: `docs/inh60/ledger/2002두10377.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2002Du10377

namespace I1

/-!
## 쟁점 2002두10377-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s10] 원문: "원심의 위와 같은 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세및증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s9] 원문: "소외 1로부터 토지를 증여받은" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "원고가 1998. 12. 28. 아버지인 소외 1로부터 토지를 증여받은" -/
  f3 : w.baseDate = 19981228
  /-- [s9] 원문: "토지를 증여받은" -/
  f4 : w.asset = .land
  /-- [s9] 원문: "보충적 평가방법에 의하여 평가한 이 사건 제1부과처분" -/
  f5 : w.method = .supplementary
  /-- [s9] 원문: "중앙감정평가법인이 2001. 10. 25. 증여일 무렵인 1998. 12. 30.을 기준으로 증여재산을 감정평가한" -/
  f6 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 19981230
  /-- [s9] 원문: "1999. 3. 25. 2개 감정평가법인의 감정평가액의 평균액을 증여가액으로 계산하여 증여세를 신고·납부한" -/
  f7 : w.filedOn = some 19990325
  /-- [s9] 원문: "2개 감정평가법인의 감정평가액의 평균액을 증여가액으로 계산하여 증여세를 신고·납부한" -/
  f8 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.appraisers = 2

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "적정한 비교표준지를 선정하고 당시의 부동산시세의 하락추세를 적절히 반영하고 있으며 비교표준지와의 품등비교 등도 적정한 것으로 보여" -/
  a1 : ∀ e, e ∈ w.evidence → e.asOf = some 19981230 → w.sound e
  /-- [s9] 원문: "증여일 무렵인 1998. 12. 30.을 기준으로 증여재산을 감정평가한 가격은 적정한 비교표준지를 선정하고 당시의 부동산시세의 하락추세를 적절히 반영하고 있으며 비교표준지와의 품등비교 등도 적정한 것으로 보여 이를 시가로 봄이 상당하다" -/
  a2 : ∀ e, e ∈ w.evidence → e.asOf = some 19981230 → MarketValue w e
  /-- [s9] 원문: "이들 감정평가들은 그 판시와 같은 점에서 객관적이고 합리적으로 평가된 것으로 볼 수 없고" -/
  a3 : ∀ e, e ∈ w.evidence → e.appraisers = 2 → ¬ w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, he, hk, ho, hd⟩ := hf.f6
  refine not_lawful_supp_of_market hf.f5 (not_hard_of_market he (ha.a2 e he hd)) ?_
  intro h
  have h2 := h.2
  rw [hf.f4] at h2
  cases h2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 19981228
    asset := .land
    method := .supplementary
    filedOn := some 19990325
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 19981230 }, { kind := .appraisal, amount := 0, date := none, own := true, appraisers := 2 }]
    sound := fun e => e.asOf = some 19981230
    stable := fun e => e.asOf = some 19981230 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl, rfl, rfl⟩, rfl, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl, rfl⟩⟩, ⟨?_, ?_, ?_⟩⟩
  · intro e _ h
    exact h
  · intro e he h
    simp [model, World.base] at he
    rcases he with rfl | rfl
    · exact .general _ rfl rfl (Or.inr rfl)
    · simp at h
  · intro e he h2 hs
    simp [model, World.base] at he hs
    rcases he with rfl | rfl
    · simp at h2
    · simp at hs

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2002Du10377
