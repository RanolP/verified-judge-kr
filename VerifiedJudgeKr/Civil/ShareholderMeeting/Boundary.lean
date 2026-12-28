import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 경계와 반례

규칙의 날짜·숫자 경계와, 판결문이 말하지 않은 사실에서 결론이 나오지 않는다는 것을 확인한다. 판례가 아니다.
-/

namespace VJK.Civil.ShareholderMeeting.Boundary

/-! ## 요일과 기간 -/

example : weekday 20240101 = 0 := by decide  -- 월요일
example : weekday 20221106 = 6 := by decide  -- 일요일
/-- 2월의 기간: 결의일 1. 15. → 3. 15. -/
example : monthsAfter 2 20240115 = 20240315 := by decide
/-- 말일의 결의는 다음 달 1일부터 세므로 4월 말일까지다. -/
example : monthsAfter 2 20230228 = 20230430 := by decide
/-- 해당일이 없으면 그달의 말일(12. 30. → 2. 28., 윤년은 2. 29.). -/
example : monthsAfter 2 20221230 = 20230228 := by decide
example : monthsAfter 2 20231230 = 20240229 := by decide
example : monthsAfter 2 20231115 = 20240115 := by decide
/-- 토요일은 2008. 3. 22.부터 늦춰진다. -/
example : weekendShift 20080315 = 0 ∧ weekendShift 20080322 = 2 ∧ weekendShift 20071222 = 0 := by decide

def suit (f : Date) : World :=
  { World.base with meetingDate := some 20240115, suitFiled := some f, suitKind := some .cancel }

/-- 마지막 날(금요일)에 낸 소는 기간 안이고 다음 날 낸 소는 (공휴일이 아니면) 늦었다. -/
example : Timely (suit 20240315) :=
  ⟨20240115, rfl, Or.inl ⟨20240315, rfl, Or.inl (by decide)⟩⟩
example : FiledLate (suit 20240316) := by
  refine ⟨rfl, 20240115, 20240316, rfl, rfl, ?_⟩
  rintro (h | ⟨e, h, _⟩)
  · exact absurd h (by decide)
  · cases h

/-! ## 소집통지 -/

/-- 3. 24. 총회면 3. 9.까지 발송해야 한다. -/
example : ¬ Within2Weeks 20230309 20230324 ∧ Within2Weeks 20230310 20230324 := by
  unfold Within2Weeks; decide

/-- 13일 여유밖에 없어도 2009. 5. 28. 이후이고 자본금을 모르면 기간 위반이라고 하지 않는다. -/
example : ¬ NoticeLate { World.base with noticeSent := some 20230310, meetingDate := some 20230324 } := by
  rintro ⟨s, m, hs, hm, h⟩
  simp only [World.base, Option.some.injEq] at hs hm h
  subst hs; subst hm
  rcases h with h | ⟨_, h | ⟨c, hc, _⟩⟩
  · exact absurd h (by unfold Within10Days; decide)
  · exact absurd h (by decide)
  · cases hc

/-- 시행일 전날의 총회는 자본금과 관계없이 2주다. -/
example : NoticeLate { World.base with noticeSent := some 20090513, meetingDate := some 20090527 } :=
  ⟨_, _, rfl, rfl, Or.inr ⟨by unfold Within2Weeks; decide, Or.inl (by decide)⟩⟩

/-! ## 정족수: 1996. 10. 1. 전과 뒤 -/

/-- 총수 100, 출석 40, 찬성 30: 전에는 과반수 출석이 없어 미달, 뒤에는 충족. -/
example : ¬ Meets 19960930 .ordinary 100 40 30 ∧ Meets 19961001 .ordinary 100 40 30 := by decide
/-- 출석의 절반은 과반수가 아니고, 총수의 정확히 4분의 1은 된다. -/
example : ¬ Meets 20200101 .ordinary 100 60 30 ∧ Meets 20200101 .ordinary 100 49 25 ∧
    ¬ Meets 20200101 .ordinary 100 40 24 := by decide
/-- 특별결의: 출석의 정확히 3분의 2, 총수의 3분의 1 이상. -/
example : Meets 20200101 .special 90 45 30 ∧ ¬ Meets 20200101 .special 91 45 30 ∧
    ¬ Meets 20200101 .special 60 45 29 := by decide

