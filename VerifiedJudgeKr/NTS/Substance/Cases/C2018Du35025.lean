import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 2018-06-28 선고 2018두35025 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-06-28_2018두35025.md` (sha256 `4ec3f227065e322b…`).
문장 대장: `docs/nts14/ledger/2018두35025.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C2018Du35025

namespace I1

/-!
## 쟁점 2018두35025-1 — 검증용(사후 검증)

법원의 결론: 과세처분이 위법하다
[s11] 원문: "과세요건 사실이 증명되지 않아 위법"

**미증명** (rule_gap): 원고가 실질 주주라는 과세요건 사실이 증명되지 않았다는 것이 결론 이유다. 증명책임(불증명이면 위법)을 담는 규칙이 없고, "증명 부족"을 반대 사실로 바꾸지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "경영 등에 일부 관여하였다" -/
  f1 : .behind ∈ w.operated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    operated := [.behind] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C2018Du35025
