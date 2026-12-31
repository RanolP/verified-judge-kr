import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2011-11-10 선고 2011도10539 (근로기준법 위반·사기·사기미수·사문서위조·위조사문서행사)

원문: precedent-kr `형사/대법원/대법원_2011-11-10_2011도10539.md` (sha256 `446a718b9509d9b6…`).
문장 대장: `docs/wage36/ledger/2011도10539.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2011Do10539

namespace I1

/-!
## 쟁점 2011도10539-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s25] 원문: "원심의 이러한 사실인정과 판단은 정당한 것으로 수긍할 수 있다"

**미증명** (no_facts): 본문 요건(Offense) 가운데 상대방이 근로자라는 판단, 공소가 제기된 근로자들의 퇴직, 지급하여야 할 금품의 존재, 14일 이내 미지급을 말하는 인정사실·판단 구절이 판결문에 없다. 판결문은 '급여체불로 대다수의 직원들이 퇴사하는 상황'이라고만 적었고 책임조각 주장의 배척만 판단했다. 피고인이 사용자라는 것(대표이사)과 책임이 조각되지 않는다는 것(노력을 다하지 않음)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "의 대표이사로서" -/
  f1 : w.role = some .corpRep
  /-- [m2] 원문: "근로기준법 제36조" -/
  f2 : w.charge = .lsa
  /-- [s23] 원문: "급여체불로 대다수의 직원들이 퇴사하는 상황에서" -/
  f3 : w.ownStaff = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.repExcluded = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "피고인이 근로자들에 대한 임금체불을 사전에 방지하기 위한 노력을 다했다고 볼 수 없다" -/
  a1 : ¬ w.bestEfforts

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Employer w ∧ ¬ Excused w := by
  have _ := hf.f2
  exact ⟨Or.inr (Or.inl (Or.inl ⟨hf.f1, by simp [hf.f4], Or.inl hf.f3⟩)), not_excused_of_no_efforts w ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    ownStaff := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2011Do10539
