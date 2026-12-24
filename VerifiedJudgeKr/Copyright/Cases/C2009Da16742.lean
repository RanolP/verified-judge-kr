import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2010-11-11 선고 2009다16742 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-11-11_2009다16742.md` (sha256 `894fa808458baf07…`).
문장 대장: `docs/copyright/ledger/2009다16742.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2009Da16742

namespace I1

/-!
## 쟁점 2009다16742-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s22] 원문: "저작권을 침해하였다고 할 수 없다"

**미증명** (no_facts): 다툼은 실질적 유사성이다. 4괘 형상이 전래의 것이고 차이 ①~④가 있다는 것은 적혀 있으나, 남은 공통점(4괘의 배치 순서·엇갈린 배치)이 흔하거나 불가피한 것이라는 말이 없어 NotSimilar의 요건이 차지 않는다. 빠진 사실: 4괘의 배치 순서·엇갈린 배치가 선행 문양에 있거나 달리 표현하기 어려운 것인지.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s21] 원문: "원고 도안은 ‘건, 감’ 괘는 빨간색으로, ‘곤, 리’ 괘는 파란색으로 채색되어 있는 반면, 피고 도안은 채색이 되어 있지 않은 점" -/
  a1 : w.distinctivePartsDiffer

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    distinctivePartsDiffer := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2009Da16742
