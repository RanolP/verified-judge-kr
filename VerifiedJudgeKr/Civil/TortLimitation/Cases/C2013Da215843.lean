import VerifiedJudgeKr.Civil.TortLimitation.Rules

/-!
# 대법원 2014-09-04 선고 2013다215843 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2014-09-04_2013다215843.md` (sha256 `b3948d1c1ab3b22d…`).
문장 대장: `docs/tort766/ledger/2013다215843.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.TortLimitation.Cases.C2013Da215843

namespace I2

/-!
## 쟁점 2013다215843-2 — 보정용

법원의 결론: 시효가 완성되지 않았거나 시효 항변이 받아들여지지 않는다
[s23] 원문: "원고의 피고들에 대한 손해배상청구권은 소멸시효의 완성으로 소멸되었다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: cartel_suit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2011. 9. 9. 제기되었음이 기록상 명백하므로" -/
  f1 : w.claimDate = some 20110909
  /-- [s20] 원문: "피고 신용카드사들의 부당공동행위에 관한 최초의 상고기각 판결은 2009. 3. 26. 피고 롯데카드 주식회사의 상고에 대한 판결이고, 피고 VAN사들의 부당공동행위에 관한 최초의 상고기각 판결은 2009. 8. 27. 피고 주식회사 코밴의 상고에 대한 판결인 사실" -/
  f2 : w.cartelFinalOn = some 20090326 ∨ w.cartelFinalOn = some 20090827
  /-- [s20] 원문: "피고 신용카드사들의 2005. 1. 12.자 합의 및 피고 VAN사들의 2005. 3. 3.자 합의" -/
  f3 : ∃ a, w.actDate = some a ∧ 20050112 ≤ a
  /-- [s14] 원문: "신용카드업자인 피고 11 내지 17" -/
  f4 : w.debtor = .privateParty
  /-- [s14] 원문: "원고와 같은 VAN 대리점들" -/
  f5 : w.creditor = .privateParty

theorem holding (w : World) (hf : Findings w) : ShortInTime w ∧ LongInTime w := by
  obtain ⟨a, ha, hle⟩ := hf.f3
  refine ⟨⟨20110909, hf.f1, ?_⟩, ⟨20110909, hf.f1, ?_⟩⟩
  · rcases hf.f2 with h | h
    · exact not_done_of_unknown (fun e he => .cartelSuit _ h he) (by decide)
    · exact not_done_of_unknown (fun e he => .cartelSuit _ h he) (by decide)
  · refine not_longDone_of_unrealized (n := a) (fun e he => .beforeAct _ ha he) ?_
    rw [longYears_of_private w hf.f4 hf.f5]
    exact le_addYears_of_le hle (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimDate := some 20110909
    cartelFinalOn := some 20090326
    actDate := some 20050112 }

theorem consistent : Findings model := by
  exact ⟨rfl, Or.inl rfl, ⟨20050112, rfl, by decide⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.TortLimitation.Cases.C2013Da215843
