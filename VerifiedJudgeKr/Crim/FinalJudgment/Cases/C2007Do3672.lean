import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2007-07-13 선고 2007도3672 (마약류관리에관한법률위반(향정))

원문: precedent-kr `형사/대법원/대법원_2007-07-13_2007도3672.md` (sha256 `5f2e07ef16c3a562…`).
문장 대장: `docs/jeop326/ledger/2007도3672.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2007Do3672

namespace I1

/-!
## 쟁점 2007도3672-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s13] 원문: "함정수사에 의한 공소제기로서 공소제기의 절차가 법률의 규정에 위반하여 무효인 때에 해당한다고 판단한 것은 정당하고"

**미증명** (other): 순환: 필요한 w.inducedIntent는 검사가 상고이유로 다툰 함정수사 여부의 결론이다. 본래 범의가 없었다는 인정도 판결문에 따로 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "마약수사 담당 공무원이라는" -/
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

end VJK.Crim.FinalJudgment.Cases.C2007Do3672
