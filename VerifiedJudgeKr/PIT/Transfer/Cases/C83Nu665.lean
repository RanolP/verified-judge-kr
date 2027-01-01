import VerifiedJudgeKr.PIT.Transfer.Rules

/-!
# 대법원 1985-11-26 선고 83누665 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_83누665.md` (sha256 `9c9023c09bb0b4f2…`).
문장 대장: `docs/pit88/ledger/83누665.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Transfer.Cases.C83Nu665

namespace I1

/-!
## 쟁점 83누665-1 — hold-out(사후 검증)

법원의 결론: 과세대상인 양도가 있다
[s12] 원문: "이중과세가 되지 아니한다고 판단한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: separate_income
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지" -/
  f1 : w.asset = some .realEstate
  /-- [s9] 원문: "이 사건 토지 중 698.48평을 대금 188,590,000원에 소외 보민건설주식회사에게 매도하여 소외 회사로부터 같은 해 12.6까지 그 대금 전액을 수령하였고" -/
  f2 : w.form = some .sale
  /-- [s9] 원문: "원고는 위 소외 회사와 공동으로 위 연립주택을 신축 분양하였다 하여 그에 따른 종합소득세와 방위세를 자진신고, 납부하였고" -/
  f3 : w.taxedAlready = some .business

theorem holding (w : World) (hf : Findings w) : TransferMet w ∧ ¬ TaxedTwice w := by
  exact ⟨⟨by simp [InScope, hf.f1], by simp [Onerous, hf.f2]⟩, by simp [TaxedTwice, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := some .realEstate
    form := some .sale
    taxedAlready := some .business }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Transfer.Cases.C83Nu665
