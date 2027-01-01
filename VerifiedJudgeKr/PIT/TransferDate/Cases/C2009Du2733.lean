import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2009-05-28 선고 2009두2733 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-05-28_2009두2733.md` (sha256 `4b117527c1e9ba33…`).
문장 대장: `docs/pit98/ledger/2009두2733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2009Du2733

namespace I1

/-!
## 쟁점 2009두2733-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s22] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: auction_paid, by_law_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "구 소득세법 시행령(2005. 2. 19. 대통령령 제18705로 개정되기 전의 것) 제162조 제1항" -/
  f2 : w.decreeBefore = some 18705
  /-- [s21] 원문: "소득세법상 원고가 이 사건 부동산을 취득한 시기는" -/
  f3 : w.acquisition = true
  /-- [s21] 원문: "이 사건 재경매명령 취소결정에 의해 이 사건 경락허가결정이 유효하게 되었고" -/
  f4 : w.kind = .auction
  /-- [s21] 원문: "이 사건 경락대금이 완납된 1991. 2. 8.경" -/
  f5 : ∃ d, w.paid = some d ∧ d / 100 = 199102

theorem holding (w : World) (hf : Findings w) : ∃ d, d / 100 = 199102 ∧ (¬ PaymentExcepted w → Timing w .payment d) := by
  obtain ⟨d, hd, hy⟩ := hf.f5
  have h83 : 19830101 ≤ d := Nat.le_trans (by decide) (hy ▸ Nat.div_mul_le_self d 100 : 199102 * 100 ≤ d)
  exact ⟨d, hy, fun h => .pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) h83) (.paid d hd)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 18705
    acquisition := true
    kind := .auction
    paid := some 19910208 }

theorem consistent : Findings model := by
  exact ⟨by simp [model, World.base], by simp [model, World.base], by simp [model, World.base], by simp [model, World.base], ⟨19910208, by simp [model, World.base], by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2009Du2733
