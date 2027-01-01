import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 행정심판 청구기간 규칙의 날짜 경계와 반례

판결과 무관한 가상의 세계로 규칙을 시험한다.
-/

namespace VJK.Admin.AppealPeriod.Tests

/-- 말일(90일째)은 기간 안, 다음 날은 기간 밖이다. -/
example : Within World.base 90 20200101 20200331 ∧ ¬ Within World.base 90 20200101 20200401 := by
  simp [Within, World.base, dayNum]

/-- 60일과 180일의 경계. 윤년(1992)을 지난다. -/
example : Within World.base 60 19920101 19920301 ∧ ¬ Within World.base 60 19920101 19920302 ∧
    Within World.base 180 19920101 19920629 ∧ ¬ Within World.base 180 19920101 19920630 := by
  simp [Within, World.base, dayNum]

/-- 말일이 쉬는 날이면 그 다음 날까지 늘어나고 그 다음 날은 아니다. -/
example : let w := { World.base with restDays := fun _ => 1 }
    Within w 90 20200101 20200401 ∧ ¬ Within w 90 20200101 20200402 := by
  unfold Within; decide

/-- 개정 시행일의 경계: 1996. 3. 31. 청구는 60일, 1996. 4. 1.에 알았으면 90일이다. -/
example : BaseDays World.base 19960301 19960331 60 ∧ ¬ BaseDays World.base 19960301 19960331 90 ∧
    BaseDays World.base 19960401 19960601 90 ∧ ¬ BaseDays World.base 19960401 19960601 60 := by
  simp [BaseDays, World.base]

/-- 소원법 때의 청구에는 행정심판법의 기간을 쓰지 않는다. -/
example : ∀ n, ¬ BaseDays World.base 19850801 19850930 n := by simp [BaseDays, World.base]

/-- 상대방이 90일째에 낸 청구는 기간 안이다. -/
def onTime : World := { World.base with
  thirdParty := some false, known := some (.actual 20200101), acted := some 20200101, filed := some 20200331 }

example : Timely onTime :=
  ⟨20200331, Or.inl rfl, Or.inr <| Or.inr ⟨Or.inr (Or.inr (Or.inr (Or.inr ⟨Or.inl rfl, Or.inr
    ⟨20200101, 90, rfl, baseDays_90 _ rfl (by decide) (by decide), within_of _ (by decide)⟩⟩))),
    Or.inl ⟨20200101, rfl, Or.inl ⟨rfl, within_of _ (by decide)⟩⟩⟩⟩

/-- 91일째에 낸 청구는 기간을 지났다. -/
def oneLate : World := { onTime with
  kind := some .revoke, filed := some 20200401, notice := some .proper }

example : Late oneLate := by
  refine ⟨⟨20200401, Or.inl rfl⟩, by simp [NoPeriod, oneLate], by simp [NotRunning, oneLate, onTime, World.base], ?_⟩
  intro f hf
  have : f = 20200401 := by simpa [FiledOn, oneLate, onTime, World.base, eq_comm] using hf
  subst this
  refine Or.inl ⟨⟨20200101, 90, Or.inl rfl,
    baseDays_90 _ rfl (by decide) (by decide), not_within_of_noRest _ rfl (by decide)⟩, ?_, ?_, ?_, ?_⟩ <;>
    simp [Unnotified, MayToldLonger, ForceExtended, MayAbroad, oneLate, onTime, World.base]

/-- 반례: 같은 날짜라도 불고지이면 기간 안이다. 그래서 `PastPeriod`만으로 부적법하다고 할 수 없다. -/
def unnotified : World := { oneLate with notice := some .missing }

example : PastPeriod unnotified ∧ Timely unnotified ∧ ¬ Late unnotified := by
  refine ⟨⟨⟨20200401, Or.inl rfl, Or.inl ⟨20200101, 90, Or.inl rfl,
      baseDays_90 _ rfl (by decide) (by decide), not_within_of_noRest _ rfl (by decide)⟩⟩,
      not_noPeriod_of_revoke _ rfl, by simp [NotRunning, unnotified, oneLate, onTime, World.base]⟩,
    timely_of_unnotified _ (f := 20200401) (Or.inl rfl) ⟨rfl, rfl⟩ (Or.inl ⟨20200101, rfl, Or.inl ⟨rfl, within_of _ (by decide)⟩⟩), ?_⟩
  intro h
  rcases h.2.2.2 20200401 (Or.inl rfl) with ⟨_, hu, _⟩ | ⟨⟨a, ha, ⟨_, hn⟩ | ⟨m, hm, _⟩⟩, _⟩
  · exact hu ⟨rfl, rfl⟩
  · cases ha; exact hn (within_of _ (by decide))
  · cases hm

