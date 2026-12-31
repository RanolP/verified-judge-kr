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
      SpecialInterest, OverAuditorCap, ActingDefect, ProxyRefusal, PoolOverLimited, PoolClauseVoid, NoTermSet, World.base]

/-- 정관·총회 결의의 근거가 없다는 것만으로는 막히지 않는다: 1인 주주가 승인한 세계가 반례다. -/
example : ∃ w : World, Covered w ∧ NoStatutoryBasis w ∧ ¬ PayBarred w :=
  ⟨{ World.base with
      office := some .director
      payForOffice := True
      charterPay := some .absent
      meetingPay := some .absent
      soleShareholder := some true
      soleApproved := some true },
    ⟨Or.inl rfl, Or.inl trivial⟩, ⟨Or.inl rfl, Or.inl rfl⟩, by rintro ⟨_, _, ⟨h, _⟩ | h⟩ <;> cases h⟩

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

/-! ## 2027-01에 더한 규칙: 요건 하나가 빠지면 서지 않고, 반대 결론과 함께 서지 않는다 -/

/-- 아무 사실도 없으면 새 규칙은 하나도 서지 않는다. -/
example : ¬ ClaimFails World.base ∧ ¬ RegisterStanding World.base ∧ ¬ OmissionHarmless World.base ∧ ¬ MajorHolderOmitted World.base ∧
    ¬ NoTrace World.base ∧ ¬ Reconfirmed World.base ∧ ¬ NoOfficeLeft World.base ∧ ¬ LiquidatorInterest World.base ∧
    ¬ RemovedMaySue World.base ∧ ¬ StrayMeeting World.base ∧ ¬ NoHolderMeeting World.base ∧ ¬ Continuation World.base ∧
    ¬ ChairReplaced World.base ∧ ¬ ActingDefect World.base ∧ ¬ ClassVoteOutside World.base ∧
    ¬ HoldoverRemoval World.base := by
  simp [ClaimFails, RegisterStanding, OmissionHarmless, Unregistered, MajorHolderOmitted, HolderStands, NoTrace, Reconfirmed, NoOfficeLeft,
    LiquidatorInterest, RemovedMaySue, StrayMeeting, NoHolderMeeting, Continuation, ChairReplaced, ActingDefect, ClassVoteOutside,
    HoldoverRemoval, World.base]
example : ¬ ProxyRefusal World.base ∧ ¬ ProxyPaperLacking World.base ∧ ¬ ProxyNotAcquisition World.base ∧ ¬ RightsKept World.base ∧
    ¬ EnjoinedQuorum World.base ∧ ¬ PoolClauseVoid World.base ∧ ¬ PoolOverLimited World.base ∧ ¬ RegisterMinority World.base ∧
    ¬ EitherRoute World.base ∧ ¬ AgendaBarred World.base ∧ ¬ PayFloor World.base ∧
    ∀ b, ¬ BenefitRejected World.base b := by
  simp [ProxyRefusal, ProxyPaperLacking, ProxyNotAcquisition, RightsKept, EnjoinedQuorum, PoolClauseVoid, PoolOverLimited,
    RegisterMinority, EitherRoute, SecuritiesRoute, MinorityShare, AgendaBarred, PayFloor, BenefitRejected, World.base]

/-- 내세운 지위 가운데 하나라도 규칙이 물리치지 못하면 소의 이익이 없다고 하지 않는다(채권자가 영향을 주장한 경우). -/
example : ¬ ClaimFails { World.base with
    claimsAs := some [.shareholder, .creditor], transferee := some true, entry := some .notListed, effectPleaded := some true } := by
  rintro ⟨l, hl, _, h⟩
  cases hl
  have := h .creditor (by simp)
  simp [CapacityFails] at this
/-- 회사에서 인수한 사람은 명의개서가 없다는 이유로 물리치지 않는다. -/
example : ¬ Unregistered { World.base with transferee := some false, entry := some .notListed } := by
  simp [Unregistered, World.base]
