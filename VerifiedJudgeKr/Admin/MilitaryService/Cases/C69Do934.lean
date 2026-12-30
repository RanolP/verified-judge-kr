import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 1969-07-22 선고 69도934 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_1969-07-22_69도934.md` (sha256 `84b6cd35a7e24338…`).
문장 대장: `docs/mil88/ledger/69도934.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C69Do934

namespace I1

/-!
## 쟁점 69도934-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s9] 원문: "응당 병역법의 규정에 따른 처벌을 받아야 되며"

**미증명** (rule_gap): 판결 스스로 세운 법적 평가(양심상의 결정은 정당한 사유가 아니다)가 결론 그 자체다. 이를 전제로 받으면 순환이다. 2004도2965보다 앞선 판결이라 그 법리를 따른다고 적지도 않았다. 2018. 11. 1. 전의 견해다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 교리에 크리스토인의 "양심상의 결정"으로 군복무를 거부한 행위" -/
  f1 : w.reason = some .conscience

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .conscience }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C69Do934
