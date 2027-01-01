import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2013-09-26 선고 2013다16305 (입회금반환)

원문: precedent-kr `민사/대법원/대법원_2013-09-26_2013다16305.md` (sha256 `bf059e2f2f34cdbc…`).
문장 대장: `docs/rehab152/ledger/2013다16305.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2013Da16305

namespace I1

/-!
## 쟁점 2013다16305-1 — 검증용(사후 검증)

법원의 결론: 회생채권(정리채권)이다
[s11] 원문: "원고들의 이 사건 클럽 회원권에 기한 입회금반환채권은 피고에 대한 정리절차 개시 전의 원인에 기한 것으로 모두 정리채권에 해당한다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: trivial_remainder
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고들의 이 사건 클럽 회원권에 관한 각 회원권계약" -/
  f1 : w.cause = some .contract
  /-- [s11] 원문: "피고에 대한 정리절차 개시 전에 당시 회원권자이던 주식회사 쌍방울건설, 주식회사 영산조경, 소외인 명의로 각 회원증이 발급되었으므로" -/
  f2 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.causeOn = none
  /-- [s12] 원문: "미납된 입회금 1,000원은 원고들의 이 사건 클럽 회원권 입회금 125,000,000원의" -/
  f4 : w.openState = some (.remainder 1000 125000000)

theorem holding (w : World) (hf : Findings w) : Rehab118 w ∧ ¬ Bilateral w := by
  refine ⟨by simp [Rehab118, CauseBefore, hf.f1, hf.f3, hf.f2], ?_⟩
  rintro ⟨_, hb, _⟩
  simp [BothOpen, hf.f4] at hb

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .contract
    causeBefore := some true
    openState := some (.remainder 1000 125000000) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2013Da16305
