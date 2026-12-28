import VerifiedJudgeKr.Admin.MilitaryService.Rules

/-!
# 대법원 2020-09-03 선고 2020도8055 (병역법위반[피고인이 병역거부에 이르게 된 원인으로 주장하는 ‘양심’이 ‘진정한 양심’으로서 병역법 제88조 제1항의 정당한 사유에 해당하는지 여부가 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2020-09-03_2020도8055.md` (sha256 `b61337667c5050d2…`).
문장 대장: `docs/mil88/ledger/2020도8055.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MilitaryService.Cases.C2020Do8055

namespace I1

/-!
## 쟁점 2020도8055-1 — 보정용

법원의 결론: 죄가 성립한다고 보았거나 내세운 사정을 정당한 사유로 받아들이지 않았다
[s29] 원문: "자유심증주의의 한계를 벗어나거나 병역법 제88조 제1항에서 정한 ‘정당한 사유’에 관한 법리를 오해한 잘못이 없다"

**미증명** (rule_gap): 이 쟁점에서 다툰 것이 바로 정당한 사유의 유무다. 그에 대한 법원의 평가를 전제로 받으면 순환이므로 받지 않았다. 진정한 양심이 아니라는 결론은 여러 간접사실을 종합한 평가이고, 간접사실에서 이를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "종교적 신념에 따라 입영을 거부하기로 마음을 먹고 입영을 거부한" -/
  f1 : w.reason = some .conscience

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .conscience }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base]⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MilitaryService.Cases.C2020Do8055
