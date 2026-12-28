import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2012-09-13 선고 2012도6612 (폭력행위등처벌에관한법률위반(집단·흉기등협박)·상해)

원문: precedent-kr `형사/대법원/대법원_2012-09-13_2012도6612.md` (sha256 `d65fe90cf6966475…`).
문장 대장: `docs/jeop326/ledger/2012도6612.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2012Do6612

namespace I1

/-!
## 쟁점 2012도6612-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s13] 원문: "원심이 같은 취지로 판단한 것은 정당하고, 거기에 상고이유의 주장과 같이 위 범칙행위와 이 사건 공소사실의 기본적 사실관계의 동일성에 관한 법리오해나 범칙금 납부에 따른 일사부재리의 효력에 관한 법리오해 등의 위법이 있다고 할 수 없다"

**미증명** (other): 순환: 음주소란(범칙행위)과 흉기휴대협박의 기본적 사실관계가 동일한지가 상고이유로 다툰 바로 그 점이라 "동일한 것으로 평가할 수 없다"는 판단을 전제로 받지 않았다. 범칙금 납부에 확정판결에 준하는 효력이 있다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "경범죄처벌법 제1조 제25호를 위반하였음을 이유로 범칙금 5만 원을 납부할 것을 통고받고" -/
  f1 : w.prior = some .minorNotice
  /-- [s7] 원문: "범칙금 5만 원을 납부할 것을 통고받고" -/
  f2 : w.noticeIssued = some true
  /-- [s7] 원문: "다음날 이를 납부한 사실을 알 수 있다" -/
  f3 : w.noticePaid = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .minorNotice
    noticeIssued := some true
    noticePaid := some true
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2012Do6612
