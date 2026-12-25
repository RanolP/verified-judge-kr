import VerifiedJudgeKr.CIT.DomesticSource.Rules

/-!
# 대법원 2019-04-25 선고 2018두35131 (법인세원천징수처분등취소)

원문: precedent-kr `세무/대법원/대법원_2019-04-25_2018두35131.md` (sha256 `0cc1e2c5f81a3b00…`).
문장 대장: `docs/cit93/ledger/2018두35131.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.DomesticSource.Cases.C2018Du35131

namespace I1

/-!
## 쟁점 2018두35131-1 — 검증용(사후 검증)

법원의 결론: 과세(원천징수 포함)가 적법하지 않다
[s20] 원문: "국내원천소득에 해당한다고 볼 수 없다고 판단한 것은 정당하고"

**미증명** (rule_gap): 법원의 판단 하나가 곧 결론이라 전제로 받으면 순환이 된다. 선수금이자가 실제 손해의 전보 범위를 넘는지가 다툼 전부이고, 그 판단을 받으면 곧 결론이다. 선박금융 비용 범위 안이라는 평가를 원자 사실에서 끌어내는 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원천징수 법인세 및 이에 대한 원천징수납부불성실가산세" -/
  f1 : w.asserted = .penalty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asserted := .penalty }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.DomesticSource.Cases.C2018Du35131
