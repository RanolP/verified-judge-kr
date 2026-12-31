import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1996-12-06 선고 95누14770 (제2차납세의무자지정처분등취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-06_95누14770.md` (sha256 `1a1d159ba3f1f056…`).
문장 대장: `docs/nts39/ledger/95누14770.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C95Nu14770

namespace I1

/-!
## 쟁점 95누14770-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s10] 원문: "원고들에게 제2차 납세의무가 있다고 본 조치는 정당하고"

**미증명** (no_facts): 1993년 전 제2호에서 Majority w(과점주주 집단의 일원)는 조문 버전과 주주 지위를 빼면 결론 그 자체다. 판결문에 지분율과 특수관계가 없어 사실에서 끌어낼 수 없다. 버전, 주주 지위, 51% 기준만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1993. 12. 31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [m1] 원문: "구 국세기본법시행령(1994. 12. 31. 대통령령 제14473호로 개정되기 전의 것) 제20조" -/
  f2 : w.decreeBefore = some 14473
  /-- [s10] 원문: "주주로 등재된 것" -/
  f3 : w.role = .shareholder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위 원고들이 실질주주가 아니고 차명에 의하여 주주로 등재된 것이라 할 수 없으며" -/
  a2 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Pre1993 w ∧ EligibleRole w ∧ Thr51 w := by
  exact ⟨by simp [Pre1993, hf.f1], Or.inl hf.f3, by simp [Thr51, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    decreeBefore := some 14473
    role := .shareholder }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I4

/-!
## 쟁점 95누14770-4 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s20] 원문: "같은 취지의 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: full_amount
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1993. 12. 31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [m1] 원문: "구 국세기본법시행령(1994. 12. 31. 대통령령 제14473호로 개정되기 전의 것) 제20조" -/
  f2 : w.decreeBefore = some 14473
  /-- [s10] 원문: "주주로 등재된 것" -/
  f3 : w.role = .shareholder

theorem holding (w : World) (hf : Findings w) : NoShareLimit w := by
  exact ⟨⟨4672, hf.f1, by decide⟩, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    decreeBefore := some 14473
    role := .shareholder }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.SecondaryLiability.Cases.C95Nu14770
