import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2010-03-11 선고 2009다86147 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2010-03-11_2009다86147.md` (sha256 `bdaf9bb28f544c12…`).
문장 대장: `docs/tort766/ledger/2009다86147.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2009Da86147

namespace I1

/-!
## 쟁점 2009다86147-1 — 보정용

법원의 결론: 시효가 완성되어 청구권이 소멸했다
[s35] 원문: "원고들의 권리행사를 불가능 또는 현저히 곤란하게 하였거나 원고들로 하여금 그러한 조치가 불필요하다고 믿게 하는 행동을 한 것으로 보기는 어렵다고 할 것이다"

**미증명** (no_facts): 대법원은 피고의 시효 주장을 권리남용으로 본 원심 판단만 배척하고 파기환송했다. 판결문에 기산일(안 날, 불법행위를 한 날)의 판단과 소 제기일을 말하는 구절이 없어 Lapsed를 증명할 수 없다(자살일 1988. 1. 10.은 s25에 있으나 법원이 그날을 기산일로 판단한 구절은 없다). 권리남용의 한 유형(권리행사 방해)이 없다는 판단만 옮겼고, 허용 목표 가운데 '권리남용이 아니다'만을 말하는 것은 LateAfterRelief뿐인데 이 사안과 맞지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s35] 원문: "원고들의 권리행사를 불가능 또는 현저히 곤란하게 하였거나 원고들로 하여금 그러한 조치가 불필요하다고 믿게 하는 행동을 한 것으로 보기는 어렵다고 할 것이다" -/
  a1 : ¬ w.obstructed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  exact ⟨fun h => h⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.TortLimitation.Cases.C2009Da86147