/-- 주권을 받았는지 모르면 주주가 아니라고 하지 않는다. -/
example : ¬ NoCert { World.base with certIssued := some true } := by simp [NoCert, World.base]
/-- 주주명부로 적격이 있다는 결론과 명의개서가 없다는 결론은 함께 서지 않는다. -/
example (w : World) (h : RegisterStanding w) : ¬ Unregistered w := by
  rintro ⟨_, h'⟩; rw [h.1] at h'; cases h'
/-- 인수인으로서 주주권을 행사할 사람에게 통지하지 않은 것은 하자 없는 누락이 아니다. -/
example (w : World) (h : HolderStands w) : ¬ OmissionHarmless w := by
  rintro ⟨_, ⟨h', _⟩, _⟩; rw [h.1] at h'; cases h'
/-- 빠뜨린 주주가 100분의 68에 못 미치면(67%) 서지 않는다. -/
example : ¬ MajorHolderOmitted { World.base with
    transferee := some false, priorRegistered := some true, renamedUnproven := some true, unnotified := some true
    holderShares := some 67, total := some 100 } := by
  rintro ⟨_, _, h, t, hh, ht, _, hle⟩
  simp only [Option.some.injEq] at hh ht
  omega
/-- 새 결의에 하자가 있으면 앞 결의를 다툴 이익이 없다고 하지 않는다. -/
example : ¬ Reconfirmed { World.base with ratified := some true, ratifyDefective := True } := by simp [Reconfirmed, World.base]
/-- 청산인이 될 길이 있는 해산과 없는 해산은 함께 서지 않는다. 법원이 청산인을 선임했다는 사실이 없으면 이익이 없다고 하지 않는다. -/
example (w : World) (h : NoOfficeLeft w) : ¬ LiquidatorInterest w := by
  rintro ⟨_, _, h', _⟩; rw [h.2.2.1] at h'; cases h'
example : ¬ NoOfficeLeft { World.base with
    suitKind := some .declare, matter := some .directorElection, dissolvedBy := some .court } := by
  simp [NoOfficeLeft, World.base]
/-- 취소의 소에는 외관이 없다는 규칙을 쓰지 않는다. -/
example : ¬ NoTrace { World.base with suitKind := some .cancel, trace := some false } := by simp [NoTrace]
/-- 규칙이 모르는 이익은 물리치지 않는다. -/
example (w : World) : ¬ BenefitRejected w .other := by rintro ⟨_, _, h⟩; cases h

/-- 새 소집절차나 연기 결의가 있었으면 따로 모인 회합이 아니다. 앞 회의에서 이미 의결한 안건이면 계속회가 아니다. -/
example : ¬ StrayMeeting { World.base with heldAsNoticed := some false, reconvened := some true, allAgreed := some false } := by
  simp [StrayMeeting]
example : ¬ Continuation { World.base with
    continued := some true, sameAgenda := some true, votedEarlier := some true, gapReasonable := True } := by simp [Continuation]
/-- 법원의 허가가 있거나 안건이 결산 승인이면 직무대행자의 소집에 이 하자가 없다. -/
example : ¬ ActingDefect { World.base with
      convenedByActing := some true, courtLeave := some true, matter := some .directorElection } ∧
    ¬ ActingDefect { World.base with convenedByActing := some true, courtLeave := some false, matter := some .accounts } := by
  simp [ActingDefect]
/-- 임기 중의 이사를 해임한 결의에는 퇴임이사의 규칙이 서지 않는다. -/
example : ¬ HoldoverRemoval { World.base with matter := some .directorRemoval, beforeTermEnd := some true, holdover := some true } := by
  simp [HoldoverRemoval]

