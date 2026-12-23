import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1989-02-14 선고 88누1653 (납세의무자지정처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-02-14_88누1653.md` (sha256 `5d8ebfa90e64c7f2…`).
문장 대장: `docs/nts39/ledger/88누1653.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C88Nu1653

namespace I1

/-!
## 쟁점 88누1653-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s15] 원문: "국세기본법 제41조 소정의 사업양수인으로 볼 수 없다고 판단한 것도 옳고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "면허권과 노후차 8대 그리고 여섯명의 인원만으로는 위에서 본 경제적 목적을 달성할 수 있는 인적, 물적 수단의 조직적 경영단위로서 담세력이 있다고 인정되는 정도의 기업체라고 볼 수는 없으니" -/
  a1 : ¬ w.comprehensive

theorem holding (w : World) (ha : Assessments w) : ¬ Liable41 w := by
  exact not_liable41_of_not_comprehensive w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    comprehensive := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C88Nu1653
