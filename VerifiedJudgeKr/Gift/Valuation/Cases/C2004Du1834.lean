import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2008-02-01 선고 2004두1834 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-02-01_2004두1834.md` (sha256 `8a8abde7c863d64f…`).
문장 대장: `docs/inh60/ledger/2004두1834.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2004Du1834

namespace I2

/-!
## 쟁점 2004두1834-2 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s17] 원문: "원심의 이러한 판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 감정평가의 취사에 관한 채증법칙 위반이나 심리미진 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: retrospective
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s16] 원문: "원고들이 1998. 12. 30. 소외 1로부터 이 사건 제2 토지 중 각 일부지분을 증여받은" -/
  f2 : w.cause = .gift
  /-- [s16] 원문: "증여일인 1998. 12. 30." -/
  f3 : w.baseDate = 19981230
  /-- [s16] 원문: "이 사건 제2 토지 중 각 일부지분을 증여받은" -/
  f4 : w.asset = .land
  /-- [s16] 원문: "보충적 평가방법에 의하여 평가한 이 사건 부과처분" -/
  f5 : w.method = .supplementary
  /-- [s16] 원문: "1999. 3. 25. 2개 감정평가법인의 감정평가액의 평균액을 증여가액으로 계산하여 증여세를 신고·납부한" -/
  f6 : w.filedOn = some 19990325
  /-- [s16] 원문: "2개 감정평가법인의 감정평가액의 평균액을 증여가액으로 계산하여" -/
  f7 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.appraisers = 2
  /-- [s16] 원문: "제1심 법원의 시가감정촉탁에 의하여 중앙감정평가법인(감정평가사 소외 2)이 증여일인 1998. 12. 30.을 기준으로 증여재산을 감정평가한 가격" -/
  f8 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.appraisers = 1 ∧ e.asOf = some 19981230

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이들 감정평가들은 객관적이고 합리적으로 평가된 것으로 볼 수 없고" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → e.appraisers = 2 → ¬ w.sound e
  /-- [s16] 원문: "적정한 비교표준지를 선정하고 당시의 부동산시세의 하락추세를 적절히 반영하고 있으며 비교표준지와의 품등비교 등도 적정한 것으로 보여" -/
  a2 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → e.appraisers = 1 → e.asOf = some 19981230 → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Lawful w := by
  obtain ⟨e, he, hk, ho, hn, hd⟩ := hf.f8
  refine not_lawful_supp_of_market hf.f5 ?_ ?_
  · exact not_hard_of_market he (.general e ho (ha.a2 e he hk hn hd) (Or.inl ⟨hk, by rw [hd, hf.f3]⟩))
  · intro hdm
    have h := hdm.2
    rw [hf.f4] at h
    cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .gift
    baseDate := 19981230
    asset := .land
    method := .supplementary
    filedOn := some 19990325
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, appraisers := 2 }, { kind := .appraisal, amount := 0, date := none, own := true, asOf := some 19981230, appraisers := 1 }]
    sound := fun e => e.appraisers = 1 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl, rfl, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl, rfl, rfl⟩⟩, ⟨?_, ?_⟩⟩
  · intro e _ _ h2 hs
    have h1 : e.appraisers = 1 := hs
    omega
  · intro e _ _ h1 _
    exact h1

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2004Du1834
