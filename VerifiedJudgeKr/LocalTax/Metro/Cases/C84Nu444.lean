import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1985-10-22 선고 84누444 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-22_84누444.md` (sha256 `95f08aacf65322e0…`).
문장 대장: `docs/metro13/ledger/84누444.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C84Nu444

namespace I1

/-!
## 쟁점 84누444-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s10] 원문: "지방세법 제138조가 정하는 중과세대상이 아니라고 할 것"

**미증명** (rule_gap): 법원은 기존 공장을 포괄적으로 양수하고(승계취득) 업종을 변경한 경우는 시행령 제84조의2 제2항·시행규칙 제47조 제7호·제8호·제55조에 따라 공장의 신설·증설에서 제외된다는 이유로 중과하지 않았다(s12-s22). Rules.lean의 FactoryHeavy는 소재지와 평가 술어 factoryNew뿐이고 승계취득·업종변경 제외를 옮기지 않았다(rules_notes §4). 법원이 '신설·증설이 아니다'라고 따로 판단한 구절은 없고 결론 문장(중과대상이 아니다)뿐이어서 ¬ w.factoryNew를 판단 전제로 받지 않았다. 처분이 제3호와 제4호 가운데 어느 것을 근거로 했는지도 본문에 없어 basis를 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s9] 원문: "원고법인의 이 사건 부동산의 취득등기는" -/
  f4 : w.tax = .registration
  /-- [s9] 원문: "부산시 북구 모라동 711의 14 공장용지 1652.8평방미터" -/
  f5 : w.propPlace = some .busan
  /-- [s8] 원문: "원고법인은 1982.4.27 소외 권강희로부터" -/
  f6 : w.acqDate = some 19820427

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    propPlace := some .busan
    acqDate := some 19820427 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu444
