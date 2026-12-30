import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1969-04-29 선고 69도271 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1969-04-29_69도271.md` (sha256 `40c5d82f97e87107…`).
문장 대장: `docs/badcheck2/ledger/69도271.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C69Do271

namespace I1

/-!
## 쟁점 69도271-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s12] 원문: "2항의 죄책을 면치못한다 할 것이며"

**미증명** (no_facts): 거래정지처분을 받은 사정을 알면서 발행했다고 인정한 구절이 없다. 제1항의 죄책을 진다는 결론에서 거꾸로 읽어 넣으면 순환이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "거래정지 처분을 받았음에도 불구하고 피고인 명의의 본건 당좌연수표 16장 액면 도합 2,789,700원을 발행하여" -/
  f1 : w.role = some .issuer
  /-- [s9] 원문: "본건 당좌연수표 16장 액면 도합 2,789,700원을 발행하여" -/
  f2 : w.act = some .delivered
  /-- [s9] 원문: "거래정지 처분을 받았음에도 불구하고 피고인 명의의 본건 당좌연수표 16장 액면 도합 2,789,700원을 발행하여" -/
  f3 : w.illegalKind = some .afterSuspension
  /-- [s9] 원문: "거래정지 처분을 받았음에도 불구하고 피고인 명의의 본건 당좌연수표 16장 액면 도합 2,789,700원을 발행하여" -/
  f4 : w.groundFound = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.suspendedOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w ∧ IllegalGround w ∧ ¬ CorpExcused w := by
  exact ⟨by simp [Drawer, hf.f1], hf.f2, by simp [IllegalGround, hf.f3, hf.f4, hf.f5], by simp [CorpExcused, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered
    illegalKind := some .afterSuspension
    groundFound := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 69도271-2 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s12] 원문: "2항의 죄책을 면치못한다 할 것이며"

**미증명** (no_facts): 지급되지 않으리라고 예견했다는 구절이 없다(제3항이 아니라 제2항이라는 결론 구절뿐이어서 이를 받으면 순환이 된다). 은행이 적은 지급거절 사유도 "부도"라고만 되어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "2항의 죄책" -/
  f1 : w.charge = .dishonor
  /-- [s9] 원문: "거래정지 처분을 받았음에도 불구하고 피고인 명의의 본건 당좌연수표 16장 액면 도합 2,789,700원을 발행하여" -/
  f2 : w.role = some .issuer
  /-- [s9] 원문: "본건 당좌연수표 16장 액면 도합 2,789,700원을 발행하여" -/
  f3 : w.act = some .delivered

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Drawer w ∧ Issued w := by
  exact ⟨by simp [Drawer, hf.f2], hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .issuer
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C69Do271
