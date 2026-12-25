import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2012-08-30 선고 2010다70520 (손해배상(지)·손해배상(지))

원문: precedent-kr `민사/대법원/대법원_2012-08-30_2010다70520_70537.md` (sha256 `de48d72ff8c4f947…`).
문장 대장: `docs/copyright/ledger/2010다70520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Da70520

namespace I1

/-!
## 쟁점 2010다70520-1 — 보정용

법원의 결론: 결론 없음
[s24] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 다투어진 부분별로 창작성·의거·유사성·비중을 심리하라고 파기환송하였다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "원고의 위 각 서적 이전에 저술된 기존 다른 저작물들의 해당 부분과 표현이 동일 또는 유사" -/
  a1 : w.partsInEarlierWorks

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    partsInEarlierWorks := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다70520-2 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s29] 원문: "구체적 표현을 베낀 것이라고 보기는 어렵다"

**미증명** (no_facts): 창작적 표현을 베꼈는지가 다툼이다. "베낀 것이라고 보기는 어렵다"는 결론 판단뿐이고 두 서적의 표현이 어떻게 다른지의 사실이 없다. 빠진 사실: 두 서적의 어느 표현이 같고 다른지.
-/

end I2

end VJK.Copyright.Ledger.Cases.C2010Da70520
