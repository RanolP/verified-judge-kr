import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2007-04-12 선고 2006도4322 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2007-04-12_2006도4322.md` (sha256 `26dcc9bc8e84595f…`).
문장 대장: `docs/jeop326/ledger/2006도4322.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2006Do4322

namespace I1

/-!
## 쟁점 2006도4322-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s11] 원문: "원심이 피고인의 위 범칙금 납부의 효력이 이 사건 공소사실에 미치지 아니한다고 보아 이 사건 공소사실을 유죄로 인정한 조치는 정당하고"

**미증명** (other): 순환: 신호위반(범칙행위)과 교통사고처리특례법위반죄가 동일성이 없는 별개의 행위인지가 피고인의 상고로 다툰 바로 그 점이라 그 판단을 전제로 받지 않았다. 범칙금 납부에 확정판결에 준하는 효력이 있다는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고인이 범칙금의 통고처분을 받게 된 범칙행위는 2005. 8. 26. 22:05경 인천 계양구 효성동 515-9 자동차용품점 앞에서 (차량번호 생략)호 시내버스를 운전하다 신호를 위반하였다는 것" -/
  f1 : w.prior = some .trafficNotice
  /-- [s10] 원문: "피고인이 범칙금의 통고처분을 받게 된 범칙행위는" -/
  f2 : w.noticeIssued = some true
  /-- [s11] 원문: "피고인의 위 범칙금 납부의 효력이" -/
  f3 : w.noticePaid = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .trafficNotice
    noticeIssued := some true
    noticePaid := some true
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2006Do4322
