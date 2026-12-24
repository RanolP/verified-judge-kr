import VerifiedJudgeKr.LocalTax.PropertyClass.Rules

/-!
# 대법원 2015-04-16 선고 2011두5551 (종합부동산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-04-16_2011두5551.md` (sha256 `d07b4fd1fc962b8e…`).
문장 대장: `docs/ltx106/ledger/2011두5551.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.PropertyClass.Cases.C2011Du5551

namespace I1

/-!
## 쟁점 2011두5551-1 — 검증용(사후 검증)

법원의 결론: 과세관청이 적용한 구분이 적법하다(파기환송은 그 방향)
[s19] 원문: "원심의 이러한 판단은 앞서 본 규정과 법리에 따른 것으로서"

**미증명** (no_facts): 사업계획승인 제외 요건(주택법 시행령 제15조 ②) 가운데 1세대당 주택 규모 297㎡ 이하와 주택 연면적 비율 90% 미만이 판결에 없다. "제외되는 이상"이라는 적용 결과를 전제로 받으면 조문에서 나오는 것을 전제로 받는 것이 된다. 나머지 요건(상업지역, 112세대, 동일건축물, 승인 없음, 사업시행인가)은 옮겼다. 제외 해당 자체는 다툼이 아니었다(반대의견 s47도 인정).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "도시정비법에 따른 사업시행인가와 건축법에 따른 건축허가를 받았을 뿐" -/
  f1 : w.redevApproval = true
  /-- [s18] 원문: "주택법에 따른 사업계획승인을 받지 않았고" -/
  f2 : w.housingPlanApproved = some false
  /-- [s18] 원문: "상업지역에 위치한 이 사건 토지" -/
  f3 : w.commercialOrSemiResidential = true
  /-- [s18] 원문: "공동주택 112세대" -/
  f4 : w.households = some 112
  /-- [s18] 원문: "주택 외의 시설을 동일건축물로 건설하려는 것" -/
  f5 : w.mixedUseBuilding = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    redevApproval := true
    housingPlanApproved := some false
    commercialOrSemiResidential := true
    households := some 112
    mixedUseBuilding := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.PropertyClass.Cases.C2011Du5551
