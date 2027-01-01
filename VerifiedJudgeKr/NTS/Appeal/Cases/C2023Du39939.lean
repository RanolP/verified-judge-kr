import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2023-08-31 선고 2023두39939 (취득세부과처분취소등)

원문: precedent-kr `세무/대법원/대법원_2023-08-31_2023두39939.md` (sha256 `1d64de65c656ca2e…`).
문장 대장: `docs/nts55/ledger/2023두39939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2023Du39939

namespace I1

/-!
## 쟁점 2023두39939-1 — 검증용(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s12] 원문: "주위적 청구 부분은 달리 행정소송법 제20조 제1항 단서에 규정된 특별한 사정이 있음을 인정할 자료가 없으므로, 제소기간의 경과로 부적법하다"

이 판결이 스스로 세운 법리로 증명함: service_known
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 소를 2020. 7. 29. 제기한 사실" -/
  f1 : w.suitFiled = some 20200729
  /-- [s11] 원문: "위 각 징수(부과)처분과 각 독촉처분에 대해서는 심판청구 등의 임의적 전심절차를 거치지 않은 사실" -/
  f2 : (w.claim .objection).made = false
  /-- [s11] 원문: "위 각 징수(부과)처분과 각 독촉처분에 대해서는 심판청구 등의 임의적 전심절차를 거치지 않은 사실" -/
  f3 : (w.claim .review).made = false
  /-- [s11] 원문: "위 각 징수(부과)처분과 각 독촉처분에 대해서는 심판청구 등의 임의적 전심절차를 거치지 않은 사실" -/
  f4 : (w.claim .tribunal).made = false
  /-- [s11] 원문: "위 각 징수(부과)처분과 각 독촉처분의 처분서 송달일부터는 90일이 경과한 후에 제기된 사실" -/
  f5 : ∃ b, w.dispNotice = some b ∧ toDays b + 90 < toDays 20200729
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.holidays = none

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  obtain ⟨b, hb, hlt⟩ := hf.f5
  cases ht : w.tax with
  | national => exact unlawful_of_notExhausted w (notExhausted_of_none w ht hf.f3 hf.f4)
  | localTax =>
    refine unlawful_of_suitLate w (Or.inr ⟨⟨ht, 20200729, hf.f1, by decide, by decide⟩, 20200729, .filed _ hf.f1,
      .known b hf.f2 hf.f4 (Or.inr hb) ?_⟩)
    intro h
    have hd : toDays 20200729 = toDays 20200728 + 1 := by decide
    have ho : isOff 20080321 false w.hol (toDays 20200728) = false := by
      simp only [World.hol, hf.f6]
      decide
    have hr := rollEnd_le_of_open _ (toDays b + 90) (toDays 20200728) (by omega) ho
    simp only [HsaWithin, onTime, decide_eq_true_eq] at h
    omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .localTax
    dispNotice := some 20191209
    suitFiled := some 20200729 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, ⟨20191209, rfl, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023두39939-2 — 검증용(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s11] 원문: "이 사건 소는 위 심판청구에 대한 조세심판원 기각결정 송달일부터 90일 이내에 제기된 반면"

**미증명** (no_facts): 제소기간 준수(HsaTimely.decision)에는 재결이 있은 날부터 1년 요건을 채우기 위한 심판청구일((w.claim .tribunal).filed)이 필요한데 판결문에 심판청구일·결정일이 없다. 또 이 부분 소가 적법하다는 명시적 결론 문장이 없다(본안 판단으로 나아갔을 뿐이다). 임의적 전치라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "이 사건 거부처분의 계약보증금에 관한 부분 중 취득세 표준세율을 초과하는 취득세 부분과 관련 지방교육세 부분" -/
  f1 : w.tax = .localTax
  /-- [s11] 원문: "이 사건 소를 2020. 7. 29. 제기한 사실" -/
  f2 : w.suitFiled = some 20200729
  /-- [s11] 원문: "이 사건 거부처분에 대해서는 조세심판원에 심판청구를 하였으나" -/
  f3 : (w.claim .tribunal).made = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 소는 위 심판청구에 대한 조세심판원 기각결정 송달일부터 90일 이내에 제기된 반면" -/
  a1 : ∃ b, DecisionNoticed w .tribunal b ∧ HsaWithin w b 20200729

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Optional w := by
  exact ⟨hf.f1, 20200729, hf.f2, by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .localTax
    suitFiled := some 20200729
    claim := fun s => match s with
      | .tribunal => { made := true, notice := some 20200601 }
      | _ => {} }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨20200601, Or.inl rfl, ?_⟩⟩
  simp only [HsaWithin, World.hol, model, World.base]
  decide

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Appeal.Cases.C2023Du39939
