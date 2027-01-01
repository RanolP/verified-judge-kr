import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2018-06-28 선고 2014두14181 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2018-06-28_2014두14181.md` (sha256 `7c3b56bde4b04b9b…`).
문장 대장: `docs/stateprop72/ledger/2014두14181.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2014Du14181

namespace I1

/-!
## 쟁점 2014두14181-1 — 검증용(사후 검증)

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s40] 원문: "이 사건 사용대차계약에 해지사유가 인정되지 않는 이상, 이와 다른 전제에 선 이 사건 처분은 나머지 상고이유에 대하여 판단할 필요 없이 위법하다"

**미증명** (vocab_gap): 순환: 다툰 점이 1938. 5. 20. 맺은 사용대차계약이 유효한지, 소멸하거나 해지되었는지이다. 문제 된 기간에 유효한 계약이 있다는 값(permit = valid)이나 otherJustified를 받으면 그 답을 전제로 받는 것이 된다. 계약 체결, 국가의 승계, 거듭된 사용 승낙이라는 사실을 옮길 어휘(사용대차의 성립·승계·해지)가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 국유재산법(2012. 12. 18. 법률 제11548호로 개정되기 전의 것) 제72조" -/
  f1 : w.regime = .state
  /-- [s19] 원문: "국가는 구황실이 원고에게 부담하고 있던 이 사건 사용대차계약에 의한 의무를 그대로 승계한 상태에서 이 사건 토지의 소유권을 취득하였고" -/
  f2 : w.property = some .stateOwned
  /-- [s14] 원문: "원고는 이 사건 토지 위에 학교건물을 지어 당초 설립취지에 부합하도록 학교를 운영하여 왔고" -/
  f3 : w.use = some .ownsStructure

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    property := some .stateOwned
    use := some .ownsStructure }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2014Du14181
