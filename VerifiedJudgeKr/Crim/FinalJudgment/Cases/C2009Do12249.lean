import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2011-04-28 선고 2009도12249 (폭력행위등처벌에관한법률위반(집단·흉기등상해))

원문: precedent-kr `형사/대법원/대법원_2011-04-28_2009도12249.md` (sha256 `d75008a4f0039c1f…`).
문장 대장: `docs/jeop326/ledger/2009도12249.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2009Do12249

namespace I1

/-!
## 쟁점 2009도12249-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s26] 원문: "위 범칙행위에 대한 범칙금 납부의 효력이 이 사건 공소사실에도 미친다고 보아 형사소송법 제326조 제1호에 의하여 면소를 선고한 원심판결에는 범칙행위의 동일성과 범칙금의 납부에 따른 일사부재리의 효력에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있고"

**미증명** (other): 순환: 인근소란(범칙행위)과 흉기휴대상해의 기본적 사실관계가 동일한지가 다툰 바로 그 점이고 이 법원이 원심의 동일성 판단을 뒤집었으므로 "동일한 것으로 평가할 수 없다"는 판단을 전제로 받지 않았다. 범칙금 납부에 확정판결에 준하는 효력이 있다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "경범죄처벌법 제1조 제26호의 범칙행위를 하였음을 이유로 같은 날 관할 경찰서장으로부터 범칙금 30,000원을 납부할 것을 통고받고" -/
  f1 : w.prior = some .minorNotice
  /-- [s11] 원문: "범칙금 30,000원을 납부할 것을 통고받고" -/
  f2 : w.noticeIssued = some true
  /-- [s11] 원문: "같은 달 12일 이를 납부한 사실이 인정된다" -/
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

end VJK.Crim.FinalJudgment.Cases.C2009Do12249
