import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2004-02-13 선고 2002두11479 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-02-13_2002두11479.md` (sha256 `33201ac052bb9dc5…`).
문장 대장: `docs/cit40/ledger/2002두11479.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2002Du11479

namespace I1

/-!
## 쟁점 2002두11479-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s9] 원문: "원심의 위와 같은 인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 약정 이자지급일과 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "그에 대한 이자를 매 사업연도 결산시에 미수이자(수입)로 계상하여 회계처리하였고" -/
  f1 : w.item = .interest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .interest }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2002Du11479
