import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2023-10-18 선고 2023두42584 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2023-10-18_2023두42584.md` (sha256 `85213fdc94b24f82…`).
문장 대장: `docs/stateprop72/ledger/2023두42584.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2023Du42584

namespace I1

/-!
## 쟁점 2023두42584-1 — 검증용(사후 검증)

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s24] 원문: "이러한 법적 지위에 있는 원고에 대하여 변상금을 부과한 이 사건 각 처분은 당연무효라고 봄이 타당하다"

**미증명** (vocab_gap): 순환: 다툰 점이 바로 원고에게 점유나 사용·수익을 정당화할 법적 지위가 있는지이다. 이를 뜻하는 otherJustified를 법원 판단으로 받으면 결론을 전제로 받는 것이 된다. 바탕 사실(1468년부터 이어진 향교 부지 점유, 시·도지정문화재 지정, 향교재산법·문화재보호법에 따른 소유·현상 유지 강제, 약 100년 동안 사용료 등을 요구하지 않음)은 Ground의 생성자 어디에도 들지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "국유재산법 제72조에 근거하여" -/
  f1 : w.regime = .state
  /-- [s41] 원문: "국유재산인 이 사건 각 토지" -/
  f2 : w.property = some .stateOwned
  /-- [s38] 원문: "원고는 자신이 소유하는 이 사건 향교건물에 관하여" -/
  f3 : w.use = some .ownsStructure
  /-- [s9] 원문: "국유재산 중 일반재산의 관리·처분에 관한 사무를 위탁받아 수행하고 있다" -/
  f4 : w.levier = some .entrusted
  /-- [s18] 원문: "원고에게, 2020. 9. 3. ‘2015. 8. 3.부터 2020. 8. 2.까지’ 기간에 대하여 53,807,890원의 변상금을" -/
  f5 : w.act = some .levySurcharge

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    property := some .stateOwned
    use := some .ownsStructure
    levier := some .entrusted
    act := some .levySurcharge }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2023Du42584
