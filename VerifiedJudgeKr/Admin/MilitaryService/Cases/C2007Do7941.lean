import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2007-12-27 선고 2007도7941 (병역법위반)

원문: precedent-kr `형사/대법원/대법원_2007-12-27_2007도7941.md` (sha256 `796f57aba2815d90…`).
원심: 서울중앙지방법원 2007-09-05 선고 2007노2254, precedent-kr `형사/하급심/서울중앙지방법원_2007-09-05_2007노2254.md` (sha256 `c24bc85bb5048d69…`).
문장 대장: `docs/mil88/ledger/2007도7941.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2007Do7941

namespace I1

/-!
## 쟁점 2007도7941-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s26] 원문: "규약 제18조에 의하여 양심적 병역거부권이 보장되어야 한다는 점을 전제로 한 상고이유의 주장은 받아들이기 어렵다"

**미증명** (rule_gap): 법원이 기댄 견해(양심에 따른 현역입영 거부는 정당한 사유가 아니다, 2004도2965)를 2016도10912 전원합의체가 2018. 11. 1. 변경했다. 바뀐 법리에서는 진정한 양심인지를 가려야 하는데 그 인정이 판결문에 없다. "판결이 2004도2965를 따랐다"(f2)는 사실이 아니라 법리의 선택이므로 그것으로 결론을 내던 옛 규칙을 지웠다. 상고심이 실제로 판단한 점(규약 제18조가 양심적 병역거부권을 보장하는지, s12~s26)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [원심 서울중앙지방법원 2007-09-05 선고 2007노2254 · a28] 원문: "자신이 믿는 종교적 교리에 좇아 형성된 인격적 정체성을 지키기 위한 양심의 명령에 따라 현역병 입영을 거부한 것으로 보이므로"
  상급심이 수긍함: [s26] "규약 제18조에 의하여 양심적 병역거부권이 보장되어야 한다는 점을 전제로 한 상고이유의 주장은 받아들이기 어렵다" -/
  f1 : w.reason = some .conscience
  /-- [원심 서울중앙지방법원 2007-09-05 선고 2007노2254 · a16] 원문: "대법원 2004. 7. 15. 선고 2004도2965 판결 참조"
  상급심이 수긍함: [s26] "규약 제18조에 의하여 양심적 병역거부권이 보장되어야 한다는 점을 전제로 한 상고이유의 주장은 받아들이기 어렵다" -/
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

end VJK.Admin.MilitaryService.Cases.C2007Do7941
