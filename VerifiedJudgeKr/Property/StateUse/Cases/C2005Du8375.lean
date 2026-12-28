import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2007-11-29 선고 2005두8375 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-11-29_2005두8375.md` (sha256 `ac7d27c9ce102b6d…`).
문장 대장: `docs/stateprop72/ledger/2005두8375.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2005Du8375

namespace I1

/-!
## 쟁점 2005두8375-1 — 검증용(사후 검증)

법원의 결론: 부과 대상이고, 다툰 제외 사유에 해당하지 않는다
[s18] 원문: "그 이후부터는 점유나 사용·수익을 정당화할 법적 지위에 있지 않다고 보아야 한다"

**미증명** (vocab_gap): 규칙은 특정건축물 부지의 사용승낙이 처음 부과한 때 철회된다는 한계를 담고 있다. 그러나 원고가 여럿이고 처음 부과한 날과 부과 기간이 원고마다 달라 한 World로 옮길 수 없다. 또 제외 사유가 없다는 것(¬ Justified)에는 otherJustified의 부정이 필요한데, 그것이 다툰 결론이라 받을 수 없다(순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "국유재산법 또는 지방재정법에 근거하여 원고들에게 위 별지 1. 목록 기재 각 해당 변상금부과처분(이하 ‘이 사건 각 부과처분’이라 한다)을 한 사실" -/
  f1 : w.regime = .state ∨ w.regime = .localGov
  /-- [s12] 원문: "원고들은 대한민국과 서울특별시 소유인 원심판결 별지 1. 목록 기재 각 해당 부과대상토지(이하 ‘이 사건 각 토지’라 한다) 위에 원심판결 별지 2. 목록 기재 각 해당 건물(이하 ‘이 사건 각 건물’이라 한다)을 소유하고 있거나 소유하였던 자인 사실, 원고 8을 제외한 나머지 원고들(이하 ‘원고 등’이라 한다) 또는 이 사건 건물의 전소유자들은 특정건축물 정리에 관한 특별조치법(1983. 12. 31. 법률 제3719호로 개정된 것, 이하 ‘특정건축물법’이라 한다) 소정의 절차에 따라 이 사건 각 건물에 관하여 피고로부터 위 별지 2. 목록 기재와 같이 각 준공검사필증을 교부받고" -/
  f2 : w.ground = some .legalizedBuilding
  /-- [s12] 원문: "각 해당 변상금부과처분(이하 ‘이 사건 각 부과처분’이라 한다)을 한 사실" -/
  f3 : w.act = some .levySurcharge

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .legalizedBuilding
    act := some .levySurcharge }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2005Du8375
