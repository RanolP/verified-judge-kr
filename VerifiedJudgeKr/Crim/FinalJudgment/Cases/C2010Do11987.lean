import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2011-01-27 선고 2010도11987 (업무방해·공무집행 방해)

원문: precedent-kr `형사/대법원/대법원_2011-01-27_2010도11987.md` (sha256 `087b4a5b1c19f9bb…`).
문장 대장: `docs/jeop326/ledger/2010도11987.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2010Do11987

namespace I1

/-!
## 쟁점 2010도11987-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s55] 원문: "확정판결이 있는 때에 해당하는지 여부에 관하여 판단하였어야 할 것이다"

**미증명** (court_undetermined): 범칙행위의 일시 착오 기재 여부와 어느 공소사실에 관한 것인지를 더 심리하라며 파기환송했다. 동일성은 "동일한 것이라고 볼 여지가 크다", "동일한 사건일 여지도 있다"고만 했다. 범칙금 납부에 확정판결에 준하는 효력이 있다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "피고인이 범칙금 납부통고처분에 의하여 2010. 2. 5. 범칙금을 납부한 범칙행위는" -/
  f1 : w.prior = some .minorNotice
  /-- [s34] 원문: "피고인이 범칙금 납부통고처분에 의하여" -/
  f2 : w.noticeIssued = some true
  /-- [s34] 원문: "2010. 2. 5. 범칙금을 납부한" -/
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

end VJK.Crim.FinalJudgment.Cases.C2010Do11987
