import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1984-12-26 선고 84누392 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-26_84누392.md` (sha256 `e239b2dc3d32727b…`).
문장 대장: `docs/pit88/ledger/84누392.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C84Nu392

namespace I1

/-!
## 쟁점 84누392-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s10] 원문: "같은 취지의 원심판결은 정당"

이 판결이 스스로 세운 법리로 증명함: partnership
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이건 대지" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "이건 대지 736평을 금 2억원으로 평가하여 현물출자하고 소외인 등 8인은 각 금 25,000,000원씩 도합 금 2억원을 출자하여 연립주택의 신축 및 분양사업을 공동으로 하되" -/
  f2 : w.form = some .partnershipContribution

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  exact ⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .partnershipContribution }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C84Nu392
