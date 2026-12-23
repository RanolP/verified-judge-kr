import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1985-05-14 선고 85누1 (수시분등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-05-14_85누1.md` (sha256 `5f66aad83c1baa41…`).
문장 대장: `docs/metro13/ledger/85누1.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C85Nu1

namespace I1

/-!
## 쟁점 85누1-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s8] 원문: "같은 취지로 판단한 원심판결은 정당하고 논지는 이유없다."

**미증명** (rule_gap): 이 사건은 제138조 제1항 제2호(대도시 밖 법인의 본점 전입과 전입 후 5년 이내 증자에 따른 법인등기)의 중과다(s10: '같은법 제1항 제2호의 증자등기에 관한 이 사건'). Rules.lean은 제3호·제4호의 부동산등기와 제112조 제3항·제13조만 옮겼고 제2호 법인등기 중과는 옮기지 않았다(rules_notes §4). 판결문에는 원고의 전입 경로·전입일·증자등기일 같은 사실도 없다(법령의 효력과 해석만 판단했다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeAsOf = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "주택건설사업은 중과세적용제외 업종으로 열거되어 있지 않을 뿐 아니라" -/
  a1 : ¬ w.exemptIndustry

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C85Nu1
