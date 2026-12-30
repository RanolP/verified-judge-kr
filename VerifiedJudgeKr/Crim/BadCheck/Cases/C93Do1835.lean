import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1993-09-28 선고 93도1835 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1993-09-28_93도1835.md` (sha256 `c3e6f1fa4d63cb5f…`).
문장 대장: `docs/badcheck2/ledger/93도1835.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C93Do1835

namespace I1

/-!
## 쟁점 93도1835-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립한다(제2조 제4항의 소추조건은 따로 본다)
[s12] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 거래정지처분을 받은 사정을 알면서 발행했다는(knewIllegal) 인정·판단 구절이 없다. 나머지 요건은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제1항 제2호" -/
  f1 : w.charge = .illegal
  /-- [s10] 원문: "피고인이 거래은행으로부터 거래정지처분을 받은 후에 수표를 발행한" -/
  f2 : w.role = some .issuer
  /-- [s10] 원문: "수표를 발행한" -/
  f3 : w.act = some .delivered
  /-- [s10] 원문: "거래정지처분을 받은 후에 수표를 발행한" -/
  f4 : w.illegalKind = some .afterSuspension
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.actDate = none
  /-- [s10] 원문: "거래정지처분을 받은 후에 수표를 발행한" -/
  f6 : w.groundFound = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.suspendedOn = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : InForce w ∧ Drawer w ∧ Issued w ∧ IllegalGround w ∧ ¬ CorpExcused w := by
  exact ⟨by simp [InForce, ActSince, hf.f1, hf.f5], by simp [Drawer, hf.f2], hf.f3, by simp [IllegalGround, hf.f4, hf.f6, hf.f7], by simp [CorpExcused, hf.f2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .illegal
    role := some .issuer
    act := some .delivered
    illegalKind := some .afterSuspension
    groundFound := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C93Do1835
