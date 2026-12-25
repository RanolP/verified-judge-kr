import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2017-12-22 선고 2014두44847 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-12-22_2014두44847.md` (sha256 `f2e08a7caf987dba…`).
문장 대장: `docs/cit40/ledger/2014두44847.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2014Du44847

namespace I3

/-!
## 쟁점 2014두44847-3 — 검증용(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다
[s46] 원문: "신계약비의 손금산입시기에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 신계약비를 납입기간에 안분해 손금산입하는 규칙이 없다(기업회계기준에 따른 계상일 하나로 표현할 수 없다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "2003 사업연도(2003. 4. 1.부터 2004. 3. 31.까지)" -/
  f1 : w.yStart = some 20030401
  /-- [s37] 원문: "2003 사업연도(2003. 4. 1.부터 2004. 3. 31.까지)" -/
  f2 : w.yEnd = some 20040331
  /-- [s33] 원문: "모집수당 등 경비" -/
  f3 : w.item = .cost

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    yStart := some 20030401
    yEnd := some 20040331
    item := .cost }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Timing.Cases.C2014Du44847