/-- 반례: 무효확인심판을 91일째에 청구했다. 날짜만 보던 전의 `PastPeriod`(첫째)가 섰지만 이 심판에는 기간의 제한이 없다. -/
def nullityLate : World := { oneLate with kind := some .nullity }

example : (∃ f, FiledOn nullityLate f ∧ (PastKnown nullityLate f ∨ PastActed nullityLate f)) ∧
    Timely nullityLate ∧ ¬ PastPeriod nullityLate :=
  ⟨⟨20200401, Or.inl rfl, Or.inl ⟨20200101, 90, Or.inl rfl,
      baseDays_90 _ rfl (by decide) (by decide), not_within_of_noRest _ rfl (by decide)⟩⟩,
    timely_of_noPeriod _ (f := 20200401) (Or.inl rfl) (Or.inl rfl), fun h => h.2.1 (Or.inl rfl)⟩

/-- 반례: 상대방에게 처분서를 보내지 않았는데 상대방이 다른 경로로 알고 91일째에 청구했다. 전의 `PastPeriod`(첫째)가 섰지만
기간이 아직 진행하지 않았다. -/
def notSentLate : World := { oneLate with delivery := some .notSent }

example : (∃ f, FiledOn notSentLate f ∧ (PastKnown notSentLate f ∨ PastActed notSentLate f)) ∧
    Timely notSentLate ∧ ¬ PastPeriod notSentLate :=
  ⟨⟨20200401, Or.inl rfl, Or.inl ⟨20200101, 90, Or.inl rfl,
      baseDays_90 _ rfl (by decide) (by decide), not_within_of_noRest _ rfl (by decide)⟩⟩,
    ⟨20200401, Or.inl rfl, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩, fun h => h.2.2 ⟨rfl, rfl⟩⟩

/-- 심판의 종류나 처분서를 보냈는지를 모르면 기간이 지났다고 하지 않는다: 같은 날짜의 세계에서 그 둘만 달리하면 결론이 갈린다. -/
example : PastPeriod oneLate ∧ ¬ PastPeriod nullityLate ∧ ¬ PastPeriod notSentLate := by
  refine ⟨⟨⟨20200401, Or.inl rfl, Or.inl ⟨20200101, 90, Or.inl rfl,
      baseDays_90 _ rfl (by decide) (by decide), not_within_of_noRest _ rfl (by decide)⟩⟩,
      not_noPeriod_of_revoke _ rfl, by simp [NotRunning, oneLate, onTime, World.base]⟩,
    fun h => h.2.1 (Or.inl rfl), fun h => h.2.2 ⟨rfl, rfl⟩⟩

/-- 불고지라도 180일이 지나면 기간 안이 아니다. -/
example : ¬ ActedOk { unnotified with filed := some 20200630 } 20200630 := by
  simp [ActedOk, JustCause, unnotified, oneLate, onTime, World.base, Within, dayNum]

/-- 제3자에 대한 불고지는 불고지 조항을 움직이지 않는다. -/
example : ¬ Unnotified { unnotified with thirdParty := some true } := by simp [Unnotified]

/-- 오고지: 알린 120일 안이면 되고 121일째는 안 된다. -/
def told : World := { oneLate with procedure := some .administrative, notice := some (.toldDays 120) }

example : ToldLonger told 20200430 ∧ ¬ ToldLonger told 20200501 := by
  simp [ToldLonger, ToldCovers, told, oneLate, onTime, World.base, NotBefore, Within, dayNum]

/-- 반례: 행정심판법의 적용을 배제한 법률의 심사청구(1988. 4. 6. 개정 뒤의 지방세법 등)다. 120일이라고 길게 알렸고 91일째에 청구했다. -/
def otherLawTold : World := { told with procedure := some .other }

