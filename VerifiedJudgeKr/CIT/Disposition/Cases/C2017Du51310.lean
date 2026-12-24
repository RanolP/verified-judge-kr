import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2017-10-26 선고 2017두51310 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-10-26_2017두51310.md` (sha256 `ba38435ce0abded2…`).
문장 대장: `docs/cit67/ledger/2017두51310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2017Du51310

namespace I2

/-!
## 쟁점 2017두51310-2 — 검증용(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s22] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 차액’이라고 한다)을 법인장부에 기재하지 아니한 사실" -/
  f1 : w.booking = some .omittedSales

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "담합사례금 명목으로만 이용하였다는 점을 입증할 객관적 자료가 없는 점" -/
  a1 : ¬ w.retained

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Outflowed w ∧ ¬ w.retained := by
  refine ⟨?_, ha.a1⟩
  simp [Outflowed, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .omittedSales }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2017Du51310
