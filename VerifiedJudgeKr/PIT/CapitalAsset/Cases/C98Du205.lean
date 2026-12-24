import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2000-09-29 선고 98두205 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-09-29_98두205.md` (sha256 `11900651795ccfa6…`).
문장 대장: `docs/pit94/ledger/98두205.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C98Du205

namespace I1

/-!
## 쟁점 98두205-1 — 보정용

법원의 결론: 그 과세는 위법하다
[s9] 원문: "그러한 이축권의 양도도 양도소득세 과세대상인 자산의 양도에 해당할 여지가 없다"

**미증명** (rule_gap): 쟁점이 이축권이 부동산을 취득할 수 있는 권리인지인데, 받을 수 있는 판단은 "부동산 자체의 취득을 목적으로 하는 권리가 아니다"(s8)뿐이다. 이는 그 권리의 정의(s7)를 부정한 말이라 결론을 되풀이한다. 이축권의 내용(s8: 건축허가를 받아 건물을 건축할 수 있는 권리)에서 이를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제23조 제1항 제2호" -/
  f1 : w.lawBefore = some 4803
  /-- [s9] 원문: "원고들이 구 도시계획법시행규칙 제7조 제1항 제3호 (사)목 (1)의 규정에 의하여 취득한 이축권의 양도" -/
  f2 : w.asset = some .relocationRight

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "부동산 자체의 취득을 목적으로 하는 권리를 의미한다고 볼 수 없으므로" -/
  a1 : ¬ w.aimsAtRealty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    asset := some .relocationRight }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C98Du205