/-- 불복절차를 가리지 않던 전의 규칙에서는 길게 알린 기간 안이라는 것(첫째)만으로 오고지 구제가 서고 기간 안의 청구가 되었다.
이제 기간 안이라는 결론도, 예외가 없어 부적법하다는 결론도 나오지 않는다. -/
example : (∃ n k, otherLawTold.notice = some (.toldDays n) ∧ NotBefore otherLawTold k ∧ Within otherLawTold n k 20200401) ∧
    ¬ ToldLonger otherLawTold 20200401 ∧ ¬ Timely otherLawTold ∧ ¬ Late otherLawTold := by
  have hm : ∃ n k, otherLawTold.notice = some (.toldDays n) ∧ NotBefore otherLawTold k ∧
      Within otherLawTold n k 20200401 := ⟨120, 20200101, rfl, rfl, within_of _ (by decide)⟩
  have hn : ¬ ToldLonger otherLawTold 20200401 := by
    simp [ToldLonger, ToldCovers, otherLawTold, told, oneLate, onTime, World.base]
  refine ⟨hm, hn, ?_, ?_⟩
  · rintro ⟨f, hf, h⟩
    have : f = 20200401 := by simpa [FiledOn, otherLawTold, told, oneLate, onTime, World.base, eq_comm] using hf
    subst this
    rcases h with h | h | ⟨h | h | h | h | ⟨_, ⟨h, _⟩ | ⟨k, n, hk, hb, hw⟩⟩, _⟩
    · simp [NoPeriod, otherLawTold, told, oneLate] at h
    · simp [NotRunning, otherLawTold, told, oneLate, onTime, World.base] at h
    · simp [Unnotified, otherLawTold, told] at h
    · exact hn h
    · exact h.1
    · exact absurd h.1 (by decide)
    · simp [otherLawTold, told, oneLate, onTime] at h
    · have hk' : k = 20200101 := hk
      subst hk'
      have hn90 : n = 90 := by simpa [BaseDays, otherLawTold, told, oneLate, onTime, World.base] using hb
      subst hn90
      exact absurd hw (not_within_of_noRest _ rfl (by decide))
  · rintro ⟨_, _, _, h⟩
    rcases h 20200401 (Or.inl rfl) with ⟨_, _, h, _⟩ | ⟨⟨a, ha, ⟨_, hw⟩ | ⟨m, hm, _⟩⟩, _⟩
    · exact h (Or.inl ⟨120, 20200101, rfl, Or.inl rfl, within_of _ (by decide)⟩)
    · cases ha; exact hw (within_of _ (by decide))
    · cases hm

/-- 그 절차에도 오고지 조항이 적용된다는 판단이 있으면 구제된다. 절차의 종류를 모르면 구제되지 않는다. -/
example : ToldLonger { otherLawTold with toldApplies := True } 20200401 ∧
    ¬ ToldLonger { otherLawTold with procedure := none, toldApplies := True } 20200401 := by
  simp [ToldLonger, ToldCovers, otherLawTold, told, oneLate, onTime, World.base, NotBefore, Within, dayNum]

/-- 거부처분에 대한 의무이행심판에는 청구기간이 있고, 부작위에 대한 것에는 없다. -/
example : ¬ NoPeriod { World.base with kind := some .refusalDuty } ∧
    NoPeriod { World.base with kind := some .omissionDuty } := by simp [NoPeriod]

/-- 경비원이 받은 날부터는 기간이 시작하지 않는다. -/
example : ∀ k, ¬ Started { World.base with known := some (.received 20200101 .guard) } k := by
  simp [Started, ReceiptKnown, World.base]

/-- 사실이 하나도 없으면 어느 쪽 결론도 나오지 않는다. -/
example : ¬ Timely World.base ∧ ¬ PastPeriod World.base ∧ ¬ Late World.base ∧ ¬ Rebarred World.base := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [Timely, FiledOn, PastPeriod, Late, Rebarred, World.base]

/-- `World`에 관한 가정이 없으면 송달되지 않았다는 결론도 나오지 않는다. -/
example : ∃ w, Served w := ⟨{ World.base with delivery := some .paper, receivedBy := some .self }, by simp [Served, Reached]⟩

