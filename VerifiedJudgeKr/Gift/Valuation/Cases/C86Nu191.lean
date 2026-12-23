import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1986-08-19 선고 86누191 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-08-19_86누191.md` (sha256 `3432ee2c9b181fec…`).
문장 대장: `docs/inh60/ledger/86누191.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C86Nu191

namespace I3

/-!
## 쟁점 86누191-3 — hold-out(사후 검증)

법원의 결론: 과세관청의 평가방법이 적법하다
[s30] 원문: "이를 순이익액산정의 공제금액으로 삼을 수 없다고 본 원심의 조치는 정당하고"

**미증명** (no_facts): 시가를 산정하기 어려운 경우라는 사실·판단 구절이 없고(비상장주식의 시가 후보를 말하는 문장이 없다), 과세관청이 보충적 평가방법으로 평가했다는 처분 내용도 사실 문장으로 적혀 있지 않다. 법원이 판단한 것은 순이익액 산정에서 벌금 40,000,000원을 공제할 수 없다는 한 가지 점뿐이어서 보충적 평가방법 전체를 법령대로 적용했다는 판단(suppApplied)으로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1978.12.5 법률 제3101호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s11] 원문: "원고들의 피상속인인 소외 망 송 기연" -/
  f2 : w.cause = .inheritance

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C86Nu191
