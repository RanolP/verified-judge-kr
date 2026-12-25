import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 1995-04-11 선고 94누12692 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-04-11_94누12692.md` (sha256 `55edffb4cc2dd7b6…`).
문장 대장: `docs/nts47/ledger/94누12692.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C94Nu12692

namespace I1

/-!
## 쟁점 94누12692-1 — hold-out(사후 검증)

법원의 결론: 적법
[s12] 원문: "가산세부과처분의 대상이 됨을 면할 수 없다"

**미증명** (no_facts): 원고가 그 양도차익을 과세표준 신고에서 빼고 신고했다는 사실 문장이 없다. s12의 "미달하게 신고한 경우에 해당"은 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "감면대상이 될 뿐 비과세의 대상이라고 할 수는 없는 이 사건 양도차익" -/
  f1 : w.baseExempted = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    baseExempted := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C94Nu12692