/-- 위임장 원본의 거부와 원본이 없다는 것은 함께 서지 않는다. -/
example (w : World) (h : ProxyRefusal w) : ¬ ProxyPaperLacking w := by
  rintro (h' | h') <;> rw [h.1] at h' <;> cases h'
/-- 본안에서 졌다는 확정판결이 없으면 가처분을 어긴 표를 세지 않는다. -/
example : ¬ EnjoinedQuorum { World.base with
    meetingDate := some 20200101, matter := some .directorElection, total := some 100, present := some 100, castFor := some 60 } := by
  rintro ⟨h, _⟩; cases h
/-- 2000. 1. 20.의 결의, 최대주주의 의결권에는 합산조항이 무효라고 하지 않는다. -/
def pool (l : Bool) (d : Date) : World :=
  { World.base with matter := some .auditorElection, charterPools := some true, largest := some l, meetingDate := some d }
example : PoolClauseVoid (pool false 20000121) := ⟨rfl, rfl, rfl, _, rfl, by decide⟩
example : ¬ PoolClauseVoid (pool false 20000120) ∧ ¬ PoolClauseVoid (pool true 20000121) := by
  constructor
  · rintro ⟨_, _, _, d, hd, h⟩
    simp only [pool, Option.some.injEq] at hd
    subst hd; exact absurd h (by decide)
  · rintro ⟨_, _, h, _⟩; cases h
/-- 주주별 한도: 2009다51820의 제1심이 적은 아홉 사람의 주식으로 세면 886,578주다. 혼자 가진 주주를 3%로 제한한 것은 넘치게 제한한 것이 아니다. -/
example : cappedSum 10079660 [428584, 622950, 60648, 153260, 14198, 14247, 21988, 17449, 10] = 886578 := by decide
example : ¬ (302389 < cappedSum 10079660 [428584]) := by decide

/-- 증권거래법의 보유기간을 못 갖췄어도 제366조의 지분이 있으면 서고, 지분이 없으면 어느 길도 서지 않는다. -/
example (w : World) (h : ¬ MinorityShare w) : ¬ EitherRoute w := by
  rintro (h' | ⟨h', _⟩) <;> exact h h'
/-- 정관이 대표이사의 선임을 총회에 맡겼으면 목적사항이 될 수 없다고 하지 않는다(제389조 제1항 단서). -/
example : ¬ AgendaBarred { World.base with agendaRep := some true, charterGivesRep := some true } := by simp [AgendaBarred]

/-- 하한을 정한 정관이면 보수의 근거가 없다는 결론은 서지 않는다. 총회에 맡기기만 한 정관(blanket)이면 하한의 규칙이 서지 않는다. -/
example (w : World) (h : PayFloor w) : ¬ PayBarred w := by
  rintro ⟨_, ⟨hc, _⟩, _⟩
  rcases hc with hc | hc | ⟨hc, _⟩ <;> rw [h.2] at hc <;> cases hc
example : ¬ PayFloor { World.base with office := some .director, charterPay := some .blanket } := by simp [PayFloor]

/-! ## 2027-01 강도 점검: 드러낸 예외와 고친 요건 -/

/-- "특별한 사정"이 있으면 전원출석·1인회사의 치유, 납입가장, 1인회사가 아닌 회사의 보수, 팩스 위임장, 통지하지 않은 안건의 규칙이 서지 않는다. -/
example (w : World) (h : w.special) : ¬ Cured w ∧ ¬ RightsKept w ∧ ¬ ProxyPaperLacking w ∧ ¬ ProxyRefusal w ∧ ¬ ActingDefect w := by
  simp [Cured, RightsKept, ProxyPaperLacking, ProxyRefusal, ActingDefect, h]
example : ¬ Misconduct { World.base with act := some .shamPayment, special := True } := by simp [Misconduct, World.base]
example : ¬ PayBarred { World.base with
    office := some .director, paidAs := some .salary, charterPay := some .absent, meetingPay := some .absent
    soleShareholder := some false, special := True } := by simp [PayBarred, World.base]
