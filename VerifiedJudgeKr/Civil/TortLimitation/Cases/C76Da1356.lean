import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 1977-03-08 선고 76다1356 (퇴직금)

원문: precedent-kr `민사/대법원/대법원_1977-03-08_76다1356.md` (sha256 `702045eec459cbc7…`).
문장 대장: `docs/tort766/ledger/76다1356.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C76Da1356

namespace I2

/-!
## 쟁점 76다1356-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(기산점·중단 등 심리 미진으로 파기환송)
[s12] 원문: "이유불비가 아니면 시효의 기산점에 관한 법리를 오해한 위법을 범하였다고 할 것이다"

**미증명** (court_undetermined): 대법원은 '손해를 안다'에는 손해발생을 예견할 수 있을 때가 포함된다고 하고, 원고가 퇴직(1974.11.18) 전에 일실퇴직금 손해를 예견할 수 있었던 것이 아닌지 의심이 간다고만 한 뒤 심리 없이 퇴직일부터 시효가 진행한다고 본 원심을 파기환송했다. 안 날을 확정하지 않았고 소 제기일을 말하는 문장도 없어 시효 완성 여부의 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이건 소는 동일한 불법행위를 원인으로 일실퇴직금의 손해배상을 청구하고 있음이 그 변론에서 분명함" -/
  f1 : w.basis = .tort

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C76Da1356
