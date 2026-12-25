import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2008-01-31 선고 2006두9535 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-01-31_2006두9535.md` (sha256 `734abda41ba6856e…`).
문장 대장: `docs/pit80/ledger/2006두9535.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2006Du9535

namespace I2

/-!
## 쟁점 2006두9535-2 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s13] 원문: "추계조사방법에 의하여 소득금액을 결정하여야 한다는 원고의 주장을 배척한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: omitted_expense
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고가 실지조사에 의하여 원고의 수입금액 누락분인 이 사건 보상금을 총수입금액에 가산" -/
  f1 : w.revenueByAudit = true
  /-- [s13] 원문: "위 누락수입에 대응하는 필요경비가 있다고 인정하기도 어렵다" -/
  f2 : w.extraExpenseUnproven = true

theorem holding (w : World) (hf : Findings w) : NoExpenseEstimate w := by
  exact ⟨hf.f1, Or.inr hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    revenueByAudit := true
    extraExpenseUnproven := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C2006Du9535
