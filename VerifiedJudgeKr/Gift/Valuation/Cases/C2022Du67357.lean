import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2026-08-12 선고 2022두67357 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-08-12_2022두67357.md` (sha256 `6a300118d5e2a833…`).
문장 대장: `docs/inh60/ledger/2022두67357.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2022Du67357

namespace I1

/-!
## 쟁점 2022두67357-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s41] 원문: "상속개시일 현재 이 사건 각 부동산의 시가를 객관적이고 합리적인 방법으로 평가한 것으로 볼 수 없으므로, 원심이 이 사건 규정이 적용되지 아니한다고 본 것은 결론에 있어 정당하다"

이 판결이 스스로 세운 법리로 증명함: determined_value_open
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2020. 12. 22. 법률 제17654호로 개정되기 전의 것) 제60조" -/
  f1 : w.act = some .ietga
  /-- [s10] 원문: "사망하여 상속이 개시됨에 따라" -/
  f2 : w.cause = .inheritance
  /-- [s10] 원문: "2019. 1. 3. 사망하여 상속이 개시됨에 따라" -/
  f3 : w.baseDate = 20190103
  /-- [s12] 원문: "부산진세무서장은 2019. 10. 14. 보충적 평가방법에 따라 이 사건 각 부동산의 가액을 216,048,000원으로 평가하고" -/
  f4 : w.method = .supplementary
  /-- [s18] 원문: "제1심 감정인은 2021. 10. 28. 평가기준일을 상속개시일(2019. 1. 3.)로 하여 이 사건 각 부동산의 상속개시 당시의 시가를 729,709,000원으로 평가하였다" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .appraisal ∧ e.own = true ∧ e.asOf = some 20190103 ∧ e.amount = 729709000
  /-- [s10] 원문: "대 139㎡ 및 그 지상 주택(이하 ‘이 사건 각 부동산’이라 한다)" -/
  f6 : w.asset = .land ∨ w.asset = .building
  /-- [s15] 원문: "이 사건 각 부동산의 취득가액으로 반영하여 달라는 취지로 경정청구를 하였으나, 피고는 2020. 12. 18." -/
  f7 : w.determinedCost = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "제1심 감정인의 감정평가액이 상속개시일 현재 이 사건 각 부동산의 시가를 객관적이고 합리적인 방법으로 평가한 가액에 해당하고" -/
  a1 : ∀ e, e ∈ w.evidence → e.amount = 729709000 → w.sound e

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DeterminedValueContestable w ∧ ¬ Lawful w := by
  refine ⟨⟨by simp [NewLaw, hf.f1], hf.f2, hf.f7, hf.f4⟩, ?_⟩
  obtain ⟨e, he, hk, ho, hd, hamt⟩ := hf.f5
  refine not_lawful_supp_of_market hf.f4 (not_hard_of_market he (.general e ho (ha.a1 e he hamt) (Or.inl ⟨hk, by rw [hd, hf.f3]⟩))) ?_
  intro ⟨_, h⟩
  cases hf.f6 with
  | inl h1 => rw [h1] at h; cases h
  | inr h1 => rw [h1] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20190103
    method := .supplementary
    asset := .land
    evidence := [{ kind := .appraisal, amount := 729709000, date := none, own := true, asOf := some 20190103 }]
    sound := fun _ => True
    determinedCost := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨_, List.mem_singleton.mpr rfl, rfl, rfl, rfl, rfl⟩, Or.inl rfl, rfl⟩, ⟨?_⟩⟩
  intro e _ _
  trivial

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2022Du67357
