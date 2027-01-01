import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2018-07-11 선고 2017다292756 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2018-07-11_2017다292756.md` (sha256 `bba172d785a5c9e1…`).
문장 대장: `docs/mort360/ledger/2017다292756.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2017Da292756

namespace I1

/-!
## 쟁점 2017다292756-1 — 검증용(사후 검증)

법원의 결론: 먼저 우선변제받은 만큼 나머지 목적물의 최고액이 준다
[s32] 원문: "당초의 채권최고액 39억 원에서 위 금액을 공제한 나머지 732,990,412원에 대하여만 우선변제권을 행사할 수 있다"

이 판결이 스스로 세운 법리로 증명함: voluntary_surety
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "채무자 우양주택 소유 부동산들과 물상보증인 소외인 소유 부동산들에 채권최고액 65억 원의 공동근저당권을 설정받았다가" -/
  f1 : w.kind = some .keun
  /-- [s19] 원문: "채무자 우양주택 소유 부동산들과 물상보증인 소외인 소유 부동산들에 채권최고액 65억 원의 공동근저당권을 설정받았다가" -/
  f2 : w.jointLien = some true
  /-- [s23] 원문: "선행경매절차에서 우양주택 소유 부동산들 중 일부가 매각되었고, 피고 부림은 1번 채권 전부를 청구하여 2014. 11. 17. 2,349,438,592원을 배당받고" -/
  f3 : w.receipt = some .auctionDividend
  /-- [s19] 원문: "채무자 우양주택 소유 부동산들" -/
  f4 : w.ownerA = some .debtor
  /-- [s19] 원문: "물상보증인 소외인 소유 부동산들" -/
  f5 : w.ownerB = some .surety
  /-- [s19] 원문: "그 후 채권최고액을 39억 원으로 변경하였다" -/
  f6 : w.maxAmount = some 3900000000
  /-- [s24] 원문: "우양주택은 그 부동산들을 매각하여 2015. 4. 21. 피고 부림에 21억 원을 변제하였는데" -/
  f7 : w.receipt2 = some .voluntarySale
  /-- [s23] 원문: "2,349,438,592원을 배당받고 이를 1번 채권에 충당하였다" -/
  f8 : w.received = some 2349438592
  /-- [s24] 원문: "1번 채권 중 원금 전부와 연체이자 일부인 817,570,996원의 변제에 충당하여" -/
  f9 : w.received2 = some 817570996

theorem holding (w : World) (hf : Findings w) : RemainingMaxTwo w 732990412 := by
  refine ⟨⟨hf.f1, hf.f2, _, hf.f3, Or.inl trivial⟩, ⟨_, hf.f7, Or.inr (Or.inl ⟨rfl, hf.f4, hf.f5⟩)⟩, _, _, _, hf.f6, hf.f8, hf.f9, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .keun
    jointLien := some true
    ownerA := some .debtor
    ownerB := some .surety
    maxAmount := some 3900000000
    receipt := some .auctionDividend
    receipt2 := some .voluntarySale
    received := some 2349438592
    received2 := some 817570996 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다292756-2 — 검증용(사후 검증)

법원의 결론: 포기한 한도에서 후순위자에게 우선하지 못한다
[s36] 원문: "물상보증인 소유 부동산의 후순위근저당권자인 원고에 우선하여 배당받을 수 없다"

**미증명** (vocab_gap): 순환: 규칙의 물상보증인 갈래는 고의·과실로 담보를 잃게 해 물상보증인이 상환받을 수 없게 했다는 평가(lossByFault)를 요구한다. 포기와 변제충당이 담보의 상실·감소인지가 다툰 점이고 s33~s35는 그에 대한 법원의 결론이라 전제로 받지 않았다. 구상권이 없는 사정(noRecourse)이 없다는 구절도 없다. 포기는 원금 전부와 이자 일부를 받고 연체이자 1,614,876,677원이 남은 상태에서 이루어졌는데(s24, s25), 일부만 변제받은 뒤의 포기를 releasedUnpaid로 적을 수 있는지 어휘가 정하지 않아 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "채무자 우양주택 소유 부동산들과 물상보증인 소외인 소유 부동산들에 채권최고액 65억 원의 공동근저당권을 설정받았다가" -/
  f1 : w.jointLien = some true
  /-- [s27] 원문: "이 사건 경매절차에서 2016. 10. 26. 소외인 소유 부동산들의 경매대가 348,379,309원 전부가" -/
  f2 : w.dist = some .sequential
  /-- [s19] 원문: "물상보증인 소외인 소유 부동산들" -/
  f3 : w.ownerA = some .surety
  /-- [s19] 원문: "채무자 우양주택 소유 부동산들" -/
  f4 : w.ownerB = some .debtor
  /-- [s25] 원문: "위 부동산들에 대한 1번 근저당권을 포기하고 그 등기를 말소하였다" -/
  f5 : w.released = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.released = some true ∧ w.ownerB = some .debtor ∧ (¬ w.noRecourse → ViaSurety w) := by
  exact ⟨hf.f5, hf.f4, fun hn => ⟨hf.f1, hf.f2, hf.f3, hn, Or.inl hf.f4⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .surety
    ownerB := some .debtor
    released := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2017Da292756
