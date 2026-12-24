import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2012-04-13 선고 2011두30281 (부가가치세및종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-04-13_2011두30281.md` (sha256 `c1be1e82495f8c3c…`).
문장 대장: `docs/vat6/ledger/2011두30281.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2011Du30281

namespace I1

/-!
## 쟁점 2011두30281-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s12] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (rule_gap): 다툼은 게임머니가 재화인지(재산적 가치)와 원고가 사업자인지(계속적·반복적 의사)다. 두 판단 모두를 끌어내는 원자 사실 규칙이 없고, 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "게임머니를 게임제공업체나 게임이용자로부터 매수한" -/
  f1 : w.object = some .intangible
  /-- [s11] 원문: "다시 다른 게임이용자에게 매도하고" -/
  f2 : w.cause = some .sale
  /-- [s11] 원문: "다시 다른 게임이용자에게 매도하고" -/
  f3 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Transferred w := by
  exact ⟨hf.f3, _, hf.f2, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .intangible
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2011Du30281
