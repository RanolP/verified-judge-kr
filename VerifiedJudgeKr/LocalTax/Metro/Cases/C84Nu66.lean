import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1984-12-11 선고 84누66 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-12-11_84누66.md` (sha256 `50036e53d530a572…`).
문장 대장: `docs/metro13/ledger/84누66.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C84Nu66

namespace I1

/-!
## 쟁점 84누66-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s20] 원문: "지방세법 제138조 제1항 제3호 소정의 등록세 중과세대상이 되는 부동산등기에 해당하는 것이라 할 것이다."

이 판결이 스스로 세운 법리로 증명함: sale_business_use
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (13개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [m2] 원문: "구 지방세법시행령 (1981.12.31.대통령령 제10663호) 제102조 제2항" -/
  f3 : w.decreeAsOf = some 10663
  /-- [s20] 원문: "지방세법 제138조 제1항 제3호 소정의 등록세 중과세대상이 되는 부동산등기" -/
  f4 : w.basis = .metroCorp
  /-- [s20] 원문: "지방세법 제138조 제1항 제3호 소정의 등록세 중과세대상이 되는 부동산등기" -/
  f5 : w.tax = .registration
  /-- [s19] 원문: "원고회사가 1980.3.15 그 본점 소재지를 거제군 사동면 덕호리 98의 5에서 서울 중구 정동 15의 5로 이전하였다가" -/
  f6 : w.eventKind = .relocation
  /-- [s19] 원문: "원고회사가 1980.3.15 그 본점 소재지를 거제군 사동면 덕호리 98의 5에서 서울 중구 정동 15의 5로 이전하였다가" -/
  f7 : w.eventDate = some 19800315
  /-- [s19] 원문: "원고회사가 1980.3.15 그 본점 소재지를 거제군 사동면 덕호리 98의 5에서 서울 중구 정동 15의 5로 이전하였다가" -/
  f8 : w.fromPlace = some .outside
  /-- [s19] 원문: "원고회사가 1980.3.15 그 본점 소재지를 거제군 사동면 덕호리 98의 5에서 서울 중구 정동 15의 5로 이전하였다가" -/
  f9 : w.eventPlace = some .seoul
  /-- [s19] 원문: "원고회사가 1980.3.15 그 본점 소재지를 거제군 사동면 덕호리 98의 5에서 서울 중구 정동 15의 5로 이전하였다가" -/
  f10 : w.moved = some true
  /-- [s19] 원문: "같은해 9.10 그 소유권이전등기를 한 것이라면" -/
  f11 : w.regDate = some 19820910
  /-- [s19] 원문: "1982.8.31 원판시 이건 토지들을 매수하여" -/
  f12 : w.acqDate = some 19820831
  /-- [s19] 원문: "그 목적사업인 상가 및 사무실을 신축하여 분양할 목적으로 1982.8.31 원판시 이건 토지들을 매수하여" -/
  f13 : w.usePurpose = some .buildAndSell

theorem holding (w : World) (hf : Findings w) : TriggerMet w ∧ Scope w := by
  have ht : taxDate w = some 19820910 := by simp [taxDate, hf.f5, hf.f11]
  refine ⟨?_, ?_⟩
  · simp only [TriggerMet, hf.f6]
    refine ⟨⟨.outside, .seoul, hf.f8, hf.f9, by simp [InMetro], Or.inl ⟨Or.inl (by simp [InMetro]), Or.inl (by decide)⟩⟩, Or.inl hf.f10⟩
  · refine Or.inl (Or.inr (Or.inr (Or.inl ⟨⟨hf.f4, hf.f5⟩, Or.inr ⟨19820910, ht, by decide⟩, ⟨by simp [decreeHas, hf.f2], Or.inl ⟨19820910, ht, by decide⟩⟩, ⟨19800315, 19820831, hf.f7, hf.f12, by decide, by decide⟩, ?_⟩)))
    simp only [OwnUse, hf.f13, UseQualifies]
    exact ⟨⟨by simp [decreeHas, hf.f2], Or.inl ⟨19820910, ht, by decide⟩⟩, Or.inl (Or.inr ⟨19820910, ht, by decide⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 10663
    eventKind := .relocation
    eventDate := some 19800315
    fromPlace := some .outside
    eventPlace := some .seoul
    moved := some true
    regDate := some 19820910
    acqDate := some 19820831
    usePurpose := some .buildAndSell }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu66
