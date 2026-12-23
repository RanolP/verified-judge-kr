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

이 판결이 스스로 세운 법리로 증명함: group_member, register_proof
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1993. 12. 31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [m1] 원문: "구 국세기본법시행령(1994. 12. 31. 대통령령 제14473호로 개정되기 전의 것) 제20조" -/
  f2 : w.decreeBefore = some 14473
  /-- [s10] 원문: "주주로 등재된 것" -/
  f3 : w.role = .shareholder

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "주식이동상황명세표 등의 기재에 의하여 원고 2와 원고 3이 과점주주에 해당하고" -/
  a1 : Majority w
  /-- [s10] 원문: "위 원고들이 실질주주가 아니고 차명에 의하여 주주로 등재된 것이라 할 수 없으며" -/
  a2 : ∀ h, h ∈ w.holders → h.rel = .self → ¬ w.nominal h

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w := by
  exact .pre1993 (by simp [Pre1993, hf.f1]) ⟨Or.inl hf.f3, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    decreeBefore := some 14473
    role := .shareholder
    holders := [{ rel := .self, bp := 5100 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · simp [model, World.base]
  · simp [model, World.base]
  · simp [model, World.base]
  · exact majority_of_self model { rel := .self, bp := 5100 } (by simp [model, World.base]) rfl rfl (Or.inl ⟨by simp [Thr51, model, World.base], by decide⟩)
  · simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I4

/-!
## 쟁점 95누14770-4 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 진다
[s20] 원문: "같은 취지의 원심의 판단은 정당하고"

**미증명** (rule_gap): 이 쟁점은 과점주주가 여럿일 때 각자가 법인의 체납세액 전액에 대하여 책임을 지는지(민법 제408조의 분별의 이익이 있는지)라는 책임의 범위·액수 문제다. 규칙은 제2차 납세의무의 성립 요건만 옮겼고 책임의 범위는 담고 있지 않다(Rules.lean 머리말: 한도는 액수 문제라 없다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국세기본법(1993. 12. 31. 법률 제4672호로 개정되기 전의 것) 제39조 제2호" -/
  f1 : w.lawBefore = some 4672
  /-- [m1] 원문: "구 국세기본법시행령(1994. 12. 31. 대통령령 제14473호로 개정되기 전의 것) 제20조" -/
  f2 : w.decreeBefore = some 14473

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4672
    decreeBefore := some 14473 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.NTS.SecondaryLiability.Cases.C95Nu14770
