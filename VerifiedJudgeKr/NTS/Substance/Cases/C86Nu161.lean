import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1986-06-24 선고 86누161 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-06-24_86누161.md` (sha256 `3165ed899d519266…`).
문장 대장: `docs/nts14/ledger/86누161.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C86Nu161

namespace I1

/-!
## 쟁점 86누161-1 — hold-out(사후 검증)

법원의 결론: 과세처분이 위법하다
[s9] 원문: "당시의 위 토지의 기준시가에 의하여 양도가액을 산정하였음은 정당"

**미증명** (no_facts): 과세관청이 어느 날을 양도시기로 보았고 그 기준시가가 얼마나 다른지가 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1983.1.30이라고 판시" -/
  f1 : w.date = some 19830130

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    date := some 19830130 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C86Nu161
