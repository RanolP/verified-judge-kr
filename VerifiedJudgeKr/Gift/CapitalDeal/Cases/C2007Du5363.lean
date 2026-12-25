import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2009-11-26 선고 2007두5363 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-11-26_2007두5363.md` (sha256 `eded83134c28f648…`).
문장 대장: `docs/gift38/ledger/2007두5363.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2007Du5363

namespace I2

/-!
## 쟁점 2007두5363-2 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s15] 원문: "무효의 규정이라고 할 수 없다"

**미증명** (rule_gap): 쟁점이 구 시행령 제31조의2 제1항 제1호(실권주 고가인수 산식)가 모법의 위임범위를 벗어나 무효인지라는 법령 효력 판단이다. 인정사실에서 끌어낼 요건이 없고, 유효하다는 판단을 전제로 받으면 결론의 반복이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "실권주를 인수함으로써 원고 2에게" -/
  f1 : w.basis = some .capIncrease

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.CapitalDeal.Cases.C2007Du5363
