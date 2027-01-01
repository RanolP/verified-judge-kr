import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2004-04-09 선고 2003두6924 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-04-09_2003두6924.md` (sha256 `e3207ed23d08992f…`).
문장 대장: `docs/pit98/ledger/2003두6924.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2003Du6924

namespace I1

/-!
## 쟁점 2003두6924-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s19] 원문: "이 사건 매매대상 토지의 대금은 그 때서야 청산되었다고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: scope_cut_settled
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제162조 제1항, 제2항" -/
  f2 : w.decreeBefore = some 16664
  /-- [s20] 원문: "자산의 취득시기에 관한 법리를 오해" -/
  f3 : w.acquisition = true
  /-- [s19] 원문: "이 사건 매매대상 토지" -/
  f4 : w.kind = .sale
  /-- [s10] 원문: "그 구체적 위치는 추후에 토지상에 있는 기존 건물의 부지와 도로를 제외한 나머지 중에서 측량을 통하여 특정하기로 하고, 그에 따라 평수의 증감이 있으면 매매대금을 증감하기로 한 것" -/
  f5 : w.scopeLater = true
  /-- [s19] 원문: "나머지 부분만이 인용되어 그 판결이 1996. 2. 9. 대법원의 상고기각으로 확정되었다는 것" -/
  f6 : w.completion = some 19960209
  /-- [s19] 원문: "75,000원 = 20,145,000원" -/
  f7 : w.priceAfter = some 20145000
  /-- [s19] 원문: "원고가 계약금 및 중도금으로 이미 지급한 30,000,000원" -/
  f8 : w.prepaid = some 30000000

theorem holding (w : World) (hf : Findings w) : (¬ PaymentExcepted w → Timing w .payment 19960209) ∧ ¬ Pending w 19960209 := by
  refine ⟨fun h => .pay h (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) (.scopeCut 19960209 20145000 30000000 hf.f5 hf.f6 hf.f7 hf.f8 (by decide)), ?_⟩
  intro h
  exact absurd (h.2 19960209 hf.f6) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 16664
    acquisition := true
    scopeLater := true
    completion := some 19960209
    priceAfter := some 20145000
    prepaid := some 30000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2003Du6924
