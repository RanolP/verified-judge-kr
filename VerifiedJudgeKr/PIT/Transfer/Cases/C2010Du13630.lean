import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 2012-09-13 선고 2010두13630 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-09-13_2010두13630.md` (sha256 `407d0a978f0b57cc…`).
문장 대장: `docs/pit88/ledger/2010두13630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C2010Du13630

namespace I1

/-!
## 쟁점 2010두13630-1 — 보정용

법원의 결론: 과세대상인 양도가 있다
[s10] 원문: "원심의 위와 같은 판단은 정당"

이 판결이 스스로 세운 법리로 증명함: heir_owner
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 각 부동산" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "근저당권의 실행을 위한 임의경매절차가 진행되어" -/
  f2 : w.form = some .auction
  /-- [s9] 원문: "한정승인을 한 원고들을 비롯한 상속인들(이하 ‘원고 등’이라 한다)이 그 피상속인으로부터 상속받은 이 사건 각 부동산" -/
  f3 : w.inheritedFromOwner = true

theorem holding (w : World) (hf : Findings w) : TransferMet w := by
  exact ⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .auction
    inheritedFromOwner := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C2010Du13630
