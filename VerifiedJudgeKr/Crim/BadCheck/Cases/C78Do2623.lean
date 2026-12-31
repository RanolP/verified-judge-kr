import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1979-09-25 선고 78도2623 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1979-09-25_78도2623.md` (sha256 `3069acbadc2cb448…`).
문장 대장: `docs/badcheck2/ledger/78도2623.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C78Do2623

namespace I1

/-!
## 쟁점 78도2623-1 — hold-out(사후 검증)

법원의 결론: 면소 사유(일반사면, 공소시효 완성)가 있다
[s13] 원문: "위 발행일로부터 5년이 경과함으로써 이 건 범죄의 공소시효가 완성된다고 할 것인 바"

이 판결이 스스로 세운 법리로 증명함: complete_at_issue, limitation_from_issue
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "부정수표단속법 제2조 제2항 위반의 위 범죄" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "1970.10.20.13:00경 제시기일에 지급되지 아니할 것을 예상하면서 발행일자를 백지로 한 액면 5,000,000원의 이 건 당죄수표 1장을 발행하여 소외 이재수에게 교부하였다가" -/
  f2 : w.actDate = some 19701020
  /-- [s13] 원문: "1978.4.10(제1심 판결에 1978.4.19이라 함은 오기임이 명백하다)에 제기되었음이 기록상 명백하니" -/
  f3 : w.prosecutedOn = some 19780410

theorem holding (w : World) (hf : Findings w) : LimitationPassed w := by
  exact ⟨hf.f1, 19701020, 19780410, hf.f2, hf.f3, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 19701020
    prosecutedOn := some 19780410 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C78Do2623
