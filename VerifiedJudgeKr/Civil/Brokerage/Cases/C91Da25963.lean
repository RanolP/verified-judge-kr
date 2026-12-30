import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1991-12-24 선고 91다25963 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1991-12-24_91다25963.md` (sha256 `15aaf7e7f26ea852…`).
문장 대장: `docs/broker33/ledger/91다25963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C91Da25963

namespace I1

/-!
## 쟁점 91다25963-1 — hold-out(사후 검증)

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s9] 원문: "서로 짜고 매도의뢰가액에 비하여 무척 높은 가액으로 원고에게 이 사건 각 부동산을 매도하고 그 차액을 취득한 행위는 바로 민사상의 불법행위를 구성하는 것"

**미증명** (rule_gap): 매도의뢰가액을 숨기고 훨씬 높은 값에 팔아 차액을 나누어 가진 행위가 금지행위 규정에 비추어 민법 제750조의 불법행위가 된다는 법리가 규칙에 없다(규칙의 책임은 제30조와 고용인 책임뿐). 피고가 중개업자인지 보조원인지도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "매도의뢰받은 부동산을 평당 금 15,000원에" -/
  f1 : w.requested = some true
  /-- [s9] 원문: "원고에게 매도하는 매매계약을 체결하고" -/
  f2 : w.victim = some .party
  /-- [s9] 원문: "이 사건 각 부동산에 관하여 평당 금 7,000원씩에 매도의뢰받은 부동산" -/
  f3 : w.object = some .realEstate

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .realEstate
    requested := some true
    victim := some .party }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C91Da25963
