import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2018-11-01 선고 2016도10912 (병역법위반[양심적 병역거부와 병역법 제88조 제1항의 정당한 사유])

원문: precedent-kr `형사/대법원/대법원_2018-11-01_2016도10912.md` (sha256 `c7d01a9744573032…`).
문장 대장: `docs/mil88/ledger/2016도10912.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2016Do10912

namespace I1

/-!
## 쟁점 2016도10912-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s128] 원문: "따라서 원심으로서는 위에서 본 판단방법에 따라 피고인이 주장하는 양심이 병역법 제88조 제1항의 정당한 사유에 해당하는지를 심리하여 판단했어야 한다"

**미증명** (court_undetermined): 종전 견해(2004도2965)를 변경하고, 2018. 11. 1. 전원합의체 판결 뒤의 법리로, 진정한 양심인지를 심리하라며 파기환송했다. 진정한 양심인지는 규칙이 정하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고인은 여호와의 증인 신도로서 종교적 양심을 이유로 입영하지 않았다" -/
  f1 : w.reason = some .conscience

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .conscience }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2016Do10912
