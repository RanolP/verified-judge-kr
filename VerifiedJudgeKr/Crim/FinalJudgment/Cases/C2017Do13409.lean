import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2020-04-29 선고 2017도13409 (야간건조물침입절도·병역법위반·사기·점유이탈물횡령·절도[범칙금 납부기간 도과 전 공소제기한 사건])

원문: precedent-kr `형사/대법원/대법원_2020-04-29_2017도13409.md` (sha256 `f646c4ebc09d239c…`).
문장 대장: `docs/jeop326/ledger/2017도13409.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2017Do13409

namespace I1

/-!
## 쟁점 2017도13409-1 — 보정용

법원의 결론: 다툰 공소기각 사유(제327조·제328조·제329조)가 있다(공소기각)
[s15] 원문: "원심판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: notice_blocks
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "경범죄 처벌법상 통고처분" -/
  f1 : w.prior = some .minorNotice
  /-- [s13] 원문: "동일한 범칙행위에 대하여 통고처분을 하였고" -/
  f2 : w.noticeIssued = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.noticePaid = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.quickClaimRejected = none
  /-- [s13] 원문: "검사는 위 사기 사건에 대하여 범칙금 납부기간이 지나기 전에 공소를 제기하였다" -/
  f6 : w.prosecutorIndicted = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "위 공소사실과 동일한 범칙행위에 대하여 통고처분을 하였고" -/
  a1 : w.relation = some .sameFact

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Dismiss327 w := by
  exact dismiss_of_notice w ⟨Or.inr hf.f1, hf.f2, by simp [hf.f3], hf.f6, by simp [hf.f5], ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prosecutorIndicted := some true
    prior := some .minorNotice
    noticeIssued := some true
    relation := some .sameFact
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2017Do13409
