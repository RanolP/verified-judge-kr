import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2004-07-22 선고 2003도7572 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2004-07-22_2003도7572.md` (sha256 `c9fb5ae89d3d557a…`).
문장 대장: `docs/copyright/ledger/2003도7572.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2003Do7572

namespace I1

/-!
## 쟁점 2003도7572-1 — 보정용

법원의 결론: 결론 없음
[s12] 원문: "필요한 심리를 다하지 아니하여 판결에 영향을 미친 위법"

**미증명** (court_undetermined): 응용미술저작물의 독자성(물품과 구분되어 인정되는지)을 심리하라고 파기환송하였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "복제한 넥타이를 제작하여 판매" -/
  f1 : w.copiedAndDistributed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    copiedAndDistributed := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2003Do7572
