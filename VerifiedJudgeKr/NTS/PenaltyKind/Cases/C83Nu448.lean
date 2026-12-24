import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 1984-06-26 선고 83누448 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-06-26_83누448.md` (sha256 `3ed00156425f2950…`).
문장 대장: `docs/nts47/ledger/83누448.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C83Nu448

namespace I2

/-!
## 쟁점 83누448-2 — hold-out(사후 검증)

법원의 결론: 적법
[s28] 원문: "규정들이 헌법의 규정에 위반한다고는 할 수 없다"

**미증명** (rule_gap): 다툼은 가산세 근거규정의 위헌 여부이고 위헌심사 규칙이 없다. 무신고 사실만으로 부과요건을 보이는 것은 다툼을 가르지 않아 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "자산양도차익예정신고나 과세표준확정신고를 이행하지 아니한 사실" -/
  f1 : w.filing = .missed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    filing := .missed }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.PenaltyKind.Cases.C83Nu448
