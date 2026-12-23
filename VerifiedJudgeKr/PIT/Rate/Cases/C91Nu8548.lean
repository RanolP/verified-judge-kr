import VerifiedJudgeKr.PIT.Rate.Rules

/-!
# 대법원 1992-03-10 선고 91누8548 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-03-10_91누8548.md` (sha256 `502c1c7fcfad0aea…`).
문장 대장: `docs/pit104/ledger/91누8548.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Rate.Cases.C91Nu8548

namespace I2

/-!
## 쟁점 91누8548-2 — hold-out(사후 검증)

법원의 결론: 처분이 적용한 세율 구분을 적용할 수 없다(위법)
[s10] 원문: "피고의 이 사건 처분을 적법하다고 본 것은 소득세법 제70조 제6항, 국세기본법 제4조에 대한 법리를 오해한 때문이다"

이 판결이 스스로 세운 법리로 증명함: first_day_counted
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고의 이 사건 부동산의 자산보유기간이 2년 미만임을 전제로 원고의 자산양도차익예정신고를 경정한 피고의 이 사건 처분" -/
  f1 : w.applied = .shortTerm .under2y
  /-- [s7] 원문: "원심이 이 사건 부동산의 취득시기를 1987.5.27.로" -/
  f2 : w.acqDate = some 19870527
  /-- [s10] 원문: "이 사건 부동산의 취득시기 및 양도시기를 1987.5.27. 과 1989.5.26.로 각 인정" -/
  f3 : w.transferDate = some 19890526
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.decedentAcq = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.donorAcq = none

theorem holding (w : World) (hf : Findings w) : ¬ Applies w := by
  rw [applies_shortTerm hf.f1]
  intro h
  have hs : holdStart w 19890526 = some 19870527 := by simp [holdStart, hf.f4, hf.f5, hf.f2]
  have hb := shortTerm_dates hf.f3 hs h
  simp [BandMet, HeldUnder, nextDay, daysIn] at hb

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    applied := .shortTerm .under2y
    acqDate := some 19870527
    transferDate := some 19890526 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Rate.Cases.C91Nu8548
