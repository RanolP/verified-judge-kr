import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 1997-06-13 선고 96누8543 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-13_96누8543.md` (sha256 `7633968cda678355…`).
문장 대장: `docs/nts47/ledger/96누8543.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C96Nu8543

namespace I1

/-!
## 쟁점 96누8543-1 — hold-out(사후 검증)

법원의 결론: 적법
[s8] 원문: "산출에 관한 법리를 오해한 위법이 있고"

**미증명** (no_facts): 산출세액 금액이 판결문에 없다(감면세액 300,000,000원만 있다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 납부하여야 할 신고불성실가산세" -/
  f1 : w.kind = some .noReturn

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .noReturn }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.PenaltyKind.Cases.C96Nu8543
