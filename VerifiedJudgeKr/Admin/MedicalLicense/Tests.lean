import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 의료인 자격정지·면허취소 규칙의 날짜 경계와 반례 시험

규칙이 말해야 할 것과 말하지 말아야 할 것을 확인한다. 판결과는 관계없는 가상의 사실이다.
-/

namespace VJK.Admin.MedicalLicense.Tests

/-! ## 날짜 계산 -/

example : dayNum 20160529 - dayNum 20160528 = 1 := by decide
example : dayNum 20160301 - dayNum 20160228 = 2 := by decide
example : dayNum 20150301 - dayNum 20150228 = 1 := by decide
example : dayNum 20210101 - dayNum 20160101 = 1827 := by decide
example : addYears 20160229 5 = 20210228 := by decide
example : addYears 20160229 4 = 20200229 := by decide

/-! ## 처분시효 -/

/-- 2016. 6. 10.의 품위손상, 공소 없음. -/
def lim (g : SuspGround) (a d : Date) (p : Prosecution) : World :=
  { World.base with actDate := some a, dispDate := some d, ground := some g, prosecution := some p }

theorem timeBarred_iff (g : SuspGround) (a d : Date) (p : Prosecution) :
    TimeBarred (lim g a d p) ↔
      20160529 ≤ d ∧ Lapsed (dayNum (addYears a (limitYears g a))) (dayNum d) p := by
  constructor
  · rintro ⟨_, _, _, _, ⟨⟩, ⟨⟩, ⟨⟩, ⟨⟩, h⟩; exact h
  · intro h; exact ⟨_, _, _, _, rfl, rfl, rfl, rfl, h⟩

/-- 5년이 되는 날의 처분은 시효 안이고, 다음 날은 지났다. -/
example : ¬ TimeBarred (lim .dignity 20160610 20210610 .never) := by
  rw [timeBarred_iff]; simp only [Lapsed]; decide
example : TimeBarred (lim .dignity 20160610 20210611 .never) := by
  rw [timeBarred_iff]; simp only [Lapsed]; decide
/-- 거짓 청구는 7년이다. -/
example : ¬ TimeBarred (lim .falseClaim 20160610 20230610 .never) := by
  rw [timeBarred_iff]; simp only [Lapsed]; decide
example : TimeBarred (lim .falseClaim 20160610 20230611 .never) := by
  rw [timeBarred_iff]; simp only [Lapsed]; decide
/-- 시행 전날의 처분에는 시효가 없고, 시행일의 처분에는 옛 사유에도 있다(부칙 제3조). -/
example : ¬ TimeBarred (lim .other 20000101 20160528 .never) := by
  rw [timeBarred_iff]; exact fun h => absurd h.1 (by decide)
example : TimeBarred (lim .other 20000101 20160529 .never) := by
  rw [timeBarred_iff]; simp only [Lapsed]; decide
/-- 공소제기부터 확정까지 365일을 빼면 끝날이 그만큼 늦어진다. -/
example : ¬ TimeBarred (lim .other 20160610 20220610 (.final 20180101 20181231)) := by
  rw [timeBarred_iff]; simp only [Lapsed]; decide
example : TimeBarred (lim .other 20160610 20220611 (.final 20180101 20181231)) := by
  rw [timeBarred_iff]; simp only [Lapsed]; decide
/-- 재판이 아직 확정되지 않았으면 지나지 않는다. -/
example : ¬ TimeBarred (lim .other 20160610 20250101 (.pending 20180101)) := by
  rw [timeBarred_iff]; simp only [Lapsed]; decide
/-- 시효가 지난 뒤의 공소제기는 시효를 되살리지 않는다. -/
example : TimeBarred (lim .other 20160610 20230101 (.pending 20210701)) := by
  rw [timeBarred_iff]; simp only [Lapsed]; decide
/-- 삭제된 제5호의 7년은 2021. 3. 30. 전의 행위에만 선다. -/
example : limitYears .delegate 20210329 = 7 := by decide
example : limitYears .delegate 20210330 = 5 := by decide

/-- 공소 경과를 모르면 시효가 지났다고도 하지 않는다. -/
example : ¬ TimeBarred { lim .other 20000101 20200101 .never with prosecution := none } := by
  rintro ⟨_, _, _, _, _, _, _, h, _⟩; cases h
/-- 그때 시효 안이라고도 하지 않는다. -/
example : ¬ WithinLimit { lim .other 20000101 20200101 .never with prosecution := none } := by
  rintro ⟨_, _, _, ⟨⟩, ⟨⟩, ⟨⟩, h | h | ⟨_, h, _⟩⟩
  · revert h; decide
  · revert h; decide
  · cases h

