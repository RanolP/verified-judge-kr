import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 공인중개사 보수·책임 규칙의 경계와 반례

금액·날짜의 경계와, 정해지지 않은 사실에서 결론이 나오지 않는다는 것을 확인한다. 판결이 아니라 지어낸 사실이다.
-/

namespace VJK.Civil.Brokerage.Boundary

/-- 한도를 정하는 상가 매매: 거래금액 1억원, 2010. 1. 1. -/
def shop (fee : Won) : World :=
  { World.base with
    object := some .building, nonHousing := some true, salePrice := some 100000000, actDate := some 20100101
    dealRole := some .intermediary, stage := some .forming
    feeReceived := some fee }

/-- 1천분의 9 바로 그 금액(90만원)은 한도 안이다. -/
example : ¬ ExcessVoid (shop 900000) := by
  rintro ⟨_, _, f, hf, hc | ⟨_, a, t, ha, _, _, hlt⟩ | ⟨a, t, _, ht, _, hlt, _⟩⟩
  · obtain ⟨c, hc, _⟩ := hc; simp [shop, World.base] at hc
  · simp [shop, World.base] at hf
    rcases ha with ha | ⟨_, d, m, t, hd, _⟩
    · simp [shop, World.base] at ha; subst ha; subst hf; revert hlt; decide
    · simp [shop, World.base] at hd
  · simp [shop, World.base] at ht; subst ht; exact absurd hlt (by decide)

/-- 1원이라도 넘으면 넘는 부분이 무효다. -/
example : ExcessVoid (shop 900001) :=
  ⟨by simp [ObjectOk, shop, Obj.Covered],
    Or.inl (brokerageAct_of_forming _ (by simp [ObjectOk, shop, Obj.Covered]) rfl rfl), 900001, Or.inr rfl,
    Or.inr (Or.inl ⟨rfl, 100000000, 20100101, Or.inl rfl, rfl, by decide, by decide⟩)⟩

/-- 권리금만의 거래에는 한도가 없다. -/
example (f : Won) : ¬ ExcessVoid { shop f with object := some .goodwill } :=
  not_excessVoid_of_object _ (not_objectOk_of _ rfl (by simp [Obj.Covered]))

/-- 임대차 거래금액: 합이 5천만원이면 100배, 1원 모자라면 70배로 계산한다. -/
example : leaseAmount 10000000 400000 = 50000000 := by decide
example : leaseAmount 9999999 400000 = 37999999 := by decide

/-- 확인·설명 사항에 더해진 것은 2024. 7. 10. 이후 의뢰받은 주택 임대차에만 든다. -/
def lease2024 (d : Date) (h : Bool) : World :=
  { World.base with item := some .leaseInfo2024, requestDate := some d, housingLease := some h }

example : DutyItem (lease2024 20240710 true) := by simp [DutyItem, lease2024]
example : ¬ DutyItem (lease2024 20240709 true) := by simp [DutyItem, lease2024]
example : ¬ DutyItem (lease2024 20240710 false) := by simp [DutyItem, lease2024]

/-- 공제금청구권의 시효: 2015. 3. 12.에 생긴 청구권부터 3년이다. -/
example : poolYears 20150311 = 2 ∧ poolYears 20150312 = 3 := by decide

def pool (accident sued : Date) : World :=
  { World.base with accidentDate := some accident, knowableFrom := some accident, suedOn := some sued }

/-- 기간의 끝날까지 청구하면 완성되지 않고, 그 다음 날이면 완성된다. -/
example : ¬ PoolBarred (pool 20100405 20120405) := by
  rintro ⟨a, s, c, ha, hs, hc, h⟩
  simp [pool, World.base] at ha hs hc; subst ha; subst hs; subst hc; revert h; decide
example : PoolBarred (pool 20100405 20120406) := ⟨_, _, _, rfl, rfl, rfl, by decide⟩
/-- 2월 28일에 시작해 윤년에 끝나는 기간의 말일은 2월 29일이다. -/
example : ¬ Elapsed 20100228 2 20120229 ∧ Elapsed 20100228 2 20120301 := by decide
example : nextDay 20101231 = 20110101 ∧ nextDay 20120228 = 20120229 ∧ nextDay 20110228 = 20110301 := by decide
example : ¬ PoolBarred (pool 20150312 20180312) := by
  rintro ⟨a, s, c, ha, hs, hc, h⟩
  simp [pool, World.base] at ha hs hc; subst ha; subst hs; subst hc; revert h; decide

def suspension (g s : Date) : World :=
  { World.base with sanction := some .suspend, groundDate := some g, sanctionDate := some s }

