import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 의정부지방법원 2016-07-08 선고 2016노764 (병역법위반)

원문: precedent-kr `형사/하급심/의정부지방법원_2016-07-08_2016노764.md` (sha256 `945ee14de769bdd1…`).
문장 대장: `docs/mil88/ledger/2016노764.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2016No764

namespace I1

/-!
## 쟁점 2016노764-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s10] 원문: "병역법 제88조 제1항 소정의 ‘정당한 사유’에 해당한다고 볼 수 없다"

**미증명** (rule_gap): 법원이 기댄 견해(양심에 따른 현역입영 거부는 정당한 사유가 아니다, 2004도2965)를 2016도10912 전원합의체가 2018. 11. 1. 변경했다. 바뀐 법리에서는 진정한 양심인지를 가려야 하는데 그 인정이 판결문에 없다. "판결이 2004도2965를 따랐다"(f2)는 사실이 아니라 법리의 선택이므로 그것으로 결론을 내던 옛 규칙을 지웠다. 이 유죄판결은 바로 그 이유로 2016도11841 판결에서 파기환송되었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고인이 종교적 양심에 따라 입영을 거부하는 것" -/
  f1 : w.reason = some .conscience
  /-- [s15] 원문: "헌법재판소 결정 및 대법원 판결의 취지에 따라" -/
  f2 : w.enBanc = some .y2004

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .conscience
    enBanc := some .y2004 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2016No764
