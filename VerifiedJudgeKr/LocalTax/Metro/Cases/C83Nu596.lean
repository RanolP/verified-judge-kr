import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1986-06-24 선고 83누596 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-06-24_83누596.md` (sha256 `12820171571e5a4e…`).
문장 대장: `docs/metro13/ledger/83누596.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C83Nu596

namespace I1

/-!
## 쟁점 83누596-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s21] 원문: "지방세법 제138조 제1항 제3호 소정의 등록세 중과세대상이 되는 부동산등기에 해당하는 것이라 할 것이다"

이 판결이 스스로 세운 법리로 증명함: lease_property_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (13개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [m2] 원문: "구 지방세법시행령 (1981.12.31. 대통령령 제10663호) 제102조 제2항" -/
  f3 : w.decreeAsOf = some 10663
  /-- [s21] 원문: "지방세법 제138조 제1항 제3호 소정의 등록세 중과세대상이 되는 부동산등기" -/
  f4 : w.basis = .metroCorp
  /-- [s21] 원문: "등록세 중과세대상이 되는 부동산등기" -/
  f5 : w.tax = .registration
  /-- [s20] 원문: "1982.8.5 원판시 이사건 토지 3필지를 원고회사의 대표이사인 소외 김은묵으로부터 매수하여 같은날 그 소유권이전등기를 한" -/
  f6 : w.regDate = some 19820805
  /-- [s20] 원문: "1982.8.5 원판시 이사건 토지 3필지를 원고회사의 대표이사인 소외 김은묵으로부터 매수하여 같은날 그 소유권이전등기를 한" -/
  f7 : w.acqDate = some 19820805
  /-- [s20] 원문: "1980.2.1 그 본점 소재지를 성남시 상대원동 307의 10에서 서울 성북구 길음동 25의 2로 이전하고" -/
  f8 : w.eventKind = .relocation
  /-- [s20] 원문: "1980.2.1 그 본점 소재지를 성남시 상대원동 307의 10에서 서울 성북구 길음동 25의 2로 이전하고" -/
  f9 : w.eventDate = some 19800201
  /-- [s20] 원문: "1980.2.1 그 본점 소재지를 성남시 상대원동 307의 10에서 서울 성북구 길음동 25의 2로 이전하고" -/
  f10 : w.eventPlace = some .seoul
  /-- [s20] 원문: "1980.2.1 그 본점 소재지를 성남시 상대원동 307의 10에서 서울 성북구 길음동 25의 2로 이전하고" -/
  f11 : ∃ f, w.fromPlace = some f ∧ f ≠ .seoul
  /-- [s20] 원문: "1980.2.1 그 본점 소재지를 성남시 상대원동 307의 10에서 서울 성북구 길음동 25의 2로 이전하고" -/
  f12 : w.moved = some true
  /-- [s20] 원문: "그 목적사업인 부동산임대업에 제공하기 위하여 1982.8.5 원판시 이사건 토지 3필지를 원고회사의 대표이사인 소외 김은묵으로부터 매수하여" -/
  f13 : w.usePurpose = some .leaseBusiness

theorem holding (w : World) (hf : Findings w) : TriggerMet w ∧ Scope w := by
  have hreg : taxDate w = some 19820805 := by simp [taxDate, hf.f5, hf.f6]
  have hdh : ∀ n, decreeHas w n := by
    intro n
    simp [decreeHas, hf.f2]
  refine ⟨?_, ?_⟩
  · simp only [TriggerMet, hf.f8]
    refine ⟨?_, Or.inl hf.f12⟩
    obtain ⟨f, hfp, hne⟩ := hf.f11
    refine ⟨f, .seoul, hfp, hf.f10, by simp [InMetro], ?_⟩
    cases f with
    | seoul => exact absurd rfl hne
    | capital => exact Or.inr ⟨rfl, rfl, Or.inr ⟨hdh 9702, Or.inl ⟨19820805, hreg, by decide⟩⟩⟩
    | busan => exact Or.inl ⟨Or.inr (by decide), Or.inl (by decide)⟩
    | daegu => exact Or.inl ⟨Or.inr (by decide), Or.inl (by decide)⟩
    | outside => exact Or.inl ⟨Or.inl (by simp [InMetro]), Or.inl (by decide)⟩
  · exact Or.inl (Or.inr (Or.inr (Or.inl ⟨⟨hf.f4, hf.f5⟩, Or.inr ⟨19820805, hreg, by decide⟩, ⟨hdh 8697, Or.inl ⟨19820805, hreg, by decide⟩⟩, ⟨19800201, 19820805, hf.f9, hf.f7, by decide, by decide⟩, by simp [hf.f13, UseQualifies]⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 10663
    regDate := some 19820805
    acqDate := some 19820805
    eventKind := .relocation
    eventDate := some 19800201
    eventPlace := some .seoul
    fromPlace := some .capital
    moved := some true
    usePurpose := some .leaseBusiness }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C83Nu596