/-- 공고의 효력: 1일에 공고하면 15일까지는 생기지 않고 16일부터 생긴다. -/
def posted (a : Date) : World := { World.base with
  delivery := some .publicNotice, noticeOn := some 20200101, undeliverable := True, internet := some true, asOf := some a }

example : EffectiveBy (posted 20200116) ∧ ¬ EffectiveBy (posted 20200115) := by
  simp [EffectiveBy, Served, PublicAllowed, ArrivedOn, posted, World.base, dayNum]

/-- 긴급한 사유로 효력 발생일을 달리 정해 공고했으면 14일을 기다리지 않는다. -/
example : EffectiveBy { posted 20200110 with noticeEffect := some 20200106 } := by
  simp [EffectiveBy, Served, PublicAllowed, posted, World.base]

/-- 정보통신망 송달은 읽은 날이 아니라 입력된 날에 도달한다. -/
example : EffectiveBy { World.base with
    delivery := some .electronic, eConsent := some true, eEntered := some 20200501, receivedOn := some 20200510,
    asOf := some 20200505 } := by
  simp [EffectiveBy, Served, ArrivedOn, World.base]

/-- 다른 주소를 알고 있었으면 공고 송달은 효력이 없다. -/
example : ¬ Served { posted 20200201 with otherAddress := some true } := by
  simp [Served, PublicAllowed, posted]

/-- 2003. 7. 1.부터는 인터넷 공고가 없으면 공고 송달이 아니다. -/
example : ¬ Served { posted 20200201 with internet := none } := by
  simp [Served, PublicAllowed, posted, World.base]

/-- 개월 기간의 말일: 같은 날짜, 없으면 그 달의 말일. -/
example : addMonths 19930115 3 = 19930415 ∧ addMonths 19931130 3 = 19940228 ∧ addMonths 19951130 3 = 19960229 ∧
    addMonths 19931001 3 = 19940101 := by decide

/-- 다른 법률이 있은 날부터 3개월로 정했으면 불고지여도 3개월이 지난 청구는 기간 안이 아니다. -/
example : ¬ ActedOk { unnotified with actedMonths := some 3 } 20200402 ∧ ActedOk unnotified 20200402 := by
  constructor
  · simp [ActedOk, JustCause, unnotified, oneLate, onTime, World.base]
    unfold Within; decide
  · exact Or.inl ⟨20200101, rfl, Or.inl ⟨rfl, within_of _ (by decide)⟩⟩

/-- 부칙(제5000호 제2조): 1996. 1. 31.에 알았으면 60일의 말일 3. 31.이 일요일이어서 4. 1.까지 남아 90일로 늘고,
1. 30.에 알았으면 3. 30.에 이미 지나 60일 그대로다. 국외 청구는 종전 기간이 90일이어서 1. 1.에 알았어도 90일이다. -/
example : BaseDays World.base 19960131 19960425 90 ∧ ¬ BaseDays World.base 19960130 19960425 90 ∧
    BaseDays World.base 19960130 19960425 60 ∧
    BaseDays { World.base with abroad := some true } 19960101 19960401 90 := by
  simp [BaseDays, OldAlive, World.base, dayNum]

/-- 1996. 4. 1. 전에는 재결을 거친 같은 처분에 대한 청구가 재청구 금지에 걸리지 않았다. -/
example : ¬ Rebarred { World.base with priorRuling := some true, target := some .sameDisposition, filed := some 19960331 } ∧
    Rebarred { World.base with priorRuling := some true, target := some .sameDisposition, filed := some 19960401 } := by
  simp [Rebarred, FiledOn, World.base]

/-- 반례: 낼 기관을 잘못 알려 다른 기관에 먼저 낸 날이 기간 안이면, 처분청에 늦게 도착했어도 부적법하지 않다. -/
def misfiled : World := { oneLate with
  filed := some 20200420, misfiledOn := some 20200320, agencyTold := some false }

example : Timely misfiled ∧ ¬ Late misfiled := by
  have h : Timely misfiled :=
    ⟨20200320, Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)), Or.inr <| Or.inr ⟨Or.inr (Or.inr (Or.inr (Or.inr ⟨Or.inl rfl, Or.inr
      ⟨20200101, 90, rfl, baseDays_90 _ rfl (by decide) (by decide), within_of _ (by decide)⟩⟩))),
      Or.inl ⟨20200101, rfl, Or.inl ⟨rfl, within_of _ (by decide)⟩⟩⟩⟩
  exact ⟨h, fun l => not_timely_and_late misfiled (fun a b hab => Nat.add_le_add hab (Nat.le_refl _)) ⟨h, l⟩⟩

