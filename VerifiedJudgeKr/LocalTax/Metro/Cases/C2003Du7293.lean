import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 2004-09-24 선고 2003두7293 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-24_2003두7293.md` (sha256 `b7317b7b747c8860…`).
문장 대장: `docs/metro13/ledger/2003두7293.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C2003Du7293

namespace I1

/-!
## 쟁점 2003두7293-1 — 보정용

법원의 결론: 중과하지 않는다
[s9] 원문: "이미 서울에서 설립된 후 5년이 훨씬 경과한 소외 회사의 자산비율에 해당하는 부분에 대해서는 등록세를 중과할 수 없다고 보는 것이 타당하고"

**미증명** (rule_gap): 법원은 2001. 12. 31. 개정(대통령령 제17447호) 전 규정의 해석으로, 전입 후 5년 이내 취득등기라도 서울에서 설립된 지 5년이 훨씬 지난 피합병법인의 자산비율에 해당하는 부분은 중과할 수 없다고 했다. 규칙의 합병 제외(`MergerExcluded`)는 대통령령 제17447호(2002. 1. 1.) 이후의 기존법인끼리의 합병만 담고 있고, 이 사건은 그 개정 전 시행령이 적용되며(decreeBefore = 17447, 등기일 2001. 2. 20.) 5년 미경과 전입 법인과 기존법인의 합병이다. 개정 전 규정에 대한 이 해석과 자산비율 안분은 규칙에 없다(rules_notes §2, §4). 인정사실에 규칙을 적용하면 전입 요건(`TriggerMet w`)은 충족된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (12개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구 지방세법(2001. 12. 29. 법률 제6549호로 개정되기 전의 것) 제138조 제1항 제3호" -/
  f1 : w.lawBefore = some 6549
  /-- [m1] 원문: "구 지방세법시행령(2001. 12. 31. 대통령령 제17447호로 개정되기 전의 것) 제102조 제2항" -/
  f2 : w.decreeBefore = some 17447
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s9] 원문: "제138조 제1항 제3호의 규정 취지나 등록세를 중과하는 입법 취지" -/
  f4 : w.basis = .metroCorp
  /-- [s9] 원문: "등록세를 중과할 수 없다고 보는 것이 타당하고" -/
  f5 : w.tax = .registration
  /-- [s9] 원문: "합병 전의 원고 회사는 2000. 3. 25. 그 본점을 광주에서 대도시인 서울로 이전한 후" -/
  f6 : w.eventKind = .relocation
  /-- [s9] 원문: "합병 전의 원고 회사는 2000. 3. 25. 그 본점을 광주에서 대도시인 서울로 이전한 후" -/
  f7 : w.eventDate = some 20000325
  /-- [s9] 원문: "합병 전의 원고 회사는 2000. 3. 25. 그 본점을 광주에서 대도시인 서울로 이전한 후" -/
  f8 : w.fromPlace = some .outside
  /-- [s9] 원문: "합병 전의 원고 회사는 2000. 3. 25. 그 본점을 광주에서 대도시인 서울로 이전한 후" -/
  f9 : w.eventPlace = some .seoul
  /-- [s9] 원문: "합병 전의 원고 회사는 2000. 3. 25. 그 본점을 광주에서 대도시인 서울로 이전한 후" -/
  f10 : w.moved = some true
  /-- [s9] 원문: "이 사건 부동산을 취득하여 2001. 2. 20. 그 소유권이전등기를 경료한 사실" -/
  f11 : w.regDate = some 20010220
  /-- [s9] 원문: "2000. 3. 25. 그 본점을 광주에서 대도시인 서울로 이전한 후 같은 해 5. 1. 소외 회사를 흡수합병한 다음" -/
  f12 : w.mergerDate = some 20000501

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "합병 후 존속법인인 원고가 서울로 본점을 전입한 후 5년 이내에 이 사건 부동산의 취득등기를 하게 되었다고 하더라도" -/
  a1 : Within5y w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6549
    decreeBefore := some 17447
    eventKind := .relocation
    eventDate := some 20000325
    fromPlace := some .outside
    eventPlace := some .seoul
    moved := some true
    regDate := some 20010220
    acqDate := some 20010220
    mergerDate := some 20000501 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨by constructor <;> simp [model, World.base], ⟨⟨20000325, 20010220, rfl, rfl, by decide, by decide⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C2003Du7293
