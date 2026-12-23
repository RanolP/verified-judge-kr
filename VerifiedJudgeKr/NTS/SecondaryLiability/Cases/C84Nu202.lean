import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1984-06-12 선고 84누202 (제2차납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-06-12_84누202.md` (sha256 `34b0016dbf6b938e…`).
문장 대장: `docs/nts39/ledger/84누202.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C84Nu202

namespace I1

/-!
## 쟁점 84누202-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s8] 원문: "원고가 위 회사의 제2차 납세의무자에 해당되지 아니 한다고 단정한 조치 또한 정당하며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 경원철강주식회사의 발행주식 10,000주중 원고는 1,500주 소외 김창갑은 4,500주의 주주임을 확정" -/
  f1 : w.role = .shareholder
  /-- [s8] 원문: "소외 경원철강주식회사의 발행주식 10,000주중 원고는 1,500주 소외 김창갑은 4,500주의 주주임을 확정한 다음 원고는 소외 원영해의 형부이며 위 김창갑은 원영해의 시숙이라는 신분관계에 있다" -/
  f2 : w.holders = [{ rel := .self, bp := 1500 }, { rel := .other, bp := 4500 }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고와 위 김창갑이 특수관계에 있다고 할 수 없으니" -/
  a1 : ¬ w.specialRel { rel := .other, bp := 4500 }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  refine not_obligor_of_not_majority w (by simp [hf.f1]) ?_
  intro ⟨hs, hsub, _, hall, ht⟩
  have hb : ({ rel := .other, bp := 4500 } : Holder) ∉ hs := by
    intro hm
    cases (hall _ hm).2 with
    | inl h => simp [RelOk] at h
    | inr h => exact ha.a1 h
  rw [hf.f2] at hsub
  cases hsub with
  | cons _ h1 =>
    cases h1 with
    | cons _ h2 =>
      cases h2
      simp [ThresholdMet, bpSum] at ht
    | cons₂ _ h2 => exact hb (by simp)
  | cons₂ _ h1 =>
    cases h1 with
    | cons _ h2 =>
      cases h2
      simp [ThresholdMet, bpSum] at ht
    | cons₂ _ h2 => exact hb (by simp)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    holders := [{ rel := .self, bp := 1500 }, { rel := .other, bp := 4500 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C84Nu202
