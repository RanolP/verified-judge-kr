import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2016-09-28 선고 2014도10748 (석유및석유대체연료사업법위반·조세범처벌법위반)

원문: precedent-kr `형사/대법원/대법원_2016-09-28_2014도10748.md` (sha256 `9fba8329340989aa…`).
문장 대장: `docs/jeop326/ledger/2014도10748.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2014Do10748

namespace I1

/-!
## 쟁점 2014도10748-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s12] 원문: "조세범 처벌절차법 제15조 제3항이 정한 일사부재리의 원칙이 적용될 수는 없다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: tax_after_accusation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "조세범칙행위에 대하여 통고처분(이하 ‘이 사건 통고처분’이라 한다)을 한 사실" -/
  f1 : w.prior = some .taxNotice
  /-- [s11] 원문: "피고인을 고발한 다음 다시 동일한 조세범칙행위에 대하여 통고처분" -/
  f2 : w.noticeAfterAccusation = some true
  /-- [s11] 원문: "이 사건 통고처분에서 정한 기한 내에 그 벌금상당액을 납부한 사실" -/
  f3 : w.noticePaid = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.specialCircumstance = none

theorem holding (w : World) (hf : Findings w) : ¬ FinalBar w := by
  exact not_finalBar_of_no_force w (by simp [HasFinalForce, hf.f1, hf.f2, hf.f4])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .taxNotice
    noticeAfterAccusation := some true
    noticePaid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2014Do10748
