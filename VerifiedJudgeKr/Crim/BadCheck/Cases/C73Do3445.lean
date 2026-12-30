import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1974-02-12 선고 73도3445 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1974-02-12_73도3445.md` (sha256 `c9c88743d5ec9e7b…`).
문장 대장: `docs/badcheck2/ledger/73도3445.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C73Do3445

namespace I1

/-!
## 쟁점 73도3445-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s6] 원문: "예금부족으로 그 지급이 되지 아니하면 이러한 수표도 부정수표단속법상의 부정수표로 보아야 된다"

**미증명** (no_facts): 발행자, 발행일, 제시일, 지급거절 사유, 예견에 관한 인정사실이 판결문에 없다. 발행일자 전의 제시도 적법한 제시라는 법리는 규칙에 있다.
-/

end I1

namespace I2

/-!
## 쟁점 73도3445-2 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s6] 원문: "무거래상태가 된 뒤에 발행된 수표인 것이 인정된다"

**미증명** (no_facts): 발행 주체와 거래정지 사정을 알면서 발행했다는 점, 적용 항(제2조 제1항)을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "무거래상태가 된 뒤에 발행된 수표" -/
  f1 : w.illegalKind = some .afterSuspension
  /-- [s6] 원문: "무거래상태가 된 뒤에 발행된 수표" -/
  f2 : w.groundFound = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.suspendedOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : IllegalGround w := by
  simp [IllegalGround, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    illegalKind := some .afterSuspension
    groundFound := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C73Do3445
