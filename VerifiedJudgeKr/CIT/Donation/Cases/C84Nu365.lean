import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1984-12-11 선고 84누365 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-11_84누365.md` (sha256 `2979dac1eccb512f…`).
문장 대장: `docs/cit25/ledger/84누365.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C84Nu365

namespace I1

/-!
## 쟁점 84누365-1 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s24] 원문: "원심판결중 원고 패소부분을 파기하고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "법인세법시행령 제40조 제1항 제2호 소정의 정당한 사유가 있다" -/
  a1 : w.justified

theorem holding (w : World) (ha : Assessments w) : NotDonation w := by
  exact .justified ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    justified := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C84Nu365
