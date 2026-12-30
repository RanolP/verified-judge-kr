import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 1998-10-27 선고 97다26104 (건물철거·소유권이전등기말소)

원문: precedent-kr `민사/대법원/대법원_1998-10-27_97다26104_26111.md` (sha256 `c64a766763c2cf25…`).
문장 대장: `docs/mort360/ledger/97다26104.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C97Da26104

namespace I1

/-!
## 쟁점 97다26104-1 — hold-out(사후 검증)

법원의 결론: 근저당권의 소멸(말소)을 구할 수 있다
[s12] 원문: "위 경매신청으로 인하여 피담보채권액이 확정되고, 위 변제로 인하여 소멸하였다고 할 것이다"

**미증명** (no_facts): 자신의 경매신청과 개시결정으로 확정된 점은 증명된다. 그러나 규칙은 실행비용까지 갚을 것을 요구하는데, 판결문은 경매 진행 중 대출금을 전부 변제하였다고만 하고 실행비용은 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "소외 조합이 이 사건 토지에 관하여 인천지방법원에 임의경매신청을 하여" -/
  f1 : w.happened .ownAuction = some true
  /-- [s12] 원문: "1989. 10. 31. 그 경매개시결정을 얻어" -/
  f2 : w.commenced = some true
  /-- [s12] 원문: "소외인들이 위에서 본 바와 같이 위 각 대출금을 전부 변제한 것임을 알 수 있는바" -/
  f3 : w.paidBy = some .debtor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Fixes w .ownAuction := by
  exact ⟨Or.inr hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    happened := fun c => if c = .ownAuction then some true else none
    commenced := some true
    paidBy := some .debtor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C97Da26104
