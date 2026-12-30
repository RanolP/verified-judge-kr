import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1961-09-28 선고 4294형상406 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1961-09-28_4294형상406.md` (sha256 `277617f216842ed3…`).
문장 대장: `docs/mil88/ledger/4294형상406.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C4294HyeongSang406

namespace I1

/-!
## 쟁점 4294형상406-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s5] 원문: "정당한 사유없이 입영기일로 부터 20일을 경과하여도 입영하지 아니하는 경우에 해당한다"

**미증명** (rule_gap): 판결 스스로 세운 법적 평가(양심상의 결정은 정당한 사유가 아니다)가 결론 그 자체다. 이를 전제로 받으면 순환이다. 2018. 11. 1. 전의 견해이고, 당시 법의 20일 기간도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s5] 원문: "피고인은 종교상의 이유로써 군에 입대할 수 없다는 신념으로" -/
  f1 : w.reason = some .conscience

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .conscience }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C4294HyeongSang406
