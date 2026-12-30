import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1999-12-21 선고 97누8021 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-12-21_97누8021.md` (sha256 `928bbc33f6ba44ae…`).
문장 대장: `docs/stateprop72/ledger/97누8021.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C97Nu8021

namespace I1

/-!
## 쟁점 97누8021-1 — 검증용(사후 검증)

법원의 결론: 부과 대상이고, 다툰 제외 사유에 해당하지 않는다
[s8] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 양수한 사람에게는 단서 제2호가 미치지 않는다는 데까지는 양수 사실에서 증명했다(이 판결 자신의 법리). 관리청의 승인이나 허가·대부가 없었다는 인정 구절이 따로 없어 무단점유(Unpermitted)는 끌어내지 못했다. 국유 부분만 옮겼다. 공유 부분도 구 지방재정법 제87조 제1항으로 같은 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국유재산법(1994. 1. 5. 법률 제4698호로 개정되기 전의 것) 제51조 제1항 제2호" -/
  f1 : w.regime = .state
  /-- [s7] 원문: "(주소 4 생략) 임야에서 분할된 토지에 관하여는 그 당시 국유재산이었던 관계로" -/
  f2 : w.property = some .stateOwned
  /-- [s7] 원문: "원고들은 최초 이재민 등으로부터 이 사건 토지 상에 건축된 무허가 건물 및 그 부지를 양수하거나 전전 양수한 사람들로서" -/
  f3 : w.use = some .ownsStructure
  /-- [s7] 원문: "원고들은 최초 이재민 등으로부터 이 사건 토지 상에 건축된 무허가 건물 및 그 부지를 양수하거나 전전 양수한 사람들" -/
  f4 : w.letToOccupant = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Covered w ∧ Occupies w ∧ ¬ LetForDisaster w := by
  refine ⟨?_, ?_, not_let_of_transferee w hf.f4⟩
  · simp [Covered, hf.f1, hf.f2]
  · simp [Occupies, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    property := some .stateOwned
    use := some .ownsStructure
    letToOccupant := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C97Nu8021
