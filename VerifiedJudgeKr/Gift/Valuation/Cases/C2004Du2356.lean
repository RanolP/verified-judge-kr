import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2005-09-30 선고 2004두2356 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-09-30_2004두2356.md` (sha256 `78357ea7a9320c2a…`).
문장 대장: `docs/inh60/ledger/2004두2356.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2004Du2356

namespace I1

/-!
## 쟁점 2004두2356-1 — 보정용

법원의 결론: 과세관청의 평가방법이 위법하다
[s21] 원문: "이 사건 상속세(본세) 부과처분(그 결정세액이 2,623,455,848원으로서 원심이 인정한 정당한 세액보다 33,621,203원이 더 많다)이 정당하다고 할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: market_proved_in_suit, retrospective
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s9] 원문: "이 사건 상속개시일인 1999. 2. 7." -/
  f2 : w.cause = .inheritance ∧ w.baseDate = 19990207
  /-- [s9] 원문: "제1심법원의 촉탁에 의하여 이루어진 대한감정평가법인의 감정평가액은 가격시점을 이 사건 상속개시일인 1999. 2. 7.로 하고 있을" -/
  f3 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 19990207
  /-- [s9] 원문: "원고들이 상속세 신고 당시 이 사건 부동산의 가액산정 근거로 삼은 한국감정원의 감정평가액은 그 가격시점을 이 사건 상속개시일이 아닌 1999. 6. 9.로 하고 있고" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 19990609

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "대한감정평가법인의 감정평가액이 보다 객관적이고 합리적인 평가방법에 의하여 평가된 가액으로 이 사건 부동산의 객관적 교환가격을 적정하게 반영하는" -/
  a1 : ∀ e, e ∈ w.evidence → e.kind = .appraisal → e.asOf = some 19990207 → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HardToAssess w := by
  obtain ⟨e, he, hk, ho, hd⟩ := hf.f3
  exact not_hard_of_market he (.general e ho (ha.a1 e he hk hd) (Or.inl ⟨hk, by rw [hd, hf.f2.2]⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 19990207
    evidence := [{ kind := .appraisal, amount := 0, date := none, own := true, asOf := some 19990207 }, { kind := .appraisal, amount := 0, date := none, own := true, asOf := some 19990609 }]
    sound := fun e => e.asOf = some 19990207 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, ⟨rfl, rfl⟩, ⟨_, List.mem_cons_self _ _, rfl, rfl, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl, rfl⟩⟩, ⟨?_⟩⟩
  intro e _ _ h
  exact h

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004두2356-2 — 보정용

법원의 결론: 과세관청의 평가방법이 적법하다
[s13] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고"

**미증명** (no_facts): Lawful w의 보충적 평가 쪽은 HardToAssess w(시가를 산정하기 어려움)를 요구하는데, 판결문에는 이 사건 주차시설의 시가 자료가 있는지·시가를 산정하기 어려운지 말하는 구절이 없다. 쟁점은 건물인지 구축물인지(어느 보충적 평가방법을 쓸지)뿐이었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(1999. 12. 28. 법률 제6048호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s9] 원문: "이 사건 상속개시일인 1999. 2. 7." -/
  f2 : w.cause = .inheritance ∧ w.baseDate = 19990207
  /-- [s12] 원문: "피고가 이 사건 주차시설이 ‘건물’이 아닌 ‘구축물’에 해당하는 것으로 보고 보충적 평가방법에 따라 그 가액을 평가한" -/
  f3 : w.method = .supplementary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고가 이 사건 주차시설이 ‘건물’이 아닌 ‘구축물’에 해당하는 것으로 보고 보충적 평가방법에 따라 그 가액을 평가한 것은 적법하다" -/
  a1 : w.suppApplied

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 19990207
    method := .supplementary
    suppApplied := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.Valuation.Cases.C2004Du2356
