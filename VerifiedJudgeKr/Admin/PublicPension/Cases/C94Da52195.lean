import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 1996-07-12 선고 94다52195 (임금등)

원문: precedent-kr `민사/대법원/대법원_1996-07-12_94다52195.md` (sha256 `e3579665a2b58a09…`).
문장 대장: `docs/opens65/ledger/94다52195.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C94Da52195

namespace I1

/-!
## 쟁점 94다52195-1 — 검증용(사후 검증)

법원의 결론: 합산반납금(이자)을 낼 의무가 없다
[s28] 원문: "위 합산처분에 기하여 피고 공단이 반납받은 이자는 법률상의 원인 없이 얻은 부당이득이라 할 것"

**미증명** (other): 순환: 위헌결정 뒤에 제소한 일반사건이라 규칙은 소급효가 제한되지 않는다는 판단(¬ stabilityPrevails)을 요구한다. 판결은 위헌결정의 효력이 이 사건에도 미친다고만 했고, 공단의 상고이유 제2점의 내용이 적혀 있지 않아 다투지 않은 점이라고 확인할 수 없다. 제한이 없다는 조건 아래의 결론만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "면직처분의 근거가 된 국가보위입법회의법 부칙 제4항 후단이 헌법재판소에 의하여 1989. 12. 18. 위헌으로 결정되어" -/
  f1 : w.dismissedUnderVoidLaw = some true
  /-- [s27] 원문: "위헌결정 이후에 제소된 이 사건" -/
  f2 : w.suitStage = some .later
  /-- [s22] 원문: "재직기간합산처분을 받아" -/
  f3 : w.merged = some true
  /-- [s22] 원문: "면직 당시 수령한 퇴직급여액" -/
  f4 : w.priorBenefit = some .paid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dismissedUnderVoidLaw := some true
    suitStage := some .later
    merged := some true
    priorBenefit := some .paid }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C94Da52195