/-! ## 면허취소 -/

/-- 처분일, 확정일, 의료 관련 법령 위반 여부, 형. -/
def rev (d f : Date) (m : Bool) (s : Sentence) : World :=
  { World.base with dispDate := some d, sentenceFinal := some f, medLawCrime := some m, sentence := some s }

/-- 2000. 1. 12. 전에는 일반범죄도 결격이지만 취소는 재량이다. 그날부터는 의료 관련 범죄만, 기속이다. -/
example : MayRevoke { rev 20000111 19990101 false .suspended with disqEnded := some false } :=
  Or.inl ⟨_, rfl, Or.inl ⟨by decide, Or.inl ⟨⟨_, rfl, by decide⟩, Or.inl ⟨by decide, Or.inl rfl, Or.inr rfl⟩⟩⟩⟩
/-- 그때 일반범죄의 집행이 끝났는지 모르거나 끝났으면 취소 사유가 서지 않는다. -/
example : ¬ RevokeGround { rev 20000111 19990101 false .suspended with disqEnded := some true } := by
  simp [RevokeGround, MustRevoke, MayRevoke, Disqualified, DisqByCrime, DisqByBankruptcy, ImprisonmentGiven, Known,
    FinalBy, rev, World.base]
example : ¬ MustRevoke (rev 20000111 19990101 false .suspended) := by
  rintro ⟨_, ⟨⟩, ⟨h, _⟩ | ⟨h, _⟩⟩ <;> revert h <;> decide
example : ¬ RevokeGround (rev 20000112 19990101 false .suspended) := by
  simp [RevokeGround, MustRevoke, MayRevoke, Disqualified, DisqByCrime, DisqByBankruptcy, ImprisonmentGiven, Known,
    FinalBy, rev, World.base]
example : MustRevoke (rev 20000112 20000112 true .suspended) :=
  mustRevoke_of_crime _ rfl (by decide) rfl (by decide) rfl (Or.inl rfl)
/-- 사유가 개정 전에 생겼으면 옛 법에 대한 신뢰가 더 보호가치 있다고 볼 때 필요적 취소가 서지 않고, 아니면 선다(97누13818). -/
example : ¬ MustRevoke { rev 20000112 19990101 true .suspended with relianceOutweighs := True } := by
  simp [MustRevoke, NewLawApplies, DisqByBankruptcy, Known, rev, World.base]
example : MustRevoke (rev 20000112 19990101 true .suspended) :=
  ⟨_, rfl, Or.inl ⟨by decide, Or.inl ⟨⟨⟨_, rfl, by decide⟩, Or.inr (Or.inl ⟨by decide, rfl, Or.inl rfl⟩)⟩, Or.inr id⟩⟩⟩
/-- 벌금은 결격이 아니다. 확정 전의 처분도 안 된다. -/
example : ¬ RevokeGround (rev 20180101 20170101 true .fine) := by
  simp [RevokeGround, MustRevoke, MayRevoke, Disqualified, DisqByCrime, DisqByBankruptcy, ImprisonmentGiven, Known,
    FinalBy, rev, World.base]
example : ¬ RevokeGround (rev 20180101 20180102 true .served) := by
  simp [RevokeGround, MustRevoke, MayRevoke, Disqualified, DisqByCrime, DisqByBankruptcy, ImprisonmentGiven, Known,
    FinalBy, rev, World.base]
/-- 일반범죄는 2023. 11. 20. 이후에 저지른 것만 결격이다(부칙 제2조). 의료행위 중 업무상과실치사상은 빠진다. -/
def newCrime (c : Date) (neg : Bool) : World :=
  { rev 20250101 20241201 false .deferred with crimeDate := some c, medNegligence := some neg }
example : MustRevoke (newCrime 20231120 false) :=
  ⟨_, rfl, Or.inl ⟨by decide, Or.inl ⟨⟨⟨_, rfl, by decide⟩, Or.inr (Or.inr ⟨by decide, ⟨_, rfl, by decide⟩, rfl, Or.inr rfl⟩)⟩,
    Or.inl ⟨_, rfl, by decide⟩⟩⟩⟩
example : ¬ RevokeGround (newCrime 20231119 false) := by
  simp [RevokeGround, MustRevoke, MayRevoke, Disqualified, DisqByCrime, DisqByBankruptcy, ImprisonmentGiven, Known,
    FinalBy, newCrime, rev, World.base]
example : ¬ RevokeGround (newCrime 20231120 true) := by
  simp [RevokeGround, MustRevoke, MayRevoke, Disqualified, DisqByCrime, DisqByBankruptcy, ImprisonmentGiven, Known,
    FinalBy, newCrime, rev, World.base]
