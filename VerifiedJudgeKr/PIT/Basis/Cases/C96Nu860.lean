import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1997-02-11 선고 96누860 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-02-11_96누860.md` (sha256 `1868b9780cc4dc35…`).
문장 대장: `docs/pit96/ledger/96누860.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C96Nu860

namespace I2

/-!
## 쟁점 96누860-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s11] 원문: "원심은 이 점에 관하여 심리판단하지 아니한 채 교환으로 양도되는 토지의 기준시가에 의하여 양도차익을 산정하여 한 이 사건 양도소득세부과처분을 적법하다고 판단하고 말았으니"

**미증명** (court_undetermined): 대법원은 실지양도가액이 제3토지의 감정가액 상당이므로 기준시가에 의한 양도차익이 이를 넘을 수 없다고 하면서, 원심이 이 점을 심리·판단하지 않았다는 이유로 파기환송했다. 기준시가에 의한 양도차익이 실제로 그 금액을 넘는지는 결론을 내지 않았고, 기준시가 양도차익(w.standardGain)과 세액은 판결문에 없다. 실지취득가액은 원고가 주장·입증하지 않아 알 수 없다고만 했다(s11). 기준시가 양도차익이 113,375,000원을 넘으면 한도 초과라는 조건문만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "관할청은 1991. 5. 20. 위 교환을 허가하였으며, 이에 원고와 위 학교법인은 위 토지들에 대한 교환계약을 체결하고 같은 해 11. 19. 쌍방의 토지에 관하여 위 교환을 원인으로 한 소유권이전등기를 경료한 사실" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19910101 ≤ d ∧ d ≤ 19911231
  /-- [s10] 원문: "원고 소유인 이 사건 제1, 2토지" -/
  f2 : w.asset = .realty
  /-- [s10] 원문: "원고와 위 학교법인은 위 토지들에 대한 교환계약을 체결하고" -/
  f3 : w.transferredTo = .corporation
  /-- [s11] 원문: "교환으로 양도되는 토지의 기준시가에 의하여 양도차익을 산정하여 한 이 사건 양도소득세부과처분" -/
  f4 : w.assessed = .standard
  /-- [s10] 원문: "위 학교법인 소유인 이 사건 제3토지의 가격을 금 113,375,000원(공시지가 금 45,350,000원)으로 각 평가한 사실, 위 학교법인은 위 감정평가서를 첨부하여 교환허가신청을 하였고, 관할청은 1991. 5. 20. 위 교환을 허가하였으며, 이에 원고와 위 학교법인은 위 토지들에 대한 교환계약을 체결하고 같은 해 11. 19. 쌍방의 토지에 관하여 위 교환을 원인으로 한 소유권이전등기를 경료한 사실, 위 교환은 원고가 감정평가서에 의한 평가차액 상당을 학교법인에게 기부하는 교환이었으므로 위 학교법인은 위 교환으로 인하여 학교법인의 재산이 위 평가차액만큼 증가되었다는 보고를 관할청에 하였던 사실 등을 각 인정할 수 있는바, 그렇다면, 이 사건에 있어서 원고 소유의 이 사건 제1, 2토지의 실지양도가액은 원고가 그 대가로 취득한 이 사건 제3토지의 감정가액 상당이라고 할 것" -/
  f5 : w.transferPrice = some 113375000
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항" -/
  f6 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제170조 제4항" -/
  f7 : w.decreeBefore = some 14467
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.assessDate = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : EraB w ∧ ¬ PublicGround w ∧ ∀ g, w.standardGain = some g → 113375000 < g → CeilingExceeded w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f2⟩
  exact ⟨⟨hS, by simp [Dec1996Off, Lacks, hf.f8, hf.f7]⟩, not_public_of_date w d hd (by omega),
    fun g hg hlt => Or.inl ⟨g, 113375000, hg, hf.f5, hlt⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19911119
    transferredTo := .corporation
    transferPrice := some 113375000
    lawBefore := some 4661
    decreeBefore := some 14467 }

theorem consistent : Findings model := by
  exact ⟨⟨19911119, rfl, by decide, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Basis.Cases.C96Nu860
