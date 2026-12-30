import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1991-08-13 선고 91도1324 (노동쟁의조정법위반,업무방해,퇴거불응,사문서위조,동행사)

원문: precedent-kr `형사/대법원/대법원_1991-08-13_91도1324.md` (sha256 `73fe624879b499ce…`).
문장 대장: `docs/cba32/ledger/91도1324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C91Do1324

namespace I1

/-!
## 쟁점 91도1324-1 — 보정용

법원의 결론: 직장폐쇄 뒤의 퇴거 요구에 응하지 않은 것이 퇴거불응이 된다
[s14] 원문: "피고인들의 행위를 퇴거불응죄로 의율한 제1심의 판단을 유지한 것은 정당하고"

**미증명** (other): 순환: '적법히 직장폐쇄를 단행한'(s14)은 법원의 평가이고, 상고이유가 직장폐쇄의 효력을 다투었다. 직장폐쇄와 쟁의행위의 선후나 방어수단의 상당성을 사실로 말한 구절이 없다. 퇴거 요구와 불응, 사업장 점거의 사실만 옮겼다. 정당성은 다투지 않고 효과만 다투었다고 읽어 그 평가를 받더라도, 쟁의행위 뒤의 직장폐쇄라는 사실이 따로 있어야 MustLeave가 선다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2차에 걸친 퇴거요구를 받고도" -/
  f1 : w.evictionAsked = some true
  /-- [s14] 원문: "불응한 채 직장점거를 계속한" -/
  f2 : w.stayed = some true
  /-- [s14] 원문: "직장점거를 계속한" -/
  f3 : w.place = some .workplace

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.evictionAsked = some true ∧ w.stayed = some true ∧ w.place = some .workplace := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    evictionAsked := some true,
    stayed := some true,
    place := some .workplace }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C91Do1324
