import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2019-04-23 선고 2017두48482 (법인세원천징수처분등취소(법인세법상 외국법인의 국내원천소득(기타소득) 해당 여부 등 사건))

원문: precedent-kr `세무/대법원/대법원_2019-04-23_2017두48482.md` (sha256 `2fbbd7d28303cc5e…`).
문장 대장: `docs/cit93/ledger/2017두48482.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2017Du48482

namespace I1

/-!
## 쟁점 2017두48482-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s37] 원문: "원심의 이와 같은 판단에는"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 선수금이자가 실제 손해의 전보 범위를 넘는지가 다툼 전부이고, 그 판단을 받으면 곧 결론이다. 선박금융 비용 범위 안이라는 평가를 원자 사실에서 끌어내는 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원천징수 법인세 및 이에 대한 원천징수납부불성실가산세" -/
  f1 : w.asserted = .penalty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .penalty }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2017Du48482