/-- 자격정지 2회로는 취소할 수 없고 3회면 할 수 있다. -/
example : ¬ RevokeGround { World.base with dispDate := some 20180101, suspensionCount := some 2 } := by
  simp [RevokeGround, MustRevoke, MayRevoke, Disqualified, DisqByCrime, DisqByBankruptcy, Known, FinalBy, World.base]
example : MayRevoke { World.base with dispDate := some 20180101, suspensionCount := some 3 } :=
  Or.inr (Or.inr (Or.inl ⟨_, rfl, by decide⟩))

/-! ## 직접 진찰 -/

/-- 전화만으로 진찰하고 전에 본 적이 있는지 모르면 위반이라고 하지 않는다. -/
def phone (a : Date) : World :=
  { World.base with docKind := some .prescription, phoneOnly := some true, actDate := some a, seenBefore := some false,
                    knewPatient := some false }
example : ¬ Breach17 { phone 20110208 with seenBefore := none } := by
  simp [Breach17, NotThatPatient, phone, World.base]
/-- 대면한 적은 없어도 환자의 상태를 알고 있었거나, 알고 있었는지 모르면 위반이라고 하지 않는다(2014도9607은 둘 다 없는
사안이다). 고치기 전에는 대면한 적이 없다는 것만으로 섰다. -/
example : ¬ Breach17 { phone 20110208 with knewPatient := some true } := by
  simp [Breach17, NotThatPatient, phone, World.base]
example : ¬ Breach17 { phone 20110208 with knewPatient := none } := by
  simp [Breach17, NotThatPatient, phone, World.base]
/-- 한시적 비대면진료와 제34조의2 시행 뒤의 전화 처방은 위반이라고 하지 않는다. -/
example : Breach17 (phone 20200223) :=
  breach17_of_prescription _ rfl rfl (by decide) (Or.inr (Or.inr ⟨⟨_, rfl, by decide⟩, rfl, rfl, rfl⟩))
example : ¬ Breach17 (phone 20200224) := by
  simp [Breach17, NotThatPatient, PhoneRuleEra, Known, phone, World.base]
example : ¬ Breach17 (phone 20261228) := by
  simp [Breach17, NotThatPatient, PhoneRuleEra, Known, phone, World.base]
/-- 단서는 진단서에만 있고, 남의 이름을 적은 문서에는 미치지 않는다. -/
example : ¬ Breach17 { World.base with docKind := some .certificate, examined := some false, chartSubstitute := some true } := by
  simp [Breach17, NotThatPatient, Proviso17, World.base]
example : Breach17 { World.base with docKind := some .certificate, otherName := some true, chartSubstitute := some true } :=
  ⟨⟨_, rfl⟩, Or.inl rfl, Or.inl (Or.inl rfl)⟩
/-- 2020. 2. 28.부터의 처방전은 대리수령 사유가 없다는 인정이 있어야 한다. -/
def rx (a : Date) : World := { World.base with docKind := some .prescription, examined := some false, actDate := some a }
example : Breach17 (rx 20200227) :=
  ⟨⟨_, rfl⟩, Or.inr (Or.inl ⟨_, rfl, by decide⟩), Or.inr ⟨rfl, by simp [Proviso17, rx]⟩⟩
example : ¬ Breach17 (rx 20200228) := by simp [Breach17, NoProxy, Known, rx, World.base]

/-! ## 자격정지 사유의 시기 -/

/-- 구 제5호는 2021. 3. 29. 행위까지, 그 뒤는 제10호. -/
def del (g : SuspGround) (a : Date) : World :=
  { World.base with actor := some .self, ordered := some true, helper := some .layperson, medicalAct := True,
                    ground := some g, actDate := some a }
example : SuspGroundMet (del .delegate 20210329) :=
  ⟨Or.inl rfl, _, rfl, ⟨_, rfl, by decide⟩, rfl, Or.inl rfl, trivial⟩
example : ¬ SuspGroundMet (del .delegate 20210330) := by simp [SuspGroundMet, GroundMet, Known, del]
example : SuspGroundMet (del .other 20210330) := by simp [SuspGroundMet, OwnAct, GroundMet, Known, Delegated, del]
/-- 2024. 12. 20. 뒤에 성별을 알려 준 것은 사유가 아니다. -/
example : ¬ SuspGroundMet { World.base with actor := some .self, ground := some .fetal, fetalTold := some true, actDate := some 20250601 } := by simp [SuspGroundMet, GroundMet, World.base]
/-- 거짓 청구만으로 품위를 "심하게" 손상했다고 하지 않는다. -/
example : ¬ SuspGroundMet { World.base with actor := some .self, ground := some .dignity, billedUnperformed := some true } := by
  simp [SuspGroundMet, GroundMet, World.base]

