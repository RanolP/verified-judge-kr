import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2000-12-22 선고 98두1581 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-12-22_98두1581.md` (sha256 `6676f6683f9fb81b…`).
문장 대장: `docs/pit80/ledger/98두1581.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C98Du1581

namespace I1

/-!
## 쟁점 98두1581-1 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s9] 원문: "실지조사방법에 의하였음에도 불구하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고들은 위 확인서와 매출누락명세서 등에 기재된 수입금액을 근거로 기장 누락된 수입금액을 확정·합산하여" -/
  f1 : w.revenueByConfirmation = true
  /-- [s9] 원문: "원고가 확인서(을 제5호증의 3)와 매출누락명세서(을 제5호증의 4)로써 그 월별 수입금액을 확인해 주었으며" -/
  f2 : w.confirmationItemized = true
  /-- [s9] 원문: "원고 스스로 작성한 확인서 등에 근거하여" -/
  f3 : w.confirmationOwn = true

theorem holding (w : World) (hf : Findings w) : ConfirmationAudit w := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    revenueByConfirmation := true
    confirmationItemized := true
    confirmationOwn := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C98Du1581
