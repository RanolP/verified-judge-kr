import VerifiedJudgeKr.PIT.Farm.Rules

/-!
# 대법원 2004-12-09 선고 2003두13076 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-12-09_2003두13076.md` (sha256 `365dfa566cfcd412…`).
문장 대장: `docs/farm69/ledger/2003두13076.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Farm.Cases.C2003Du13076

namespace I1

/-!
## 쟁점 2003두13076-1 — 보정용

법원의 결론: 비과세·감면 요건을 갖추지 못했다(제외 사유 해당 포함)
[s26] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 판결문은 통작거리규정과 면세 경과규정의 실효, 시행령의 효력에 관한 법령 해석만 적었다. 이 사건 토지의 양도일(수용일), 원고의 경작 사실, 거주지나 농지와의 거리를 인정한 구절이 하나도 없다('원심은 판시와 같은 사실을 인정'이라는 소개조차 없다). 경작 사실이 없으므로 ¬ Years w(따라서 ¬ Requisite w)를 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m9] 원문: "구 조세특례제한법(1999. 3. 12. 대통령령 제16184호로 개정되기 전의 것) 제69조 제1항 제1호" -/
  f1 : w.basis = .stta69
  /-- [m13] 원문: "구 조세특례제한법시행령(1999. 3. 12. 대통령령 제16184호로 개정되기 전의 것) 제66조 제4항" -/
  f2 : w.decreeBefore = some 16184

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .stta69
    decreeBefore := some 16184 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Farm.Cases.C2003Du13076
