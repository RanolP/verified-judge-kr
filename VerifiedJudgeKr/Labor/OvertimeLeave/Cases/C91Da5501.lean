import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1992-07-14 선고 91다5501 (체불임금)

원문: precedent-kr `민사/대법원/대법원_1992-07-14_91다5501.md` (sha256 `5d2cabf968837417…`).
문장 대장: `docs/overt56/ledger/91다5501.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C91Da5501

namespace I1

/-!
## 쟁점 91다5501-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s7] 원문: "원고가 지급받은 가족수당의 절반은 근로의 질이나 양에 대하여 지급되는 기본급에 준하는 수당으로서 고정적, 평균적으로 매월 일률적으로 지급되는 임금이라 할 것이므로 통상임금의 범위에 속한다고 판단하였는바"

**미증명** (other): 순환: 가족수당이 복리후생적 급부인지 근로의 대가인지가 다툼인데, 소정근로 대가성(forWork)과 고정성(fixedInAdvance)을 말하는 구절은 그 결론 문장뿐이다. 정기성과 일률성만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "미혼자 등 가족이 없는 경우에도 일률적으로 부양가족이 있는 근로자가 지급받는 가족수당의 절반을 지급한 사실" -/
  f1 : w.recipients = some .all
  /-- [s7] 원문: "매월" -/
  f2 : w.schedule = some .periodic

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w ∧ Uniform w := by
  exact ⟨hf.f2, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipients := some .all
    schedule := some .periodic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C91Da5501
