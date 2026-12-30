import VerifiedJudgeKr.Design.Rules

/-!
# 디자인 규칙의 시험: 날짜 경계와 반례

판결에서 온 것이 아니라 규칙이 뜻대로 움직이는지 보는 꾸민 사실이다.
-/

namespace VJK.Design.Tests

/-! ## 기간 계산 -/

example : monthsAfter 20140703 6 = 20150103 := by decide
/-- 초일 불산입: 12개월 기간의 말일은 이듬해 같은 날이다. -/
example : monthsAfter 20181023 12 = 20191023 := by decide
/-- 그 날이 없으면 월말이다. -/
example : monthsAfter 20130830 6 = 20140228 := by decide
example : monthsAfter 20150830 6 = 20160229 := by decide
/-- 월말에 공지되었으면 다음 달 초하루부터 세므로 월말에 끝난다. -/
example : monthsAfter 20130228 6 = 20130831 := by decide
example : monthsAfter 20131231 12 = 20141231 := by decide
/-- 윤년. -/
example : leap 1900 = false ∧ leap 2000 = true ∧ leap 2024 = true := by decide

/-! ## 예외 기간: 6개월 → 12개월 (2017. 9. 22. 출원부터) -/

/-- 권리자가 스스로 공개하고 출원 때 절차를 밟은 세계. -/
def graceW (disclosed filed : Date) : World :=
  { World.base with
    filed := some filed, graceInvoked := some true, ownDesign := some true, firstDisclosed := some disclosed
    statedAtFiling := some true, proofIn30 := some true, claimedThis := some true }

theorem grace_iff (d f : Date) (hf : 20050701 ≤ f) :
    GraceApplies (graceW d f) ↔ d ≤ f ∧ f ≤ monthsAfter d (graceMonths f) := by
  have h1 : 19740101 ≤ f := Nat.le_trans (by decide) hf
  constructor
  · rintro ⟨_, _, _, _, ⟨f', d', hf', hd', hle, hp⟩, _⟩
    simp only [graceW, Option.some.injEq] at hf' hd'
    subst hf'; subst hd'
    exact ⟨hle, hp.1.resolve_right (by simp [graceW, World.base])⟩
  · rintro ⟨hle, hp⟩
    refine ⟨⟨f, rfl, h1⟩, rfl, rfl, Or.inl ⟨f, rfl, hf⟩, ⟨f, d, rfl, rfl, hle, Or.inl hp, by simp [graceW, World.base]⟩,
      ⟨f, rfl, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩, Or.inr (Or.inl rfl), Or.inr (by simp [graceW, World.base])⟩

/-- 6개월의 마지막 날은 되고 다음 날은 안 된다. -/
example : GraceApplies (graceW 20160310 20160910) := (grace_iff _ _ (by decide)).2 (by decide)
example : ¬ GraceApplies (graceW 20160310 20160911) := fun h => absurd ((grace_iff _ _ (by decide)).1 h) (by decide)
/-- 시행 전날 출원은 6개월, 시행일 출원은 12개월이다. 공지가 시행 전이어도 출원일로 정한다. -/
example : ¬ GraceApplies (graceW 20161001 20170921) := fun h => absurd ((grace_iff _ _ (by decide)).1 h) (by decide)
example : GraceApplies (graceW 20161001 20170922) := (grace_iff _ _ (by decide)).2 (by decide)
example : ¬ GraceApplies (graceW 20160921 20170922) := fun h => absurd ((grace_iff _ _ (by decide)).1 h) (by decide)

/-! ## 예외 절차의 시기 -/

/-- 무효심판 답변 때 비로소 주장한 세계. -/
def lateClaim (f : Date) : World :=
  { World.base with filed := some f, statedLater := some .invalidityAnswer }

example : ¬ GraceProcedure (lateClaim 20140630) := by
  rintro ⟨f, hf, h⟩; cases hf; simp [lateClaim, StatedAtFiling, World.base] at h
example : GraceProcedure (lateClaim 20140701) := ⟨_, rfl, Or.inr (Or.inr (Or.inl ⟨by decide, rfl⟩))⟩

