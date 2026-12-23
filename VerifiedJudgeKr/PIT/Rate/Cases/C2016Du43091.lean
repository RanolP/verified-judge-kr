import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 2016-10-27 선고 2016두43091 (양도소득세부과처분취소[이른바 3자간 등기명의신탁 관계에서 소득세법상 주택보유자])

원문: precedent-kr `세무/대법원/대법원_2016-10-27_2016두43091.md` (sha256 `b33ba93f514e06b0…`).
문장 대장: `docs/pit104/ledger/2016두43091.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C2016Du43091

namespace I1

/-!
## 쟁점 2016두43091-1 — 검증용(사후 검증)

법원의 결론: 처분이 적용한 세율 구분의 요건을 갖췄다(적법)
[s22] 원문: "이 사건 조항에 따라 장기보유 특별공제를 배제하고 중과세율을 적용한 이 사건 처분이 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 양도일, 양도 당시 1세대가 소유한 주택 수, 양도한 자산이 어느 주택인지를 말하는 구절이 없다(원심 인정사실은 '그 판시와 같은 사실'로 생략). MultiHouse의 시행 시기(MultiInForce)와 주택 수 요건을 채울 사실이 없다. 또 이 판결의 법리(3자 간 등기명의신탁에서 명의신탁한 주택은 명의신탁자가 소유하는 것으로 보아 주택 수를 센다)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 조항에 따라 장기보유 특별공제를 배제하고 중과세율을 적용한 이 사건 처분" -/
  f1 : w.applied = .multiHouse 3

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .multiHouse 3 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Rate.Cases.C2016Du43091