/-- 의결권 없는 주식의 수를 모르면 정족수 미달이라고 하지 않는다. -/
example : ¬ QuorumFail { World.base with
    meetingDate := some 20200101
    matter := some .accounts
    total := some 100
    present := some 30
    votesFor := some 20 } := by
  rintro (⟨_, _, _, _, _, _, _, _, _, h, _⟩ | ⟨h, _⟩) <;> cases h

/-! ## 상호주 -/

def cross (h : Nat) (d : Date) : World :=
  { World.base with crossHolder := some .company, crossHeld := some h, crossTotal := some 100, meetingDate := some d }

/-- 정확히 10분의 1은 넘은 것이 아니다. 1984. 9. 1. 전에는 제한이 없다. -/
example : CrossHeld (cross 11 19840901) :=
  ⟨Or.inl rfl, ⟨11, 100, rfl, rfl, by decide⟩, ⟨_, rfl, by decide⟩⟩
example : ¬ CrossHeld (cross 10 19840901) := by
  rintro ⟨_, ⟨h, t, hh, ht, hlt⟩, _⟩
  simp only [cross, Option.some.injEq] at hh ht
  omega
example : ¬ CrossHeld (cross 11 19840831) := by
  rintro ⟨_, _, ⟨d, hd, h⟩⟩
  simp only [cross, Option.some.injEq] at hd
  subst hd; exact absurd h (by decide)

/-! ## 소수주주 -/

/-- 100분의 3은 1998. 12. 28.부터. 청구일을 모르면 서지 않는다. -/
example : MinorityShare { World.base with holding := some 3, total := some 100, claimDate := some 19981228 } :=
  ⟨3, 100, rfl, rfl, by decide, Or.inr ⟨by decide, _, rfl, by decide⟩⟩
example : ¬ MinorityShare { World.base with holding := some 3, total := some 100, claimDate := some 19981227 } := by
  rintro ⟨h, t, hh, ht, _, h5 | ⟨_, d, hd, hle⟩⟩
  · simp only [Option.some.injEq] at hh ht; omega
  · simp only [Option.some.injEq] at hd; subst hd; exact absurd hle (by decide)

/-! ## 말하지 않은 사실 -/

/-- 아무 사실도 없으면 하자도, 치유도, 보수의 부정도, 배상책임의 부정도 나오지 않는다. -/
example : ¬ CancelGround World.base ∧ ¬ NonexistGround World.base ∧ ¬ Cured World.base ∧
    ¬ PayBarred World.base ∧ ¬ NoRemovalDamages World.base ∧ ¬ StandingBad World.base ∧
    ¬ ConveneRefused World.base ∧ ¬ VoteBlocked World.base := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [CancelGround, ConveningDefect, NoticeLate, VotingDefect, QuorumFail, NonexistGround, Cured, SoleOwner, PayBarred,
      Covered, NoRemovalDamages, JustCause, StandingBad, ConveneRefused, VoteBlocked, VoteBarred, CrossHeld,
      SpecialInterest, OverAuditorCap, World.base]

/-- 정관·총회 결의의 근거가 없다는 것만으로는 막히지 않는다: 1인 주주가 승인한 세계가 반례다. -/
example : ∃ w : World, Covered w ∧ NoStatutoryBasis w ∧ ¬ PayBarred w :=
  ⟨{ World.base with
      office := some .director
      payForOffice := True
      charterPay := some .absent
      meetingPay := some .absent
      soleShareholder := some true
      soleApproved := some true },
    ⟨Or.inl rfl, trivial⟩, ⟨Or.inl rfl, Or.inl rfl⟩, by rintro ⟨_, _, h | h⟩ <;> cases h⟩

/-- 총회를 열지 않았어도 1인회사면 부존재가 아닐 수 있다. -/
example : ∃ w : World, NonexistGround w ∧ ¬ Nonexistent w :=
  ⟨{ World.base with held := some false, soleShareholder := some true, soleDecided := some true },
    Or.inl rfl, fun h => h.2.2 ⟨rfl, rfl⟩⟩

/-! ## 명의를 빌린 1인회사와 2015다248342 전원합의체 -/