/-- 업무정지의 제척기간: 사유 발생일부터 3년. 2006. 1. 30. 전의 사유는 그날부터 센다. -/
example : SuspensionBarred (suspension 20100503 20130504) := ⟨rfl, _, _, rfl, rfl, by decide⟩
example : ¬ SuspensionBarred (suspension 20100503 20130503) := by
  rintro ⟨_, g, s, hg, hs, h⟩
  simp [suspension, World.base] at hg hs; subst hg; subst hs; revert h; decide
example : ¬ SuspensionBarred (suspension 20040101 20090130) := by
  rintro ⟨_, g, s, hg, hs, h⟩
  simp [suspension, World.base] at hg hs; subst hg; subst hs; revert h; decide
example : SuspensionBarred (suspension 20040101 20090131) := ⟨rfl, _, _, rfl, rfl, by decide⟩

/-- 결격사유가 되는 벌금: 300만원부터. -/
def fined (a : Won) : World :=
  { World.base with
    fine := some a, finedVicariously := some false, finedOn := some 20200101, sanctionDate := some 20210101 }

example : FinedUnderAct (fined 3000000) :=
  ⟨rfl, ⟨_, rfl, Or.inl (by decide)⟩, _, _, rfl, rfl, by decide, by decide⟩
example : ¬ FinedUnderAct (fined 2999999) := by
  rintro ⟨_, ⟨a, ha, h | h⟩, _⟩
  · simp [fined, World.base] at ha; subst ha; revert h; decide
  · exact h

/-- 말하지 않은 사실에서 결론이 나오지 않는다: 등록 여부만 아는 세계 가운데 약정이 무효인 것도 아닌 것도 있다. -/
example : (∃ w, w.registered = some false ∧ AgreementVoid w) ∧ (∃ w, w.registered = some false ∧ ¬ AgreementVoid w) :=
  ⟨⟨{ World.base with registered := some false, licensed := some false, object := some .land, pattern := some .repeated,
                          dealRole := some .intermediary, stage := some .forming },
      rfl, by simp [AgreementVoid, BrokerageAct, ObjectOk, Obj.Covered, Business]⟩,
   ⟨{ World.base with registered := some false, pattern := some .casualOnce }, rfl, not_agreementVoid_of_once _ rfl⟩⟩

/-- 고의로 횡령했더라도 자신이 당사자인 거래면 중개업자의 제30조 책임은 서지 않는다(경매 알선이 아니라고 인정된 경우). -/
example (w : World) (h : w.dealRole = some .principal) (ha : w.auctionAid = some false) : ¬ BrokerLiable w :=
  not_brokerLiable_of_act w (by
    rintro (b | b)
    · exact not_brokerageAct_of_principal w h b
    · rw [ha] at b; cases b)

/-- 고용했을 뿐인 중개업자에게는 과실상계가 되고, 고의로 저지른 본인에게는 안 된다. -/
example (w : World) (h : w.victimCareless) (hd : w.defendant = some .broker) (hc : w.defendantIsCulprit = some false) :
    Offset w := offset_of_innocent w h hc hd (by decide)
example (w : World) (hd : w.defendant = some .broker) (hc : w.defendantIsCulprit = some true)
    (he : w.exploitedCarelessness) : ¬ Offset w :=
  fun o => o.2 (Or.inl ⟨Or.inr ⟨by rw [hd]; decide, hc⟩, he⟩)

/-- 정지기간 중의 업무를 이유로 한 업무정지를 "사유에 맞지 않는 처분"으로 보지 않는다. -/
example : KindFits { World.base with
    sanction := some .suspend, ground := some .workedWhileSuspended, suspendMonths := some 3 } :=
  ⟨Or.inr (Or.inl rfl), 3, rfl, by decide⟩

/-- 채무인수의 법적 성격은 설명할 사항이 아니다. 조사하지 않은 것만으로도 의무 위반이 된다. -/
example (w : World) (h : w.item = some .legalNature) : ¬ ExplanationBreach w := by
  rintro ⟨d, _⟩; simp [DutyItem, h] at d
example (w : World) (h : w.item = some .rights) (hs : w.clientSide = some .acquirer)
    (hi : w.investigated = some false) : ExplanationBreach w :=
  ⟨by simp [DutyItem, h], hs, Or.inr (Or.inl hi)⟩

/-- 분양대행처럼 중개행위가 아닌 일의 대가는 한도를 넘어도 초과 보수가 아니다(경매 알선도 아니라고 인정된 경우). -/
example (w : World) (hc : w.charge = some .overFee) (h : ¬ BrokerageAct w) (ha : w.auctionAid = some false) :
    ¬ Violation w := by
  simp only [Violation, hc]
  rintro ⟨_, _, b | b, _⟩
  · exact h b
  · rw [ha] at b; cases b