/-- 아무 절차도 밟지 않은 세계. 2023. 12. 21. 출원부터 절차가 필요 없다. -/
def noClaim (f : Date) : World := { World.base with filed := some f }

example : ¬ GraceProcedure (noClaim 20231220) := by
  rintro ⟨f, hf, h⟩; cases hf; simp [noClaim, StatedAtFiling, World.base] at h
example : GraceProcedure (noClaim 20231221) := ⟨_, rfl, Or.inl (by decide)⟩

/-- 유사할 뿐인 공개에는 예외 주장이 미치지 않는다. -/
example : ¬ GraceCovers { World.base with filed := some 20120928, claimedThis := some false, similar := True } := by
  rintro (⟨f, hf, h⟩ | h | h)
  · cases hf; exact absurd h (by decide)
  · simp at h
  · exact h

/-- 처음 공지라는 날보다 앞선 공개에는 예외가 미치지 않는다(독립 검토에서 나온 반례). -/
example : ¬ GraceApplies { graceW 20200601 20200901 with priorDate := some 20100101 } := by
  rintro ⟨_, _, _, _, ⟨f, d, hf, hd, _, _, hp⟩, _⟩
  cases hd
  exact absurd (hp _ rfl) (by decide)
/-- 웹에 오른 특허청 공보는 단서에 걸린다. -/
example : ¬ NotOfficial { World.base with
    filed := some 20200901, channel := some .online, openWebPosting := true, officialPublication := some true } := by
  simp [NotOfficial, World.base]

/-! ## 신규성 -/

/-- 관련디자인으로 낸 것에는 선출원·신규성 결론을 내지 않는다. -/
example : ¬ FirstToFileBar { World.base with filed := some 20240601, earlierFiled := some 20240101, similar := True, relatedDesign := some true } := by
  rintro ⟨_, _, _, _, h⟩; exact h rfl

/-- 출원일과 같은 날의 공개는 "출원 전"이 아니다(날짜만으로는 앞뒤를 모른다). -/
example : ¬ BeforeFiling { World.base with filed := some 20200110, priorDate := some 20200110 } := by
  simp [BeforeFiling, World.base]
example : BeforeFiling { World.base with filed := some 20200110, priorDate := some 20200109 } :=
  Or.inr ⟨_, _, rfl, rfl, by decide⟩
/-- 우선일과 출원일 사이의 공개는 우선권이 적법하면 출원 전이 아니다. -/
example : ¬ BeforeFiling { World.base with
    filed := some 20200110, priority := some 20190801, priorityOk := True, priorDate := some 20191001 } := by
  simp [BeforeFiling, World.base]

/-- 국외 공지는 2004. 10. 4., 인터넷은 2012. 9. 28. 전 출원이면 당시 조문에 관한 판단이 있어야 한다. -/
example : ¬ ChannelCounts { World.base with filed := some 20041003, channel := some .known, place := some .foreign } := by
  simp [ChannelCounts, FiledFrom, World.base]
example : ChannelCounts { World.base with filed := some 20041004, channel := some .known, place := some .foreign } :=
  Or.inr (Or.inl (Or.inl ⟨_, rfl, by decide⟩))
example : ¬ ChannelCounts { World.base with filed := some 20120927, channel := some .online } := by
  simp [ChannelCounts, FiledFrom, World.base]

/-! ## 용이창작의 바탕 -/

example : ¬ BasisCounts { World.base with filed := some 20050630, basis := some .priorDesigns } := by
  simp [BasisCounts, World.base]
example : BasisCounts { World.base with filed := some 20050701, basis := some .priorDesigns } :=
  ⟨_, rfl, by decide, Or.inl (by decide), Or.inr (by decide)⟩
example : ¬ BasisCounts { World.base with filed := some 20140630, basis := some .wellKnownForeign } := by
  simp [BasisCounts, World.base]

/-! ## 선출원 -/

def earlier (e : Date) (s : EarlierStatus) : World :=
  { World.base with filed := some 20100101, earlierFiled := some e, earlierStatus := some s, similar := True }

