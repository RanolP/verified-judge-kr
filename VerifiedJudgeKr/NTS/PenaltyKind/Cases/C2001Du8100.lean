import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2003-02-14 선고 2001두8100 (가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-02-14_2001두8100.md` (sha256 `d5b4a168a5641ab3…`).
문장 대장: `docs/nts47/ledger/2001두8100.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2001Du8100

namespace I1

/-!
## 쟁점 2001두8100-1 — 보정용

법원의 결론: 적법
[s10] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 원고가 수익사업을 영위했고 매입처별계산서합계표를 기한 안에 내지 않았다는 사실 문장이 대법원 판결문에 없다(s9는 일반 법리). 협력의무(계산서합계표 제출) 위반 가산세의 종류도 규칙에 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "변경된 세법을 숙지하지 못하였다는 등의 사유만으로는 가산세를 부과하지 못할 정당한 사유가 있는 때에 해당한다고 할 수 없다" -/
  a1 : ¬ w.justified

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C2001Du8100