example : ¬ CancelGround { World.base with agendaNotified := some false, special := True } := by
  simp [CancelGround, ConveningDefect, NoticeLate, VotingDefect, QuorumFail, ActingDefect, ProxyRefusal, PoolOverLimited, PoolClauseVoid, World.base]

/-- 정관이 "임기는 3년으로 한다"고 했거나, 선임할 때 임기를 정했는지 모르면 임기를 정하지 않았다고 하지 않는다. -/
example : ¬ NoTermSet { World.base with termAtElection := some false, termClause := some .years } ∧
    ¬ NoTermSet { World.base with termClause := some .notOver } := by simp [NoTermSet, World.base]

/-- 명의개서를 거절당했다고 인정되었거나 그 점을 모르면 주주의 지위를 물리치지 않는다. -/
example (r : Option Bool) (hr : r ≠ some false) : ¬ ClaimFails { World.base with
    claimsAs := some [.shareholder], transferee := some true, entry := some .notListed, renameRefused := True, refusalShown := r } := by
  rintro ⟨l, hl, _, h⟩
  cases hl
  have := h .shareholder (by simp)
  simp [CapacityFails, RefusalExcluded, NoCert, World.base] at this
  exact hr this.2

/-- 후임 선임의 하자가 드러났는지 모르고 하자가 있으면 이익이 없다고 하지 않는다. -/
example : ¬ NoInterest { World.base with officersLeft := some true, successorsElected := some true, successorDefective := True } := by
  simp [NoInterest, World.base]

/-- 주주들이 의사진행을 방해했다고 인정되었으면 임시의장의 규칙이 서지 않는다. -/
example : ¬ ChairReplaced { World.base with chairLeft := some true, remainingContinued := some true, obstructed := some true } := by
  simp [ChairReplaced]

/-- 정관이 총수의 전부를 넘는 출석(1/1 초과)을 요구하면 전원이 나와도 차지 않고, 전원이 나왔는지 모르면 찼다고 하지 않는다. -/
example : ¬ CharterQuorumMet { World.base with allAttended := some true, charterAttend := some (1, 1) } := by
  rintro ⟨_, a, b, h, h'⟩
  cases h
  exact absurd (h' 1 (by decide)) (by decide)
example : ¬ CharterQuorumMet { World.base with charterAttend := some (1, 2) } := by rintro ⟨h, _⟩; cases h

/-- 빠뜨린 대주주가 총회에 나왔으면 부존재라고 하지 않는다. -/
example (w : World) (h : w.holderAttended = some true) : ¬ HolderOmittedNonexistent w := by
  rintro ⟨_, h', _⟩; rw [h] at h'; cases h'

/-- 경미한 하자의 규칙은 소집권한이 없는 사람의 소집, 대부분에 대한 통지 누락, 절반 이하의 출석에는 서지 않고, 부존재사유와 함께 서지 않는다. -/
example (w : World) (h : MinorDefectOnly w) : ¬ NonexistGround w := by
  obtain ⟨hc, hh, hn, _⟩ := h
  rcases hc with hc | hc <;> simp [NonexistGround, hc, hh, hn]
example : ¬ MinorDefectOnly { World.base with
    convenor := some .authorized, held := some true, noticeScope := some .someOmitted, total := some 100, present := some 50, votesFor := some 50 } := by
  rintro ⟨_, _, _, t, p, ht, hp, _, h⟩
  cases ht; cases hp
  exact absurd h (by decide)

/-- 의원면직처럼 총회 결의로 해임한 것이 아니면 제385조 제1항 단서의 책임이 없다. -/
example (w : World) (h : w.removedByMeeting = some false) : ¬ RemovalDamages w := by
  rintro ⟨⟨h', _⟩, _⟩; rw [h] at h'; cases h'

end VJK.Civil.ShareholderMeeting.Boundary