/-- 자격증만 빌려준 것은 죄가 되지만 등록취소 사유인 등록증 대여는 아니다. -/
def onlyLicense : World :=
  { World.base with knewOutsider := some true, licenseHandedOver := some true, charge := some .lending, ground := some .lending }
example : Violation onlyLicense := Or.inr ⟨rfl, rfl⟩
example : ¬ GroundMet onlyLicense := by simp [GroundMet, RegistrationLending, onlyLicense, World.base]

/-- 직접 거래: 의뢰한 사람만 바꾼 세계. -/
def selfDeal (owner agent : Option Bool) : World :=
  { World.base with
    charge := some .selfDeal, isBrokerEtc := some true, dealRole := some .principal
    requested := owner, requestedByAgent := agent }

/-- 소유자 본인이 아니라 그 대리인에게서 의뢰를 받았어도 직접 거래의 금지에 걸린다. 고치기 전 규칙은 의뢰인이 소유자 본인인지를
구별하지 못했고, `requested`를 본인의 의뢰로 읽으면 이 세계에서 위반이 아니라는 잘못된 결론이 섰다. -/
example : Violation (selfDeal (some false) (some true)) := ⟨rfl, Or.inr rfl, rfl⟩
/-- 본인에게서도 대리인에게서도 의뢰를 받지 않았으면 위반이 아니다. -/
example : ¬ Violation (selfDeal (some false) (some false)) := by simp [Violation, selfDeal]
/-- 본인에게서 의뢰를 받지 않았다는 것만으로는 위반이 아니라고 끌어낼 수 없다. -/
example : ¬ ∀ w : World, w.charge = some .selfDeal → w.requested = some false → ¬ Violation w :=
  fun h => h (selfDeal (some false) (some true)) rfl rfl ⟨rfl, Or.inr rfl, rfl⟩

/-- 다른 임차인의 보증금을 설명하지 않은 임대차 중개: 건물의 종류와 공동저당만 바꾼 세계. -/
def tenancies (house plex joint : Option Bool) : World :=
  { World.base with
    item := some .otherTenancies, clientSide := some .acquirer, explained := some false, toldOnlyRefusal := some true
    multiHousehold := house, multiplex := plex, jointMortgage := joint }

example : ExplanationBreach (tenancies (some true) none none) := ⟨Or.inl rfl, rfl, Or.inl rfl⟩
example : ExplanationBreach (tenancies (some false) (some true) (some true)) :=
  ⟨Or.inr (Or.inl ⟨rfl, rfl⟩), rfl, Or.inl rfl⟩
/-- 다가구주택도 아니고 공동저당도 없으면 설명하지 않은 것만으로 위반이 되지 않는다. 고치기 전 규칙은 건물을 묻지 않고 위반이라고 했다. -/
example : ¬ ExplanationBreach (tenancies (some false) (some true) (some false)) := by
  simp [ExplanationBreach, DutyItem, tenancies, World.base]
example : ¬ ExplanationBreach (tenancies none none none) := by
  simp [ExplanationBreach, DutyItem, tenancies, World.base]
/-- 그 경우에도 의무가 없다고 끌어내지는 않는다. -/
example : ExplanationBreach { tenancies (some false) (some true) (some false) with dutyItem := True } :=
  ⟨Or.inr (Or.inr trivial), rfl, Or.inl rfl⟩
/-- 자료 요구에 불응했다는 것만 알린 잘못(보증금의 규모까지 조사할 의무)은 다가구주택에만 쓴다.
고치기 전 규칙은 공동저당이 있는 다세대주택에도 넓혔다. -/
example : ¬ ExplanationBreach { tenancies (some false) (some true) (some true) with explained := none } := by
  simp [ExplanationBreach, tenancies, World.base]
example : ExplanationBreach { tenancies (some true) none none with explained := none } :=
  ⟨Or.inl rfl, rfl, Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩

/-! ## 2027-01에 더한 규칙 -/

/- 단독 부담부분을 넘는 변제는 공동 부담부분을 줄인다 -/
example : ¬ SmallerReduction { World.base with defendant := some .broker, actor := some .employee, largerDebt := some 1000, smallerDebt := some 600, paidByLarger := some 500 } 0 := by
  rintro ⟨_, _, l, s, p, hl, hs, hp, _, _, h⟩
  simp [World.base] at hl hs hp; subst hl hs hp; exact absurd h (by decide)
/- 자신이 당사자이면 투기조장이 아니고, 의뢰인이 아니면 공동정범 배제가 서지 않는다 -/
example (w : World) (h : w.dealRole = some .principal) (hc : w.charge = some .speculation) : ¬ Violation w := by
  intro v; simp only [Violation, hc] at v; exact not_brokerageAct_of_principal w h v.2.2
