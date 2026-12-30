import VerifiedJudgeKr.Civil.DefectPeriod.Rules

/-!
# 부산고등법원 1988-12-07 선고 88나2298 (양수금)

원문: precedent-kr `민사/하급심/부산고등법원_1988-12-07_88나2298.md` (sha256 `d161f06de2285777…`).
문장 대장: `docs/sale573/ledger/88나2298.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.DefectPeriod.Cases.C88Na2298

namespace I1

/-!
## 쟁점 88나2298-1 — 보정용

법원의 결론: 기간의 도과나 검사·통지의 해태로 막히지 않는다(기간 안의 행사, 기간 규정의 부적용, 상계 허용 포함)
[s13] 원문: "매수인은 이를 자동채권으로 하여 상계를 할 수 있다 할 것이므로 원고의 위 주장은 이유없다"

**미증명** (no_facts): 하자를 안 날과 상계할 수 있게 된 날(잔대금채권의 변제기, 손해배상채권의 성립일)이 없다. 법원은 "그 기간 도과전에 상계할 수 있었던 것이면"이라는 일반론만 말하고 이 사건이 거기에 든다는 사실은 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고들이 분양받은 위 각 아파트에는 분양 당초부터 벽, 바닥, 천정과 계단실벽면에 누수가 되고 방습과 보일러실 환기가 각 미비되어 있을뿐더러" -/
  f1 : w.basis = some .saleDefect

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .saleDefect }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.DefectPeriod.Cases.C88Na2298
