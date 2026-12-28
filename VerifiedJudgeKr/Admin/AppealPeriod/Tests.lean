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
example : let w := { World.base with restDays := 1 }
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
  ⟨20200331, Or.inl rfl, Or.inr ⟨Or.inr (Or.inr (Or.inr ⟨Or.inl rfl, Or.inr
    ⟨20200101, 90, rfl, baseDays_90 _ rfl (by decide) (by decide), within_of _ (by decide)⟩⟩)),
    Or.inl ⟨20200101, rfl, within_of _ (by decide)⟩⟩⟩

/-- 91일째에 낸 청구는 기간을 지났다. -/
def oneLate : World := { onTime with
  kind := some .revoke, filed := some 20200401, notice := some .proper }

example : Late oneLate :=
  ⟨20200401, rfl, by simp [NoPeriod, oneLate], Or.inl ⟨⟨20200101, 90, Or.inl rfl,
    baseDays_90 _ rfl (by decide) (by decide), not_within_of_noRest _ rfl (by decide)⟩,
    by simp [Unnotified, oneLate], by simp [ToldLonger, oneLate], by simp [ForceExtended, oneLate, onTime, World.base]⟩⟩

/-- 반례: 같은 날짜라도 불고지이면 기간 안이다. 그래서 `PastPeriod`만으로 부적법하다고 할 수 없다. -/
def unnotified : World := { oneLate with notice := some .missing }

example : PastPeriod unnotified ∧ Timely unnotified ∧ ¬ Late unnotified := by
  refine ⟨⟨20200401, rfl, Or.inl ⟨20200101, 90, Or.inl rfl,
      baseDays_90 _ rfl (by decide) (by decide), not_within_of_noRest _ rfl (by decide)⟩⟩,
    timely_of_unnotified _ (f := 20200401) (Or.inl rfl) ⟨rfl, rfl⟩ (Or.inl ⟨20200101, rfl, within_of _ (by decide)⟩), ?_⟩
  rintro ⟨f, hf, _, ⟨_, hu, _⟩ | ⟨⟨a, ha, hn⟩, _⟩⟩
  · exact hu ⟨rfl, rfl⟩
  · cases hf; cases ha; exact hn (within_of _ (by decide))

/-- 불고지라도 180일이 지나면 기간 안이 아니다. -/
example : ¬ ActedOk { unnotified with filed := some 20200630 } 20200630 := by
  simp [ActedOk, JustCause, unnotified, oneLate, onTime, World.base, Within, dayNum]

/-- 제3자에 대한 불고지는 불고지 조항을 움직이지 않는다. -/
example : ¬ Unnotified { unnotified with thirdParty := some true } := by simp [Unnotified]

/-- 오고지: 알린 120일 안이면 되고 121일째는 안 된다. -/
def told : World := { oneLate with notice := some (.toldDays 120) }

example : ToldLonger told 20200430 ∧ ¬ ToldLonger told 20200501 := by
  simp [ToldLonger, told, oneLate, onTime, World.base, NotBefore, Within, dayNum]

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
  delivery := some .publicNotice, noticeOn := some 20200101, undeliverable := True, asOf := some a }

example : EffectiveBy (posted 20200116) ∧ ¬ EffectiveBy (posted 20200115) := by
  simp [EffectiveBy, Served, PublicAllowed, posted, World.base, dayNum]

/-- 다른 주소를 알고 있었으면 공고 송달은 효력이 없다. -/
example : ¬ Served { posted 20200201 with otherAddress := some true } := by
  simp [Served, PublicAllowed, posted]

/-- 새 처분에 대한 심판청구는 재청구가 아니다. -/
example : ¬ Rebarred { World.base with priorRuling := some true, target := some .other } ∧
    Rebarred { World.base with priorRuling := some true, target := some .ruling } := by simp [Rebarred]

end VJK.Admin.AppealPeriod.Tests
