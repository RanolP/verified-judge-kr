import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2003-07-11 선고 2002도2642 (상해)

원문: precedent-kr `형사/대법원/대법원_2003-07-11_2002도2642.md` (sha256 `32b2265547e781f7…`).
문장 대장: `docs/jeop326/ledger/2002도2642.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2002Do2642

namespace I1

/-!
## 쟁점 2002도2642-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s8] 원문: "면소의 판결을 선고한 원심판결은 정당하고"

**미증명** (other): 순환: 소란행위(범칙행위)와 상해 공소사실의 기본적 사실관계가 동일한지가 검사의 상고로 다툰 바로 그 점이라 "동일한 것"이라는 판단을 전제로 받지 않았다. 범칙금 납부에 확정판결에 준하는 효력이 있다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 경범죄처벌법위반죄에 대한 범칙금납부로 인한" -/
  f1 : w.prior = some .minorNotice
  /-- [s6] 원문: "피고인이 범칙금 통고처분에 의하여 범칙금을 납부한 범칙행위는" -/
  f2 : w.noticeIssued = some true
  /-- [s8] 원문: "위 경범죄처벌법위반죄에 대한 범칙금납부로 인한" -/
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

end VJK.Crim.FinalJudgment.Cases.C2002Do2642