/-- 진료기록부에 없는 병명을 넣은 진단서를 내주었으면 이 법 위반이다(92누2141). 병명이 기록에 없었다는 것만으로는, 또는
진단서가 아닌 처방전이면 서지 않는다. 고치기 전에는 "적어야 할 것을 적지 않았다"는 필드 하나로 섰다. -/
def unch (k : Option DocKind) (u : Option Bool) : World :=
  { World.base with actor := some .self, ground := some .other, docKind := k, certUncharted := u }
example : SuspGroundMet (unch (some .certificate) (some true)) :=
  ⟨Or.inl rfl, _, rfl, by simp [GroundMet, ChartDutyBreach, unch]⟩
example : ¬ SuspGroundMet (unch none (some true)) := by
  simp [SuspGroundMet, GroundMet, ChartDutyBreach, Breach17, DupClinic, DupOpen, DupOwn, DupOperate, Known, unch, World.base]
example : ¬ SuspGroundMet (unch (some .prescription) (some true)) := by
  simp [SuspGroundMet, GroundMet, ChartDutyBreach, Breach17, NotThatPatient, DupClinic, DupOpen, DupOwn, DupOperate, Known,
    unch, World.base]
example : ¬ SuspGroundMet (unch (some .certificate) none) := by
  simp [SuspGroundMet, GroundMet, ChartDutyBreach, Breach17, NotThatPatient, DupClinic, DupOpen, DupOwn, DupOperate, Known,
    unch, World.base]

/-! ## 중복 개설·운영 -/

/-- 지배·관리만 한 경우는 2012. 8. 2.부터 위반이다. -/
def dom (d : Date) : World :=
  { World.base with clinicDate := some d, ownClinic := some true, secondClinic := some true, secondCorp := some false,
                    ownSecond := some false, dualSamePlace := some false,
                    practicedSecond := some false, laySecond := some false, dominates := True }
example : ¬ DupClinic (dom 20120801) := not_dup_before2012 _ rfl (by decide) rfl rfl rfl
example : DupClinic (dom 20120802) := Or.inr (Or.inr ⟨⟨_, rfl, by decide⟩, trivial, rfl, Or.inl rfl⟩)
/-- 의료법인 명의면 지배·관리만으로는 안 된다. -/
example : ¬ DupClinic { dom 20200101 with secondCorp := some true } := by
  simp [DupClinic, DupOpen, DupOwn, DupOperate, dom, World.base]
/-- 다른 의사 이름으로 연 의료기관에서 직접 의료행위를 하면 중복 개설이다(2003도256). 의료법인 이름이거나 누구 이름인지
모르면 서지 않는다(2020도949). 고치기 전에는 이름을 묻지 않고 섰다. -/
def opn (c : Option Bool) : World :=
  { World.base with ownClinic := some true, openedSecond := some true, practicedSecond := some true, secondCorp := c }
example : DupClinic (opn (some false)) := Or.inl ⟨rfl, rfl, rfl, Or.inl rfl⟩
/-- 자신이 개설했다는 인정 없이 남의 의료기관의 경영에 관여하며 진료한 것만으로는 서지 않는다. -/
example : ¬ DupClinic { opn (some false) with openedSecond := none, secondClinic := some true } := by
  simp [DupClinic, DupOpen, DupOwn, DupOperate, Known, opn, World.base]
example : ¬ DupClinic (opn (some true)) := by simp [DupClinic, DupOpen, DupOwn, DupOperate, Known, opn, World.base]
example : ¬ DupClinic (opn none) := by simp [DupClinic, DupOpen, DupOwn, DupOperate, Known, opn, World.base]
/-- 복수면허자가 한 장소에 함께 연 것은 2009. 1. 30.부터 위반이 아니다. -/
def dual (d : Date) : World :=
  { World.base with clinicDate := some d, ownClinic := some true, ownSecond := some true, dualSamePlace := some true }
example : DupClinic (dual 20090129) := Or.inr (Or.inl ⟨rfl, rfl, Or.inl ⟨_, rfl, by decide⟩⟩)
example : ¬ DupClinic (dual 20090130) := by simp [DupClinic, DupOpen, DupOwn, DupOperate, Known, dual, World.base]

/-! ## 의료기관 제재 -/

/-- 자격정지 기간의 첫날과 끝날은 들어가고 다음 날은 아니다. -/
def bar (c : Date) : World :=
  { World.base with openerSuspFrom := some 20180801, openerSuspTo := some 20181031, clinicDate := some c, stillOpener := some true }
