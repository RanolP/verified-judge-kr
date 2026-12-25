import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2007-11-15 선고 2005두4755 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-15_2005두4755.md` (sha256 `9469e9285000dff2…`).
문장 대장: `docs/cit40/ledger/2005두4755.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2005Du4755

namespace I3

/-!
## 쟁점 2005두4755-3 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s14] 원문: "당해 사업연도의 익금에 산입되어야 한다고 판단한 것은 옳고"

**미증명** (no_facts): 각 렌탈계약의 해지일(채권 발생일)과 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1995 내지 1997 사업연도에" -/
  f1 : w.item = .claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .claim }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Timing.Cases.C2005Du4755