example : JointlyGuilty { World.base with charge := some .unregistered, jointControl := True, askedAsClient := some false } := ⟨trivial, by simp⟩
/- 탈세 목적 미등기 전매도 전매제한 부동산도 아니면 투기조장이 아니다 -/
example (w : World) (h : w.evasionResale = some false) (h2 : w.resaleRestricted = some false) (hc : w.charge = some .speculation) : ¬ Violation w := by
  intro v; simp [Violation, hc, h, h2] at v
/- 자격이 있으면 유사명칭 위반이 아니다 -/
example (w : World) (h : w.licensed = some true) (hc : w.charge = some .similarTitle) : ¬ Violation w := by simp [Violation, hc, h]
/- 하루 모자라면 시효가 완성되지 않는다 / 2007. 12. 21. 뒤에 끝난 행위에는 두지 않는다 -/
example : ¬ ProsecutionBarred { World.base with charge := some .bannedPaper, brokerageEnded := some 20070331, indictedOn := some 20100330 } := by
  rintro ⟨_, e, c, he, hc, _, h⟩; simp [World.base] at he hc; subst he hc; exact absurd h (by decide)
example : ¬ ProsecutionBarred { World.base with charge := some .bannedPaper, brokerageEnded := some 20080101, indictedOn := some 20120101 } := by
  rintro ⟨_, e, c, he, hc, h, _⟩; simp [World.base] at he hc; subst he hc; exact absurd h (by decide)
/- 직접 거래가 아닌 금지행위에는 효력을 말하지 않는다 -/
example (w : World) (hc : w.charge = some .dualAgency) : ¬ DealSurvives w := by rintro ⟨_, c, h, hn⟩; simp [hc] at h; subst h; cases hn
/- 고의 사고를 유효하게 뺀 약관이면 거절할 수 있다 -/
example : IntentDefense { World.base with defendant := some .association, memberIsCulprit := some true, poolCoversIntent := some false, intentClauseValid := True } := ⟨rfl, rfl, Or.inr ⟨rfl, trivial⟩⟩
/- 청구인이 그 고의 행위에 공모했으면 보증보험적 공제라도 상법 제659조로 거절할 수 있다 -/
example : IntentDefense { World.base with defendant := some .association, memberIsCulprit := some true, claimantColluded := some true } := ⟨rfl, rfl, Or.inl rfl⟩
/- 중개업자가 청구인을 속였으면 협회의 과실상계는 막히고, 사용자인 중개업자에 대한 청구에는 이 규칙이 닿지 않는다 -/
example (w : World) (hd : w.defendant = some .association) (hc : w.memberIsCulprit = some true) (hf : w.memberDefrauded = some true) :
    ¬ Offset w := not_offset_of_fraud w hd hc hf
example : Offset { World.base with defendant := some .broker, defendantIsCulprit := some false, memberDefrauded := some true, victimCareless := True } :=
  offset_of_innocent _ trivial rfl rfl (by decide)
/- 차단된 공간이 아니어도 특별한 사정이 있으면 다른 사무소가 될 수 있다: 그 사정을 모르면 말하지 않는다 -/
example : SecondOffice { World.base with registered := some true, signShown := some true, enclosed := some false, officeDespite := True } :=
  ⟨rfl, Or.inr trivial⟩
/- 옛 시행규칙의 매매 한도(0.9%): 꼭 0.9%이면 넘지 않는다 -/
example : OverCap { World.base with salePrice := some 100000000, actDate := some 20030114 } 900001 :=
  Or.inr (Or.inr ⟨100000000, 20030114, rfl, rfl, by decide, by decide, by decide⟩)
example : ¬ OverCap { World.base with salePrice := some 100000000, actDate := some 20030114 } 900000 := by
  rintro (⟨c, h, _⟩ | ⟨h, _⟩ | ⟨a, t, ha, _, _, _, h⟩)
  · simp [World.base] at h
  · simp [World.base] at h
  · simp at ha; subst ha; exact absurd h (by decide)
/- 가담한 개업공인중개사에게는 더 가벼운 제한이 이 규칙으로 허용되지 않는다 -/
example : ¬ LighterLimitAllowed { World.base with defendant := some .broker, victimCareless := True, brokerSharePct := some 60, employeeSharePct := some 70, defendantIsCulprit := some true } := by
  rintro ⟨_, _, b, e, hb, he, h | ⟨_, h⟩⟩ <;> simp [World.base] at hb he <;> subst hb he
  · exact absurd h (by decide)
  · simp at h
example (w : World) (h : w.paperToOutsider = some false) : ¬ PaperForeseeable w := by rintro ⟨_, h1⟩; simp [h] at h1

end VJK.Civil.Brokerage.Boundary
