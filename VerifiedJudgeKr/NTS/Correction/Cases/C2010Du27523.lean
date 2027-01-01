import VerifiedJudgeKr.NTS.Correction.Rules

/-!
# 대법원 2012-03-22 선고 2010두27523 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-03-22_2010두27523.md` (sha256 `095aa4f51f3e3ba8…`).
문장 대장: `docs/nts22/ledger/2010두27523.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Correction.Cases.C2010Du27523

namespace I1

/-!
## 쟁점 2010두27523-1 — 보정용

법원의 결론: 납세자의 주장을 받아들인다
[s23] 원문: "원심의 이러한 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: reorg_cause, statutory_due, unfiled_extinguished
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "2003년 제2기분, 2004년 제2기분 및 2005년 제1기분 각 부가가치세" -/
  f1 : w.tax = some .vat
  /-- [s22] 원문: "2003년 제2기분, 2004년 제2기분 및 2005년 제1기분" -/
  f2 : w.vatPeriods = [(2003, 2), (2004, 2), (2005, 1)]
  /-- [s22] 원문: "회생절차개시결정일인 2007. 1. 9." -/
  f3 : w.reorgStartedOn = some 20070109
  /-- [s22] 원문: "피고들이 회생절차에서 이를 회생채권으로 신고하지 아니하여" -/
  f4 : w.claimReported = some false
  /-- [s21] 원문: "2008. 3. 5. 회생절차종결결정" -/
  f5 : w.reorgClosedOn = some 20080305
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.goodFaithRaised = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.unawareRaised = none

theorem holding (w : World) (hf : Findings w) : ClaimExtinguished w := by
  exact ⟨PrePetitionClaim.vat 20070109 hf.f1 hf.f3 (by rw [hf.f2]; decide) (by rw [hf.f2]; decide),
    hf.f4, Or.inr ⟨20080305, hf.f5⟩,
    fun h => by simp [hf.f6] at h, fun h => by simp [hf.f7] at h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := some .vat
    vatPeriods := [(2003, 2), (2004, 2), (2005, 1)]
    reorgStartedOn := some 20070109
    claimReported := some false
    reorgClosedOn := some 20080305
    goodFaithRaised := none }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Correction.Cases.C2010Du27523