example : EarlierStands (earlier 20070630 .refused) := ⟨by decide, _, rfl, show 20070630 < 20070701 by decide⟩
example : ¬ EarlierStands (earlier 20070701 .refused) := by rintro ⟨_, e, he, h⟩; cases he; exact absurd (show 20070701 < 20070701 from h) (by decide)
example : EarlierStands (earlier 20070701 .refusedNoAgreement) := ⟨by decide, _, rfl, trivial⟩
example : ¬ EarlierStands (earlier 19900101 .withdrawn) := by rintro ⟨_, e, he, h⟩; exact h
/-- 같은 날 출원은 제46조 제1항에 걸리지 않는다(제2항은 옮기지 않았다). -/
example : ¬ FirstToFileBar (earlier 20100101 .registered) := by
  rintro ⟨_, ⟨f, e, hf, he, h, _⟩, _⟩; cases hf; cases he; exact absurd h (by decide)

/-! ## 제소기간 (30일, 첫날 불산입) -/

def suit (s u : Date) : World := { World.base with served := some s, suedOn := some u }

example : SuitTimely (suit 20240130 20240229) := ⟨_, _, rfl, rfl, Or.inl (by decide)⟩
example : ¬ SuitTimely (suit 20240130 20240301) := by
  rintro ⟨s, u, hs, hu, h⟩; cases hs; cases hu
  rcases h with h | h
  · exact absurd h (by decide)
  · exact h
example : SuitLate (suit 20240130 20240301) := ⟨_, _, rfl, rfl, by decide, by simp [suit, World.base]⟩
/-- 송달일을 모르면 어느 쪽도 나오지 않는다. -/
example : ¬ SuitTimely World.base ∧ ¬ SuitLate World.base := by simp [SuitTimely, SuitLate, World.base]

/-! ## 확인의 이익 -/

/-- 지금 실시하지 않아도 실시하려는 상대방에게는 확인의 이익이 있다. -/
example : ¬ NoScopeInterest { World.base with
    scopeKind := some .positive, practises := some false, plansToPractise := some true } := by
  simp [NoScopeInterest, World.base]
example : ¬ NoScopeInterest { World.base with scopeKind := some .positive, practises := some false } := by
  simp [NoScopeInterest, World.base]
/-- 소극적 심판에서 계획을 모르면 이익이 없다고 하지 않는다. -/
example : ¬ NoScopeInterest { World.base with scopeKind := some .negative, practises := some false } := by
  simp [NoScopeInterest, World.base]

/-! ## 공지 -/

/-- 납품했어도 비밀 약정이 있었거나 그 유무를 모르면 납품만으로 공지가 되지 않는다. -/
example : ¬ Public { World.base with channel := some .known, deliveredToTrade := true, secrecyArranged := some true } := by
  simp [Public, World.base]
/-- 약정이 없어도 신의칙상 비밀을 지킬 의무가 있는 상대에게만 납품했으면 공지가 아니다(92후377). -/
example : ¬ Public { World.base with
    channel := some .known, deliveredToTrade := true, secrecyArranged := some false, confined := True } := by
  simp [Public, World.base]
example : ¬ Public { World.base with channel := some .known, deliveredToTrade := true } := by simp [Public, World.base]
example : ¬ Public { World.base with openToPublic := True, confined := True } := by simp [Public, World.base]

/-! ## 사실이 없으면 결론도 없다 -/

example : ¬ InvalidGround World.base := by
  simp [InvalidGround, NoveltyLost, EasyCreation, FirstToFileBar, NotEntitled, PriorArt, BasisCounts, Covered,
    BeforeFiling, World.base]
example : ¬ NoScopeInterest World.base ∧ ¬ Standing World.base ∧ ¬ InterestLost World.base ∧ ¬ SuitInadmissible World.base := by
  simp [NoScopeInterest, Standing, Interested, InterestLost, SuitInadmissible, SuitLate, SuitInterestGone, World.base]
/-- 무효심판에는 권리범위확인심판의 확인의 이익 규칙이 미치지 않는다(제121조 제2항: 소멸 뒤에도 청구할 수 있다). -/
example : ¬ NoScopeInterest { World.base with aliveAtDecision := some false } := by simp [NoScopeInterest, World.base]

end VJK.Design.Tests
