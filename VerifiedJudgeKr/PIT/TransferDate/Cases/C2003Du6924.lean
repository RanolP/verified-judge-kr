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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령(1999. 12. 31. 대통령령 제16664호로 개정되기 전의 것) 제162조 제1항, 제2항" -/
  f2 : w.decreeBefore = some 16664
  /-- [s20] 원문: "자산의 취득시기에 관한 법리를 오해" -/
  f3 : w.acquisition = true
  /-- [s19] 원문: "이 사건 매매대상 토지" -/
  f4 : w.kind = .sale

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "1996. 2. 9. 대법원의 상고기각으로 확정되었다는 것인바, 그렇다면 위 청구취지및청구원인정정신청서의 송달에 의하여 원고가 특정한 토지의 대금은 54,375,000원[ 725평 {(744㎡ b144㎡ b5,841㎡ 중 1,509/5,841 지분) / 3.3058} S 평당 75,000원(75,000,000원/1000평)]으로서 원고가 계약금 및 중도금으로 이미 지급한 30,000,000원을 초과하여 장차 청산해야 할 잔금이 남아 있었던 상태였으며, 나중에 원고의 청구 가운데 일부를 기각하는 판결이 선고되고 대법원에서 확정됨으로써 비로소 매매목적물(이 사건 제1토지 중 744㎡와 이 사건 제2토지 144㎡ 합계 888㎡)의 대금이 기지급된 30,000,000원 범위 내로 확정된 것이므로{268.6평 (888㎡/3.3058) S 75,000원 = 20,145,000원} 이 사건 매매대상 토지의 대금은 그 때서야 청산되었다고 봄이 상당하다" -/
  a1 : w.paid = some 19960209
  /-- [s10] 원문: "매매목적물이 확정되지 아니한 경우에 해당하며" -/
  a2 : w.unfinished

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : At w .payment := by
  exact (Timing.payment 19960209 (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) (by decide)) ha.a1).toAt

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 16664
    acquisition := true
    paid := some 19960209
    unfinished := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2003Du6924