/-- 총회를 열지 않고 1인 주주의 의사로 의사록을 만든 회사. `r`은 주주명부에도 그 한 사람뿐인지, `d`는 결의일. -/
def sole (r : Option Bool) (d : Date) : World :=
  { World.base with
    held := some false
    soleShareholder := some true
    soleDecided := some true
    registeredSole := r
    meetingDate := some d }

/-- 고치기 전의 `Cured`. -/
def OldCured (w : World) : Prop :=
  w.allAgreed = some true ∨ (w.soleShareholder = some true ∧ w.soleDecided = some true)

/-- 반례: 명의를 빌린 1인회사의 2017. 3. 23. 결의. 고치기 전에는 치유된다고 했다. 이제는 치유된다고도, 부존재라고도 하지 않는다. -/
example : OldCured (sole (some false) 20170323) ∧ ¬ Cured (sole (some false) 20170323) ∧
    ¬ Uncured (sole (some false) 20170323) ∧ ¬ Nonexistent (sole (some false) 20170323) := by
  simp [OldCured, Cured, SoleOwner, Uncured, Nonexistent, sole, World.base]
/-- 주주명부의 기재를 모르는 때도 같다. -/
example : OldCured (sole none 20170323) ∧ ¬ Cured (sole none 20170323) ∧ ¬ Uncured (sole none 20170323) := by
  simp [OldCured, Cured, SoleOwner, Uncured, sole, World.base]
/-- 전날의 결의이거나 주주명부에도 한 사람뿐이면 치유된다. -/
example : Cured (sole (some false) 20170322) ∧ Cured (sole (some true) 20170323) := by
  simp [Cured, SoleOwner, sole, World.base]
/-- 명의를 빌린 1인 주주의 보수 승인도 그날 이후면 근거가 있다고 하지 않는다. -/
example : let w := { World.base with
      soleShareholder := some true
      registeredSole := some false
      soleApproved := some true
      meetingDate := some 20170323 }
    ¬ PayFixed w ∧ ¬ PayBarred w := by
  simp [PayFixed, PayBarred, SetBy, SoleOwner, World.base]

/-- 산회된 뒤 일부 주주만 모여 한 결의(92다28235)처럼 `held`를 적지 못하면, 전원출석도 1인회사도 아니라는 것만으로는 부존재가 나오지 않는다. -/
example : let w := { World.base with allAgreed := some false, soleShareholder := some false }
    Uncured w ∧ ¬ Nonexistent w := by
  simp [Uncured, Nonexistent, NonexistGround, World.base]

/-! ## 소의 종류와 보수의 한도 -/

/-- 채권자가 낸 것이 부존재확인의 소이면 제소권자의 제한에 걸리지 않는다. -/
example : ¬ StandingBad { World.base with plaintiff := some .creditor, suitKind := some .declare } := by
  rintro ⟨h, _⟩; cases h

/-- 총회가 한도만 정했을 때: 이사회가 나누면 근거가 있고, 대표이사가 정하면 없다. 누가 정했는지 모르면 어느 쪽도 아니다. -/
example (a : Option Allocator) : let w := { World.base with meetingPay := some .cap, allocator := a }
    (PayFixed w ↔ a = some .board) ∧ (NotSetBy w w.meetingPay ↔ a = some .notBoard) := by
  simp [PayFixed, SetBy, NotSetBy, World.base]

/-- 자회사의 경계: 100분의 50은 넘어야 하고, 2001. 7. 24. 전에는 100분의 40을 넘으면 된다. -/
example : ¬ Subsidiary { World.base with parentShare := some (50, 100), meetingDate := some 20010724 } ∧
    Subsidiary { World.base with parentShare := some (41, 100), meetingDate := some 20010723 } := by
  constructor
  · rintro (h | ⟨p, q, h, h'⟩)
    · exact h
    · simp only [Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      rcases h' with h' | ⟨_, d, hd, h'⟩
      · omega
      · simp only [Option.some.injEq] at hd; subst hd; exact absurd h' (by decide)
  · exact Or.inr ⟨41, 100, rfl, Or.inr ⟨by decide, _, rfl, by decide⟩⟩

end VJK.Civil.ShareholderMeeting.Boundary
