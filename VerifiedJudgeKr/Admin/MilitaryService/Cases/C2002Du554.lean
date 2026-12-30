import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2002-09-06 선고 2002두554 (산업기능요원편입취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2002-09-06_2002두554.md` (sha256 `7dcdd119c62e43e4…`).
문장 대장: `docs/mil88/ledger/2002두554.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2002Du554

namespace I1

/-!
## 쟁점 2002두554-1 — 보정용

법원의 결론: 처분이 위법하다
[s9] 원문: "위와 같은 원심의 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 편입취소에 사전통지·의견제출 절차가 필요하고 거쳤다는 증거가 없다는 것까지는 옮겼다. 처분한 날과 절차를 생략할 예외 사유가 없었다는 것이 판결문에 없어 위법까지는 증명하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고들에 대하여 한 산업기능요원 편입취소처분" -/
  f1 : w.isCancellation = some true
  /-- [s8] 원문: "그와 같은 절차를 거쳤음을 인정할 증거가 없다" -/
  f2 : w.priorHearing = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    isCancellation := some true
    priorHearing := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2002Du554
