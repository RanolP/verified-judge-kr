import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2017-08-18 선고 2015도1877 (업무상배임·컴퓨터프로그램보호법위반)

원문: precedent-kr `형사/대법원/대법원_2017-08-18_2015도1877.md` (sha256 `f7df888e4c921cd7…`).
문장 대장: `docs/copyright/ledger/2015도1877.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2015Do1877

namespace I1

/-!
## 쟁점 2015도1877-1 — 검증용(사후 검증)

법원의 결론: 취득 복제물 업무상 사용 간주침해 불성립
[s14] 원문: "법리를 오해하는 등의 사유로 판결에 영향을 미친 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: maker_not_acquirer
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고인들이 원심 판시 이 사건 프로그램을 개작한 사람들로서" -/
  a1 : w.madeInfringingCopyHimself

theorem holding (w : World) (ha : Assessments w) : NotAcquiredCopyUse w := by
  exact .maker ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    madeInfringingCopyHimself := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2015도1877-2 — 검증용(사후 검증)

법원의 결론: 침해(유죄·책임 인정 방향)
[s21] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 프로그램 개작에 관한 법리를 오해"

**미증명** (no_facts): 개작인지가 다툼이다. "상당부분을 이용하여 … 개발함으로써 개작하였다"는 것이 개작의 정의를 그대로 적은 결론이고 두 프로그램의 관계에 관한 사실이 없다. 빠진 사실: 두 프로그램의 일치·변경 부분.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2015Do1877
