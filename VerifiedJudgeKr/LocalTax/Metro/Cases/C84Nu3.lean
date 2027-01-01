import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1984-05-29 선고 84누3 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-05-29_84누3.md` (sha256 `5c6be07776256695…`).
문장 대장: `docs/metro13/ledger/84누3.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C84Nu3

namespace I1

/-!
## 쟁점 84누3-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s10] 원문: "지방세법 제138조 제1항 제3호에 따라 중과세대상이 되는 부동산취득등기에 해당된다고 할 것이다."

이 판결이 스스로 세운 법리로 증명함: staff_housing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (15개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [m2] 원문: "지방세법시행령(1981.12.31 대통령령 제10663호) 제102조 제2항" -/
  f3 : w.decreeAsOf = some 10663
  /-- [s10] 원문: "지방세법 제138조 제1항 제3호에 따라 중과세대상이 되는 부동산취득등기" -/
  f4 : w.basis = .metroCorp
  /-- [s10] 원문: "지방세법 제138조 제1항 제3호에 따라 중과세대상이 되는 부동산취득등기" -/
  f5 : w.tax = .registration
  /-- [s9] 원문: "원고는 1982.3.8 부산직할시 부산진구 부전동 191의 6에 원고 회사 서면지점을 설치하고" -/
  f6 : w.eventKind = .branch
  /-- [s9] 원문: "원고는 1982.3.8 부산직할시 부산진구 부전동 191의 6에 원고 회사 서면지점을 설치하고" -/
  f7 : w.eventDate = some 19820308
  /-- [s9] 원문: "원고는 1982.3.8 부산직할시 부산진구 부전동 191의 6에 원고 회사 서면지점을 설치하고" -/
  f8 : w.eventPlace = some .busan
  /-- [s9] 원문: "부산직할시 남구 남천동 148의 4및 같은곳 148의 9 지상 삼익아파트 205동 707호" -/
  f9 : w.propPlace = some .busan
  /-- [s9] 원문: "그 지점 설치 이전인 같은해 2.20 위 지점의 지점장 사택용으로" -/
  f10 : w.acqDate = some 19820220
  /-- [s9] 원문: "각 매수하여 각 그 날짜로 소유권이전등기를 마쳤다" -/
  f11 : w.regDate = some 19820220
  /-- [s9] 원문: "위 지점의 지점장 사택용으로" -/
  f12 : w.usePurpose = some .staffHousing
  /-- [s9] 원문: "부산직할시 부산진구 부전동 191의 6에 원고 회사 서면지점을 설치하고" -/
  f13 : w.officeFacts = some .opened
  /-- [판결문 전체] 해당 표기가 없다. -/
  f14 : w.branchIsMovedHq = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f15 : w.branchMoved = none

theorem holding (w : World) (hf : Findings w) : Heavy w := by
  have ht : taxDate w = some 19820220 := by simp [taxDate, hf.f5, hf.f11]
  have hnew : ¬ NewRegime w := by
    rintro ⟨_, h⟩
    rw [hf.f5] at h
    cases h
  have hb : InMetro w .busan := ⟨hnew, Or.inr ⟨19820220, ht, by decide⟩⟩
  have hr : BeforeOfficeRule w := by
    refine ⟨Or.inr ⟨19820220, ht, by decide⟩, fun e he => ?_⟩
    rw [hf.f7] at he
    cases he
    decide
  simp only [Heavy, hf.f4]
  refine ⟨?_, ⟨.busan, hf.f9, hb, ?_⟩, ?_⟩
  · simp only [TriggerMet, hf.f6]
    exact ⟨⟨.busan, hf.f8, hb⟩, ⟨by simp [hf.f13, hr], Or.inr (Or.inr hr)⟩, by simp [MovedHqNotBranch, hf.f14], by simp [MovedBranchNotNew, hf.f15]⟩
  · intro h
    have h1 := h.1
    rw [hf.f6] at h1
    cases h1
  · exact Or.inr ⟨⟨19820308, 19820220, hf.f7, hf.f10, by decide⟩, Or.inr (Or.inr (Or.inr ⟨⟨hf.f4, hf.f5⟩, Or.inr ⟨⟨19820220, ht, by decide⟩, ⟨19820308, hf.f7, by decide⟩⟩, by simp [hf.f12, UseQualifies]⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeAsOf := some 10663
    eventKind := .branch
    eventDate := some 19820308
    eventPlace := some .busan
    propPlace := some .busan
    acqDate := some 19820220
    regDate := some 19820220
    usePurpose := some .staffHousing
    officeFacts := some .opened }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C84Nu3
