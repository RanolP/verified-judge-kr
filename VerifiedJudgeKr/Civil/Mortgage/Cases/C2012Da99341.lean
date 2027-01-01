import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2015-03-20 선고 2012다99341 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2015-03-20_2012다99341.md` (sha256 `283849a0f1dd36d2…`).
문장 대장: `docs/mort360/ledger/2012다99341.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2012Da99341

namespace I1

/-!
## 쟁점 2012다99341-1 — 검증용(사후 검증)

법원의 결론: 후순위저당권자가 다른 부동산의 저당권에서 변제받을 수 있다
[s17] 원문: "피고를 대위하여 이 사건 ③부동산에 관한 피고의 근저당권을 행사할 수 있다"

이 판결이 스스로 세운 법리로 증명함: with_debtor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "공동저당의 목적으로서 물상보증인인 소외 1 소유의 이 사건 ①, ③부동산과 채무자인 소외 회사 소유의 이 사건 ②부동산" -/
  f1 : w.jointLien = some true
  /-- [s16] 원문: "먼저 이 사건 ①, ②부동산에 대한 경매가 이루어져 공동근저당권자로서 신청채권자인 피고가 2008. 8. 14. 채권신고액 724,041,640원 중 680,919,572원을 배당받은 사실" -/
  f2 : w.dist = some .sequential
  /-- [s16] 원문: "물상보증인인 소외 1 소유의 이 사건 ①, ③부동산" -/
  f3 : w.ownerA = some .surety
  /-- [s16] 원문: "물상보증인인 소외 1 소유의 이 사건 ①, ③부동산" -/
  f4 : w.ownerB = some .surety
  /-- [s16] 원문: "소외 1 소유의 이 사건 ①, ③부동산" -/
  f5 : w.sameSurety = some true

theorem holding (w : World) (hf : Findings w) : JuniorSubrogates w := by
  exact ⟨hf.f1, hf.f2, Or.inr (Or.inl ⟨hf.f3, hf.f4, hf.f5⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true,
    dist := some .sequential,
    ownerA := some .surety,
    ownerB := some .surety,
    sameSurety := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다99341-2 — 검증용(사후 검증)

법원의 결론: 후순위저당권자가 다른 부동산의 저당권을 대위할 수 없다
[s18] 원문: "제3취득자인 소외 2 등에 대하여 대항할 수 없게 되어"

이 판결이 스스로 세운 법리로 증명함: cut_off, with_debtor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "공동저당의 목적으로서 물상보증인인 소외 1 소유의 이 사건 ①, ③부동산과 채무자인 소외 회사 소유의 이 사건 ②부동산" -/
  f1 : w.jointLien = some true
  /-- [s16] 원문: "먼저 이 사건 ①, ②부동산에 대한 경매가 이루어져 공동근저당권자로서 신청채권자인 피고가 2008. 8. 14. 채권신고액 724,041,640원 중 680,919,572원을 배당받은 사실" -/
  f2 : w.dist = some .sequential
  /-- [s16] 원문: "물상보증인인 소외 1 소유의 이 사건 ①, ③부동산" -/
  f3 : w.ownerA = some .surety
  /-- [s16] 원문: "물상보증인인 소외 1 소유의 이 사건 ①, ③부동산" -/
  f4 : w.ownerB = some .surety
  /-- [s16] 원문: "소외 1 소유의 이 사건 ①, ③부동산" -/
  f5 : w.sameSurety = some true
  /-- [s18] 원문: "대위의 부기등기를 마치지 못하고 있는 상태에서 소외 2 등이 이 사건 ③부동산의 소유권 등을 취득함으로써" -/
  f6 : w.subrogationNoted = some false
  /-- [s16] 원문: "말소해 준 사실, 그 후 이 사건 ③부동산에 관하여 2012. 2. 24. 소외 2 명의의 소유권이전등기가 마쳐지고" -/
  f7 : ∃ e, w.erasedOn = some e ∧ e < 20120224
  /-- [s16] 원문: "2012. 2. 24. 소외 2 명의의 소유권이전등기가 마쳐지고" -/
  f8 : w.thirdAcquiredOn = some 20120224

theorem holding (w : World) (hf : Findings w) : SubrogationCutOff w := by
  obtain ⟨e, he, hlt⟩ := hf.f7
  exact ⟨Or.inl ⟨hf.f1, hf.f2, Or.inr (Or.inl ⟨hf.f3, hf.f4, hf.f5⟩)⟩, hf.f6, e, 20120224, he, hf.f8, hlt⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    jointLien := some true,
    dist := some .sequential,
    ownerA := some .surety,
    ownerB := some .surety,
    sameSurety := some true,
    subrogationNoted := some false,
    erasedOn := some 20080829,
    thirdAcquiredOn := some 20120224 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2012Da99341
