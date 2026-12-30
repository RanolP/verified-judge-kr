import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2021-12-16 선고 2021다247258 (배당이의)

원문: precedent-kr `민사/대법원/대법원_2021-12-16_2021다247258.md` (sha256 `ac779105cba4b5bb…`).
문장 대장: `docs/mort360/ledger/2021다247258.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2021Da247258

namespace I1

/-!
## 쟁점 2021다247258-1 — 검증용(사후 검증)

법원의 결론: 포기한 한도에서 후순위자에게 우선하지 못한다
[s40] 원문: "피고는 위 금액의 범위에서는 원고보다 우선하여 배당받을 수 없으므로"

**미증명** (rule_gap): 법원은 채무를 대위변제한 제3취득자의 변제자대위가 후순위자의 대위 지위에 영향을 주지 않는 범위에서만 성립한다는 이유로 우선배당을 부정했다. 규칙에는 변제자대위를 하는 제3취득자와 후순위자의 순위를 정하는 법리가 없다. PriorityLostByRelease는 변제받기 전의 포기를 요구하는데, 제2부동산의 근저당권은 피고가 5억 5,000만 원을 대위변제한 날(2016. 3. 23.) 포기로 말소되어 그 요건의 사실이 없고 법원의 이유도 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 상가 전체에 관하여 채무자 소외 2, 근저당권자 도림신협, 채권최고액 715,000,000원인 근저당권" -/
  f1 : w.jointLien = some true
  /-- [s30] 원문: "제1 부동산에 대한 임의경매가 개시되었고, 위 경매 절차에서 제1 부동산이 대금 485,000,000원에 매각되었다" -/
  f2 : w.dist = some .sequential
  /-- [s20] 원문: "소외 1은 서울 은평구 (주소 생략)에 있는 ○○○○○○○○아파트 상가(지하1층 1개 호실, 1층 2개 호실, 2, 3, 4층 각 4개 호실 등 총 15개 호실, 이하 ‘이 사건 상가’라 한다)를 소유하고 있었다" -/
  f3 : w.ownerA = some .surety
  /-- [s20] 원문: "소외 1은 서울 은평구 (주소 생략)에 있는 ○○○○○○○○아파트 상가(지하1층 1개 호실, 1층 2개 호실, 2, 3, 4층 각 4개 호실 등 총 15개 호실, 이하 ‘이 사건 상가’라 한다)를 소유하고 있었다" -/
  f4 : w.ownerB = some .surety
  /-- [s20] 원문: "소외 1은 서울 은평구 (주소 생략)에 있는 ○○○○○○○○아파트 상가(지하1층 1개 호실, 1층 2개 호실, 2, 3, 4층 각 4개 호실 등 총 15개 호실, 이하 ‘이 사건 상가’라 한다)를 소유하고 있었다" -/
  f5 : w.sameSurety = some true
  /-- [s27] 원문: "일부포기를 원인으로 제2 부동산에 관한 이 사건 근저당권이 말소되었다" -/
  f6 : w.released = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SameSide w := by
  exact Or.inr (Or.inl ⟨hf.f3, hf.f4, hf.f5⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .surety
    ownerB := some .surety
    sameSurety := some true
    released := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다247258-2 — 검증용(사후 검증)

법원의 결론: 후순위저당권자가 다른 부동산의 저당권에서 변제받을 수 있다
[s38] 원문: "전세금 230,000,000원 전액에 관하여 민법 제368조 제2항에 따라 대위를 할 수 있는 지위에 있었다"

이 판결이 스스로 세운 법리로 증명함: same_surety
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 상가 전체에 관하여 채무자 소외 2, 근저당권자 도림신협, 채권최고액 715,000,000원인 근저당권" -/
  f1 : w.jointLien = some true
  /-- [s30] 원문: "제1 부동산에 대한 임의경매가 개시되었고, 위 경매 절차에서 제1 부동산이 대금 485,000,000원에 매각되었다" -/
  f2 : w.dist = some .sequential
  /-- [s20] 원문: "소외 1은 서울 은평구 (주소 생략)에 있는 ○○○○○○○○아파트 상가(지하1층 1개 호실, 1층 2개 호실, 2, 3, 4층 각 4개 호실 등 총 15개 호실, 이하 ‘이 사건 상가’라 한다)를 소유하고 있었다" -/
  f3 : w.ownerA = some .surety
  /-- [s20] 원문: "소외 1은 서울 은평구 (주소 생략)에 있는 ○○○○○○○○아파트 상가(지하1층 1개 호실, 1층 2개 호실, 2, 3, 4층 각 4개 호실 등 총 15개 호실, 이하 ‘이 사건 상가’라 한다)를 소유하고 있었다" -/
  f4 : w.ownerB = some .surety
  /-- [s20] 원문: "소외 1은 서울 은평구 (주소 생략)에 있는 ○○○○○○○○아파트 상가(지하1층 1개 호실, 1층 2개 호실, 2, 3, 4층 각 4개 호실 등 총 15개 호실, 이하 ‘이 사건 상가’라 한다)를 소유하고 있었다" -/
  f5 : w.sameSurety = some true
  /-- [s36] 원문: "도림신협의 채권액은 550,000,000원" -/
  f6 : w.jointClaim = some 550000000
  /-- [s36] 원문: "제1 부동산 485,000,000원" -/
  f7 : w.netA = some 485000000
  /-- [s36] 원문: "제2 부동산 1,150,000,000원" -/
  f8 : w.netB = some 1150000000
  /-- [s23] 원문: "제1 부동산’이라 한다)에 관하여 전세금 230,000,000원인 전세권" -/
  f9 : w.juniorClaim = some 230000000

theorem holding (w : World) (hf : Findings w) : SubrogationAmount w 230000000 := by
  exact ⟨⟨hf.f1, hf.f2, Or.inr (Or.inl ⟨hf.f3, hf.f4, hf.f5⟩)⟩, _, _, _, _, hf.f6, hf.f7, hf.f8, hf.f9, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .surety
    ownerB := some .surety
    sameSurety := some true
    jointClaim := some 550000000
    netA := some 485000000
    netB := some 1150000000
    juniorClaim := some 230000000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2021다247258-3 — 검증용(사후 검증)

법원의 결론: 후순위저당권자가 다른 부동산의 저당권에서 변제받을 수 있다
[s35] 원문: "피고의 변제자대위는 원고의 지위에 영향을 주지 않는 범위에서 인정된다"

**미증명** (vocab_gap): 순환: 소유자의 지위를 "후순위권을 설정할 때의 지위"로 적는 어휘의 약속이 다툰 점(그 뒤 제3자와 채무자에게 양도된 것이 대위 지위에 영향을 주는가)의 답을 이미 정한다. 설정 뒤의 양도와 그 시점을 담는 필드가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "이 사건 상가 전체에 관하여 채무자 소외 2, 근저당권자 도림신협, 채권최고액 715,000,000원인 근저당권" -/
  f1 : w.jointLien = some true
  /-- [s30] 원문: "제1 부동산에 대한 임의경매가 개시되었고, 위 경매 절차에서 제1 부동산이 대금 485,000,000원에 매각되었다" -/
  f2 : w.dist = some .sequential
  /-- [s20] 원문: "소외 1은 서울 은평구 (주소 생략)에 있는 ○○○○○○○○아파트 상가(지하1층 1개 호실, 1층 2개 호실, 2, 3, 4층 각 4개 호실 등 총 15개 호실, 이하 ‘이 사건 상가’라 한다)를 소유하고 있었다" -/
  f3 : w.ownerA = some .surety
  /-- [s20] 원문: "소외 1은 서울 은평구 (주소 생략)에 있는 ○○○○○○○○아파트 상가(지하1층 1개 호실, 1층 2개 호실, 2, 3, 4층 각 4개 호실 등 총 15개 호실, 이하 ‘이 사건 상가’라 한다)를 소유하고 있었다" -/
  f4 : w.ownerB = some .surety
  /-- [s20] 원문: "소외 1은 서울 은평구 (주소 생략)에 있는 ○○○○○○○○아파트 상가(지하1층 1개 호실, 1층 2개 호실, 2, 3, 4층 각 4개 호실 등 총 15개 호실, 이하 ‘이 사건 상가’라 한다)를 소유하고 있었다" -/
  f5 : w.sameSurety = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : SameSide w := by
  exact Or.inr (Or.inl ⟨hf.f3, hf.f4, hf.f5⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true
    dist := some .sequential
    ownerA := some .surety
    ownerB := some .surety
    sameSurety := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Mortgage.Cases.C2021Da247258
