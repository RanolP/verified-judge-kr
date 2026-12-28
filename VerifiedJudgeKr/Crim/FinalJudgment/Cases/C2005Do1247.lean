import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2005-10-28 선고 2005도1247 (마약류관리에관한법률위반(향정))

원문: precedent-kr `형사/대법원/대법원_2005-10-28_2005도1247.md` (sha256 `d9d6f2d6fe31a073…`).
문장 대장: `docs/jeop326/ledger/2005도1247.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2005Do1247

namespace I1

/-!
## 쟁점 2005도1247-1 — 보정용

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s11] 원문: "원심의 위와 같은 사실인정과 판단은 모두 정당하여 수긍이 가고"

**미증명** (other): 순환: 필요한 w.inducedIntent(본래 범의가 없던 사람에게 범의를 일으켰다)는 검사가 상고이유로 다툰 바로 그 점에 대한 결론이다. 이 평가를 사실에서 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "수사기관이 범행을 적극 권유하여" -/
  f1 : w.inducerIsAgent = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.inducedIntent → Entrapment w := by
  exact fun h => ⟨hf.f1, h⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inducerIsAgent := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2005Do1247
