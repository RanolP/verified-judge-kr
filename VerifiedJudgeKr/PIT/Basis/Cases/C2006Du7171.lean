import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2007-04-26 선고 2006두7171 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-04-26_2006두7171.md` (sha256 `5663a0d6240e1acf…`).
원심: 서울고등법원 2006-04-07 선고 2005누15580, precedent-kr `세무/하급심/서울고등법원_2006-04-07_2005누15580.md` (sha256 `324cc02cc4c489ee…`).
제1심: 서울행정법원 2005-06-27 선고 2005구단2127, precedent-kr `세무/하급심/서울행정법원_2005-06-27_2005구단2127.md` (sha256 `bb05ee1554c40182…`).
문장 대장: `docs/pit96/ledger/2006두7171.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2006Du7171

namespace I1

/-!
## 쟁점 2006두7171-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "구 소득세법 제114조 제5항에 따라 결국 기준시가에 의할 수밖에 없으므로"

이 판결이 스스로 세운 법리로 증명함: gift_debt
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [제1심 서울행정법원 2005-06-27 선고 2005구단2127 · b9] 원문: "2003. 11. 24. 김완순에게 동인이 원고가 위 아파트를 담보로 은행으로부터 빌린 2억 5,000만 원 반환채무를 인수하는 조건으로 위 아파트를 증여하였다"
  상급심에서 파기·배척되지 않음: 제1심의 "처분의 경위"(다툼 없는 사실)를 원심이 그대로 인용했고(a15), 상고이유는 부담부증여의 양도가액 산정 방법에 관한 법리만 다투었다. -/
  f1 : w.transferDate = some 20031124
  /-- [제1심 서울행정법원 2005-06-27 선고 2005구단2127 · b9] 원문: "2억 5,000만 원 반환채무를 인수하는 조건으로 위 아파트를 증여하였다"
  상급심에서 파기·배척되지 않음: 제1심의 "처분의 경위"(다툼 없는 사실)를 원심이 그대로 인용했고(a15), 상고이유는 부담부증여의 양도가액 산정 방법에 관한 법리만 다투었다. -/
  f2 : w.burdenedGift = true
  /-- [s10] 원문: "이 사건 부동산의 부담부증여" -/
  f3 : w.asset = .realty
  /-- [s10] 원문: "투기지역 안의 부동산으로" -/
  f4 : w.inDesignatedArea = true
  /-- [제1심 서울행정법원 2005-06-27 선고 2005구단2127 · b13] 원문: "피고는 2004. 3. 2. 원고에게"
  상급심에서 파기·배척되지 않음: 제1심의 "처분의 경위"(다툼 없는 사실)를 원심이 그대로 인용했고(a15), 상고이유는 부담부증여의 양도가액 산정 방법에 관한 법리만 다투었다. -/
  f5 : w.assessDate = some 20040302
  /-- [제1심 서울행정법원 2005-06-27 선고 2005구단2127 · b13] 원문: "양도가액은 '증여시의 기준시가 × (채무액/증여가액)'에 의하여"
  상급심에서 파기·배척되지 않음: 제1심의 "처분의 경위"(다툼 없는 사실)를 원심이 그대로 인용했고(a15), 상고이유는 부담부증여의 양도가액 산정 방법에 관한 법리만 다투었다. -/
  f6 : w.transferUsed = some .standard
  /-- [제1심 서울행정법원 2005-06-27 선고 2005구단2127 · b13] 원문: "취득가액은 '취득시의 기준시가 × (채무액/증여가액)'에 의하여"
  상급심에서 파기·배척되지 않음: 제1심의 "처분의 경위"(다툼 없는 사실)를 원심이 그대로 인용했고(a15), 상고이유는 부담부증여의 양도가액 산정 방법에 관한 법리만 다투었다. -/
  f7 : w.acqUsed = some .standard
  /-- [제1심 서울행정법원 2005-06-27 선고 2005구단2127 · b13] 원문: "양도가액은 '증여시의 기준시가 × (채무액/증여가액)'에 의하여"
  상급심에서 파기·배척되지 않음: 제1심의 "처분의 경위"(다툼 없는 사실)를 원심이 그대로 인용했고(a15), 상고이유는 부담부증여의 양도가액 산정 방법에 관한 법리만 다투었다. -/
  f8 : w.assessed = .estimated

theorem holding (w : World) (hf : Findings w) : GiftEstimateOpen w ∧ PairOk w := by
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f1], by simp [LawLacks, Lacks, hf.f1], Or.inl hf.f3⟩
  have hD : EraD w := ⟨hS, by simp [LawHas, Has, hf.f1]⟩
  have hK : DealKind w := .designatedArea hD (by simp [LawHas, Has, hf.f1]) hf.f4
  have hB : ¬ EraB w := fun h => by have := h.2; simp [Dec1996Off, hf.f5] at this
  exact ⟨⟨hf.f8, by simp [LawHas, Has, hf.f1], hf.f2, Or.inr ⟨hS, Or.inr ⟨⟨hK, fun h => absurd h hB⟩, fun h => hB h.1⟩⟩⟩,
    by simp [LawHas, Has, hf.f1], Or.inr ⟨hf.f6, hf.f7⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 20031124
    assessDate := some 20040302
    burdenedGift := true
    inDesignatedArea := true
    transferUsed := some .standard
    acqUsed := some .standard
    assessed := .estimated }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2006Du7171