example : ClinicBarred (bar 20180801) := ⟨_, _, _, rfl, rfl, rfl, by decide, by decide, rfl⟩
example : ClinicBarred (bar 20181031) := ⟨_, _, _, rfl, rfl, rfl, by decide, by decide, rfl⟩
example : ¬ ClinicBarred (bar 20181101) := by
  rintro ⟨_, _, _, ⟨⟩, ⟨⟩, ⟨⟩, _, h, _⟩; revert h; decide

/-- 개설 허가 취소·폐쇄는 거짓 청구를 한 그 의료기관에만, 2002. 3. 30.부터의 청구에만 한다(법률 제6686호 부칙 제1조·제5조).
고치기 전에는 어느 의료기관에서 언제 한 청구인지 묻지 않고 섰다. -/
def shut (h : Option Bool) (a : Date) : World :=
  { World.base with convicted := some .opener, sentence := some .served, sentenceFinal := some 20170623,
                    dispDate := some 20180809, billedHere := h, actDate := some a }
example : MustClose (shut (some true) 20020330) :=
  ⟨⟨_, rfl⟩, rfl, ⟨_, rfl, by decide⟩, Or.inr rfl, _, rfl, _, rfl, by decide⟩
example : ¬ MustClose (shut (some false) 20131001) := by simp [MustClose, shut]
example : ¬ MustClose (shut none 20131001) := by simp [MustClose, shut]
example : ¬ MustClose (shut (some true) 20020329) := by simp [MustClose, Known, shut]

/-! ## 아무것도 말하지 않은 세계에서는 어떤 제재 사유도 나오지 않는다 -/

example : ¬ SuspGroundMet World.base := by simp [SuspGroundMet, World.base]
example : ¬ RevokeGround World.base := by simp [RevokeGround, MustRevoke, MayRevoke, Known, World.base]
example : ¬ TimeBarred World.base := by simp [TimeBarred, World.base]
example : ¬ WithinLimit World.base := by simp [WithinLimit, World.base]
example : ¬ MustClose World.base := by simp [MustClose, World.base]

/-! ## 2027-01에 더한 규칙 -/

/-- 방사선사진을 보존하지 않았으면 위반이다. -/
example : RetentionBreach { World.base with
    dispDate := some 20090714, recordKind := some .radiograph, notKept := some true } :=
  ⟨rfl, _, rfl, Or.inl trivial⟩

/-- 기록의 종류를 모르면 위반이 서지 않는다. -/
example : ¬ RetentionBreach { World.base with dispDate := some 20090714, notKept := some true } := by
  rintro ⟨_, _, ⟨⟩, _⟩

/-- 2016. 10. 6. 뒤의 처분이면 초음파 사진은 정하지 않는다: 평가를 받으면 위반이 선다. -/
example : RetentionBreach { World.base with
    dispDate := some 20170101, recordKind := some .ultrasound, notKept := some true, otherBreach := True } :=
  ⟨rfl, _, rfl, Or.inr ⟨by rintro _ ⟨⟩; exact Or.inr (by decide), trivial⟩⟩

/-- 침사가 침을 놓은 것은 자격 밖이 아니다. -/
example : ¬ QuasiBeyond { World.base with quasiMedic := some .acupuncturist, quasiAct := some .needle } := by
  rintro ⟨_, _, ⟨⟩, ⟨⟩, h⟩; exact h rfl

/-- 구사가 침을 놓은 것은 자격 밖이다. -/
example : QuasiBeyond { World.base with quasiMedic := some .moxibustionist, quasiAct := some .needle } :=
  ⟨_, _, rfl, rfl, by decide⟩

/-- '환자보관용' 표기가 없으면 증명서라고 하지 않는다. -/
example : ¬ IsCertificate { World.base with forPrison := some true, selfDispensedNote := some true } := by
  rintro (⟨⟨⟩⟩ | ⟨_, _, ⟨⟩⟩)

/-- 진찰하고 내준 증명서는 위반이 아니다. -/
example : ¬ CertHandedBreach { World.base with
    docKind := some .certificate, examined := some true, handedTo := some .other } := by
  rintro ⟨_, h, _⟩; simp [NotExamined, NotThatPatient, World.base] at h

/-- 형을 두 번 받은 것은 거듭 처벌이다. 규칙이 언제나 부정되는 것은 아니다. -/
example : DoublePunished { World.base with
    earlierSanction := some .criminal, laterSanction := some .criminal } := ⟨rfl, rfl⟩

end VJK.Admin.MedicalLicense.Tests
