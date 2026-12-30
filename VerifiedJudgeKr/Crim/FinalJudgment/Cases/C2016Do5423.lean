import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2017-08-23 선고 2016도5423 (상해(가정폭력범죄의 처벌 등에 관한 특례법 제37조 제1항 제1호의 불처분결정을 받아 확정된 후 다시 같은 범죄사실에 대하여 공소가 제기된 사건))

원문: precedent-kr `형사/대법원/대법원_2017-08-23_2016도5423.md` (sha256 `0dce4bec180e9aeb…`).
문장 대장: `docs/jeop326/ledger/2016도5423.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2016Do5423

namespace I1

/-!
## 쟁점 2016도5423-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s30] 원문: "이중처벌금지의 원칙 내지 일사부재리의 원칙에 위배된다고 할 수 없으므로, 위 상고이유 주장은 받아들이지 않는다"

이 판결이 스스로 세운 법리로 증명함: no_disposition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고인에 대하여 ‘처분을 하지 아니한다는 결정’(이하 ‘불처분결정’이라고만 한다)을 하였다" -/
  f1 : w.prior = some .familyNoDisposition
  /-- [s10] 원문: "위 불처분결정은 확정되었다" -/
  f2 : w.priorFinal = some true

theorem holding (w : World) (hf : Findings w) : ¬ FinalBar w := by
  exact not_finalBar_of_no_force w (by simp [HasFinalForce, hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .familyNoDisposition
    priorFinal := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2016Do5423