/-- 낼 기관을 바르게 알렸으면 다른 기관에 낸 날은 청구일이 아니다. -/
example : ¬ FiledOn { World.base with
    docOn := some 20200320, docAsksReview := some true, docForwarded := some true, agencyTold := some true } 20200320 := by
  simp [FiledOn, World.base]

/-- "늦어도 그날 알았다"만 알고 120일이라고 잘못 알렸으면 110일째 청구를 부적법하다고 하지 않는다. -/
example : MayToldLonger { told with known := some (.atLatest 20200101) } 20200420 := by
  refine Or.inl ⟨120, 20200101, rfl, Or.inr (Or.inl rfl), within_of _ (by decide)⟩

/-- 새 처분에 대한 심판청구는 재청구가 아니다. -/
example : ¬ Rebarred { World.base with priorRuling := some true, target := some .other } ∧
    Rebarred { World.base with priorRuling := some true, target := some .ruling } := by simp [Rebarred]

/-- 처분의 시정을 구하는 진정서를 다른 행정기관에 냈으면 심판청구이고, 국민고충처리위원회에 냈으면 송부돼야 심판청구다. -/
example : DocIsAppeal { World.base with
    docOn := some 19930416, docAsksReview := some true, docOffice := some .otherAgency } :=
  Or.inr ⟨rfl, rfl, _, rfl⟩
example : ¬ DocIsAppeal { World.base with
    docOn := some 19940415, docAsksReview := some true, docOffice := some .grievance, docToAgency := some false } := by
  simp [DocIsAppeal, DocCounts, World.base]
example : ¬ DocIsAppeal { World.base with docOn := some 19930416, docOffice := some .otherAgency } := by
  simp [DocIsAppeal, DocCounts, World.base]

/-- 산재 심사 청구의 90일: 안 날부터 90일째에는 지나지 않았고, 처분서를 보내지 않았으면 지날 기간이 없다. -/
example : ¬ IacSuitPast { World.base with
    iacReview := some true, known := some (.actual 20200101), filed := some 20200331, suedOn := some 20210101,
    acted := some 20200101, thirdParty := some false } := by
  rintro ⟨_, ⟨k, f, s, a, hk, hf, _, _, _, h, _⟩, _⟩
  cases hf
  simp [Started, World.base] at hk
  subst hk
  exact h (within_of _ (by decide))
example : ¬ IacSuitPast { World.base with
    iacReview := some true, delivery := some .notSent, thirdParty := some false } := by
  simp [IacSuitPast, NotRunning, World.base]
/-- 심사 청구가 늦었어도 안 날부터 90일 안에 곧바로 소를 냈으면 소는 늦지 않았다. -/
example : ¬ IacSuitPast { World.base with
    iacReview := some true, known := some (.actual 20200101), filed := some 20210101, suedOn := some 20200331,
    acted := some 20200101, thirdParty := some false } := by
  rintro ⟨_, ⟨k, f, s, a, hk, _, hs, _, _, _, _, h⟩, _⟩
  cases hs
  simp [Started, World.base] at hk
  subst hk
  exact h (within_of _ (by decide))

/-- 경비원이 받아 두었다가 건넸으면 건넨 날부터 센다. 경비원이 받은 날에서는 기산하지 않는다. -/
example : let w := { World.base with known := some (.handed 20200101 20200105) }
    NotBefore w 20200105 ∧ ¬ NotBefore w 20200101 ∧ ¬ Started w 20200101 := by
  simp [NotBefore, Started, World.base]

/-- 문서로만 하는 처분이면 하달만으로 효력이 생기지 않고, 다른 방법으로도 할 수 있는 처분이면 알린 날 생긴다. -/
example : ¬ EffectiveBy { World.base with otherModeOn := some 20200101, asOf := some 20200102 } ∧
    EffectiveBy { World.base with otherModeOn := some 20200101, asOf := some 20200102, otherMode := True } := by
  simp [EffectiveBy, Served, World.base]

end VJK.Admin.AppealPeriod.Tests
