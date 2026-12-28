import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2018-11-29 선고 2014도9867 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2018-11-29_2014도9867.md` (sha256 `974e8ac6ee56682e…`).
문장 대장: `docs/mil88/ledger/2014도9867.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2014Do9867

namespace I1

/-!
## 쟁점 2014도9867-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s26] 원문: "법리를 오해하여 필요한 심리를 다하지 않음으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 2018. 11. 1. 전원합의체 판결 뒤의 법리로, 진정한 양심인지를 심리하라며 파기환송했다. 진정한 양심인지는 규칙이 정하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "피고인이 여호와의 증인 신도로서 그 종교의 교리를 이유로 현역입영을 거부하는 것" -/
  f1 : w.reason = some .conscience
  /-- [s26] 원문: "위 전원합의체 판결로 진정한 양심에 따른 병역거부가 구 병역법 제88조 제1항의 ‘정당한 사유’라는 구성요건해당성 조각사유에 해당한다고 견해를 변경한" -/
  f2 : w.enBanc = some .y2018

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .conscience
    enBanc := some .y2018 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2014Do9867
