import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 수원지방법원 2010-04-14 선고 2009고합376 (특정경제범죄가중처벌등에관한법률위반(배임)·특정경제범죄가중처벌등에관한법률위반(횡령)·특정경제범죄가중처벌등에관한법률위반(사기)·상법위반·공전자기록등불실기재·불실기재공전자기록등행사·증권거래법위반)

원문: precedent-kr `형사/하급심/수원지방법원_2010-04-14_2009고합376.md` (sha256 `bf639473caf331c0…`).
문장 대장: `docs/agg3/ledger/2009고합376.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2009GoHap376

namespace I1

/-!
## 쟁점 2009고합376-1 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s114] 원문: "형이 가장 무거운 특정경제범죄 가중처벌 등에 관한 법률 위반(배임)죄"

**미증명** (no_facts): 순환: 피고인이 다툰 것은 배임의 고의, 곧 본죄의 성립뿐이고 그 판단이 유죄를 갈랐다. 본죄의 성립(baseCrime)을 말하는 구절은 그 다툰 점에 대한 법원의 평가(s245)뿐이어서 전제로 받지 않았다. 본죄가 성립하면 제1호라는 것은 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제1호" -/
  f1 : w.law = .property
  /-- [m1] 원문: "형법 제355조 제2항" -/
  f2 : w.base = some .breach
  /-- [s54] 원문: "100만 달러는 약 10억 원에서 최대 11억 원 상당으로 평가할 수 있음)를 제외한 금액 상당의 재산상 이익을 취득하게 하고" -/
  f3 : ∃ r : Won, 0 ≤ r ∧ r ≤ 1100000000 ∧ w.acts = [⟨.cash (11000000000 - r), .self, none, none, none⟩]
  /-- [s55] 원문: "동액 상당의 재산상 손해를 가하였다" -/
  f4 : w.exhaustive = true
  /-- [s243] 원문: "이보다 월등히 높은 가격인 200억 원을 매매대금으로 제시하여 계약을 체결하고 계약금 및 선급금으로 110억 원을 지급함으로써" -/
  f5 : w.multi = some false
  /-- [s55] 원문: "공소외 3 주식회사에 대하여 동액 상당의 재산상 손해를 가하였다" -/
  f6 : w.victimsDiffer = some false
  /-- [s174] 원문: "2008. 9. 11." -/
  f7 : w.endedOn = some 20080911
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.citedOldBefore = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.baseCrime → Aggravated w 1 := by
  intro hb
  obtain ⟨r, h0, h1, hacts⟩ := hf.f3
  refine ⟨hb, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 11000000000 - r, ⟨1, 5000000000, 2, 5⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    refine ⟨Or.inl ⟨hf.f5, fun _ h => ?_⟩, Or.inr (Or.inl hf.f5), by simp [countedActs, hacts, sumActs, Gain.value]⟩
    rw [hf.f6] at h; cases h
  · simp only [Applies, hf.f1, hf.f7, hf.f8, hf.f9]
    have h1' : (r : Int) ≤ (1100000000 : Int) := h1
    have h2 : (5000000000 : Int) ≤ 11000000000 - r := by unfold Won at *; omega
    generalize (11000000000 : Int) - r = a at h2
    have hv : lightest .property 20080911 99991231 a = Version.bracket ⟨19901231, [⟨1, 5000000000, 2, 5⟩, ⟨2, 500000000, 1, 3⟩]⟩ a := rfl
    have hw : lightest .property 20080911 20080911 a = Version.bracket ⟨19901231, [⟨1, 5000000000, 2, 5⟩, ⟨2, 500000000, 1, 3⟩]⟩ a := rfl
    rw [hv, hw]
    exact ⟨rfl, by simp [Version.bracket, List.find?, h2]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .breach
    acts := [⟨.cash (11000000000 - 1000000000), .self, none, none, none⟩]
    exhaustive := true
    multi := some false
    victimsDiffer := some false
    endedOn := some 20080911 }

theorem consistent : Findings model := by
  constructor <;> first | rfl | exact ⟨1000000000, by decide, by decide, rfl⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009고합376-2 — 보정용

법원의 결론: 가중처벌 조항에 해당한다
[s106] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호"

**미증명** (no_facts): 7회의 횡령을 하나의 죄로 묶으려면 범의가 단일하고 계속되었다는 판단(singleIntent)이 필요한데, 판결문에 그것을 말하는 구절이 없다. 법원은 이유를 말하지 않고 합계 10억 원에 제2호를 적용했을 뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s106] 원문: "특정경제범죄 가중처벌 등에 관한 법률 제3조 제1항 제2호" -/
  f1 : w.law = .property
  /-- [s68] 원문: "마음대로 소비하여 횡령하였다" -/
  f2 : w.base = some .embezzlement
  /-- [s68] 원문: "총 7회에 걸쳐 같은 방법으로 합계 10억 원을" -/
  f3 : w.acts = [⟨.cash 1000000000, .self, none, none, none⟩]
  /-- [s68] 원문: "합계 10억 원" -/
  f4 : w.exhaustive = true
  /-- [s68] 원문: "총 7회에 걸쳐" -/
  f5 : w.multi = some true
  /-- [s58] 원문: "공소외 2 주식회사의 대표이사로서 위 회사의 영업 및 자금 집행 등을 총괄하는 업무에 종사하여 왔다" -/
  f6 : w.victimsDiffer = some false
  /-- [s68] 원문: "2009. 2. 5.경까지" -/
  f7 : w.endedOn = some 20090205
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.citedOldBefore = none
  /-- [s66] 원문: "2008. 11. 10.경" -/
  f10 : w.startedNotBefore = some 20081101

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s68] 원문: "마음대로 소비하여 횡령하였다" -/
  a1 : w.baseCrime
  /-- [s68] 원문: "같은 방법으로" -/
  a2 : w.sameMethod

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.singleIntent → Aggravated w 2 := by
  intro hs
  refine ⟨ha.a1, by simp [Covered, hf.f1, hf.f2], (by rw [hf.f1]; intro h; cases h), 1000000000, ⟨2, 500000000, 1, 3⟩, ⟨hf.f4, ?_⟩, ?_, rfl⟩
  · simp only [hf.f1]
    refine ⟨Or.inr ⟨hf.f5, Or.inr ⟨hs, ha.a2, Or.inr (Or.inl hf.f6)⟩⟩, Or.inr (Or.inr ⟨20081101, Or.inr hf.f10, ?_⟩), by simp [countedActs, hf.f3, sumActs, Gain.value]⟩
    simp only [coveredFrom, hf.f1, hf.f2]; decide
  · simp only [Applies, hf.f1, hf.f7, hf.f8, hf.f9]
    exact ⟨by decide, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .embezzlement
    acts := [⟨.cash 1000000000, .self, none, none, none⟩]
    exhaustive := true
    multi := some true
    victimsDiffer := some false
    endedOn := some 20090205
    startedNotBefore := some 20081101
    baseCrime := True
    sameMethod := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base0]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.AmountTier.Cases.C2009GoHap376
