import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2006-09-22 선고 2004두4727 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-09-22_2004두4727.md` (sha256 `330279c22ad2bd87…`).
원심: 서울고등법원 2004-04-07 선고 2003누2566, precedent-kr `세무/하급심/서울고등법원_2004-04-07_2003누2566.md` (sha256 `66d2232f21084aff…`).
제1심: 서울행정법원 2002-12-26 선고 2001구22112, precedent-kr `세무/하급심/서울행정법원_2002-12-26_2001구22112.md` (sha256 `c8beac552e687b03…`).
문장 대장: `docs/gift38/ledger/2004두4727.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2004Du4727

namespace I1

/-!
## 쟁점 2004두4727-1 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s11] 원문: "증여세 회피목적에 관계없이 위 규정에 의한 증여세 과세대상이 된다고 할 것"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "법 제41조의 적용대상" -/
  f1 : w.basis = some .specificCorp
  /-- [제1심 서울행정법원 2002-12-26 선고 2001구22112 · b11] 원문: "1994년부터 계속 법인세법상 결손금이 발생한 비상장법인"
  상급심에서 파기·배척되지 않음: 원심 a12~a14가 제1심 이유 제1항(처분 경위)을 그대로 인용했고, 상고이유는 증여의사·회피목적이 필요한지와 감정가액만 다투었다 -/
  f2 : w.unlisted = true
  /-- [제1심 서울행정법원 2002-12-26 선고 2001구22112 · b11] 원문: "1994년부터 계속 법인세법상 결손금이 발생한 비상장법인"
  상급심에서 파기·배척되지 않음: 원심 a12~a14가 제1심 이유 제1항(처분 경위)을 그대로 인용했고, 상고이유는 증여의사·회피목적이 필요한지와 감정가액만 다투었다 -/
  f3 : w.continuousLoss = some true
  /-- [s11] 원문: "이 사건 채무를 면제해 줌" -/
  f4 : w.gaveToCorp = true
  /-- [제1심 서울행정법원 2002-12-26 선고 2001구22112 · b12] 원문: "소외 1 형 472,110주49.17% 원고 원고 본인149,072주15.52% 소외 3 어머니 10,164주1.06% 소외 4 누나 6,776주0.70% 소외 2아버지678주 0.07%"
  상급심에서 파기·배척되지 않음: 원심 a12~a14가 제1심 이유 제1항(처분 경위)을 그대로 인용했고, 상고이유는 증여의사·회피목적이 필요한지와 감정가액만 다투었다 -/
  f5 : w.giverKin = true
  /-- [제1심 서울행정법원 2002-12-26 선고 2001구22112 · b12] 원문: "소외 1 형 472,110주49.17% 원고 원고 본인149,072주15.52% 소외 3 어머니 10,164주1.06% 소외 4 누나 6,776주0.70% 소외 2아버지678주 0.07%"
  상급심에서 파기·배척되지 않음: 원심 a12~a14가 제1심 이유 제1항(처분 경위)을 그대로 인용했고, 상고이유는 증여의사·회피목적이 필요한지와 감정가액만 다투었다 -/
  f6 : w.groupShares = some 638800
  /-- [제1심 서울행정법원 2002-12-26 선고 2001구22112 · b12] 원문: "소외 5 주식회사- 321,210주"
  상급심에서 파기·배척되지 않음: 원심 a12~a14가 제1심 이유 제1항(처분 경위)을 그대로 인용했고, 상고이유는 증여의사·회피목적이 필요한지와 감정가액만 다투었다 -/
  f7 : w.otherMaxShares = some 321210
  /-- [s20] 원문: "주식 1주당 가액이 (-)2,440원에서 (+)1,924원으로 증가된 사실" -/
  f8 : w.valueBefore = some (-2440)
  /-- [s20] 원문: "주식 1주당 가액이 (-)2,440원에서 (+)1,924원으로 증가된 사실" -/
  f9 : w.valueAfter = some 1924
  /-- [제1심 서울행정법원 2002-12-26 선고 2001구22112 · b15] 원문: "1998. 5. 28. 소외 회사에 대한"
  상급심에서 파기·배척되지 않음: 원심 a12~a14가 제1심 이유 제1항(처분 경위)을 그대로 인용했고, 상고이유는 증여의사·회피목적이 필요한지와 감정가액만 다투었다 -/
  f10 : w.giftDate = some 19980528

theorem holding (w : World) (hf : Findings w) : w.otcRegistered = some true ∨ DebtReliefTaxed w := by
  by_cases hx : w.otcRegistered = some true
  · exact Or.inl hx
  · exact Or.inr ⟨hf.f1, hf.f2, hf.f3, hf.f4, hf.f5, ⟨_, _, hf.f6, hf.f7, by decide⟩, ⟨_, _, hf.f8, hf.f9, by decide, by decide⟩, ⟨_, hf.f10, by decide, by decide⟩, hx⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .specificCorp
    gaveToCorp := true
    valueBefore := some (-2440)
    valueAfter := some 1924
    unlisted := true
    continuousLoss := some true
    giverKin := true
    groupShares := some 638800
    otherMaxShares := some 321210
    giftDate := some 19980528 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I3

/-!
## 쟁점 2004두4727-3 — 보정용

법원의 결론: 그 과세(또는 다툼 있는 부분)는 위법하다
[s20] 원문: "1,924원으로 계산한 것은 정당"

이 판결이 스스로 세운 법리로 증명함: negative_floor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "1주당 가액이 (-)2,440원에서" -/
  f1 : w.valueBefore = some (-2440)
  /-- [s20] 원문: "(+)1,924원으로 증가된" -/
  f2 : w.valueAfter = some 1924

theorem holding (w : World) (hf : Findings w) : GainPerShare w 1924 ∧ NegativePartExcluded w := by
  exact ⟨⟨_, _, hf.f1, hf.f2, by decide⟩, negativePartExcluded_of hf.f1 hf.f2 (by decide) (by decide)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    valueBefore := some (-2440)
    valueAfter := some 1924 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.CapitalDeal.Cases.C2004Du4727
