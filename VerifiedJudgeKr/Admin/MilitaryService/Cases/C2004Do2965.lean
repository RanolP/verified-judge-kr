import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2004-07-15 선고 2004도2965 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2004-07-15_2004도2965.md` (sha256 `217dc498cc9f2755…`).
문장 대장: `docs/mil88/ledger/2004도2965.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2004Do2965

namespace I1

/-!
## 쟁점 2004도2965-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s26] 원문: "현역입영을 거부하는 것은 정당한 사유가 있는 것으로 보아야 한다는 취지의 상고이유는 이를 받아들이지 아니한다"

**미증명** (rule_gap): 판결 스스로 세운 법적 평가(양심상의 결정은 정당한 사유가 아니다)가 결론 그 자체다. 이를 전제로 받으면 순환이다. 이 견해는 2016도10912(2018. 11. 1.)로 변경되었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "자신이 믿는 종교적 교리에 좇아 형성된 인격적 정체성을 지키기 위한 양심의 명령에 따라 현역병 입영을 거부한 것으로 보이므로" -/
  f1 : w.reason = some .conscience

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .conscience }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2004Do2965
