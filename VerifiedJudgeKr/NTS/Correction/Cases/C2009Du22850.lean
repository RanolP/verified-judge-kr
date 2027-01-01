import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2011-09-29 선고 2009두22850 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-09-29_2009두22850.md` (sha256 `f59c37a0338cafd4…`).
문장 대장: `docs/nts22/ledger/2009두22850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2009Du22850

namespace I1

/-!
## 쟁점 2009두22850-1 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s11] 원문: "확정신고기한 전에 한 이 사건 납세고지가 적법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: prelim_collect
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "2008. 1. 31. 피고 강남세무서장에게" -/
  f1 : w.preliminaryReturnOn = some 20080131
  /-- [s11] 원문: "원고가 예정신고납부세액을 그 납부기한인 예정신고기한까지 납부하지 아니함에 따라" -/
  f2 : w.unpaidByPreliminaryDue = some true
  /-- [s15] 원문: "양도소득과세표준과 산출세액은 예정신고 내용과 동일하게" -/
  f3 : w.tax = some .capitalGains
  /-- [s11] 원문: "그 징수를 위하여 확정신고기한 전에 한 이 사건 납세고지" -/
  f4 : w.collectedBeforeFinalDue = some true

theorem holding (w : World) (hf : Findings w) : PreliminaryCollectible w := by
  exact ⟨hf.f3, ⟨20080131, hf.f1⟩, hf.f2, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    preliminaryReturnOn := some 20080131
    unpaidByPreliminaryDue := some true
    tax := some .capitalGains
    collectedBeforeFinalDue := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009두22850-2 — 보정용

법원의 결론: 납세자의 주장을 배척한다
[s16] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: prelim_survives
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "과세표준을 345,200,000원" -/
  f1 : w.preliminaryBase = some 345200000
  /-- [s15] 원문: "산출세액을 112,572,000원" -/
  f2 : w.preliminaryTax = some 112572000
  /-- [s15] 원문: "양도소득과세표준과 산출세액은 예정신고 내용과 동일하게 하면서" -/
  f3 : w.finalBase = some 345200000
  /-- [s15] 원문: "양도소득과세표준과 산출세액은 예정신고 내용과 동일하게 하면서" -/
  f4 : w.finalTax = some 112572000
  /-- [s15] 원문: "양도소득과세표준과 산출세액은 예정신고 내용과 동일하게" -/
  f5 : w.tax = some .capitalGains
  /-- [s11] 원문: "그 징수를 위하여 확정신고기한 전에 한 이 사건 납세고지" -/
  f6 : w.collectedBeforeFinalDue = some true

theorem holding (w : World) (hf : Findings w) : PreliminarySurvives w := by
  exact ⟨hf.f5, hf.f6, 345200000, 112572000, hf.f1, hf.f3, hf.f2, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    preliminaryBase := some 345200000
    preliminaryTax := some 112572000
    finalBase := some 345200000
    finalTax := some 112572000
    tax := some .capitalGains
    collectedBeforeFinalDue := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Correction.Cases.C2009Du22850
