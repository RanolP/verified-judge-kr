import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 공무원연금 규칙의 경계·반례 시험

판례가 아니라 규칙이 날짜 경계에서 맞게 갈리는지, 모르는 사실에서 결론이 나오지 않는지를 본다.
-/

namespace VJK.Admin.PublicPension.Tests

/-- 재직 중 고의범으로 징역형이 확정된 연금수급자. -/
def convict (fin : Date) (from_ : Month) (to : Month) : World :=
  { World.base with
    scheme := some .civil, part := some .whole, reason := some .sentence
    penalty := some .imprisonment, finalOn := some fin
    crimes := some [⟨.inService, .intent, false⟩]
    pay := some .pension, dueFrom := some from_, dueTo := some (.until_ to), suitStage := some .pending }

theorem ground (fin : Date) (a b : Month) (t : Text) : SentenceGround (convict fin a b) t := by
  refine ⟨rfl, Or.inr ⟨fin, rfl⟩, ⟨_, rfl, _, List.mem_singleton.mpr rfl, Or.inl rfl, ?_⟩, Or.inl (Or.inl ⟨rfl, rfl⟩)⟩
  intro _ h; simp [ExemptNegligence] at h

/-- 2008. 12.분은 구법으로 감액하고, 2009. 1.분과 2009. 12.분은 감액하지 못하며, 2010. 1.분부터 다시 감액한다. -/
example : ReducedThroughout (convict 20080310 200804 200812) :=
  reducedThroughout_old _ rfl (Or.inl (Or.inl ⟨rfl, rfl⟩)) rfl rfl (by decide) rfl (by decide) rfl (by decide)
    (by decide) (ground _ _ _ _)
example : NowhereReduced (convict 20080310 200901 200912) :=
  nowhereReduced_2009 _ rfl rfl (by simp [Governs, convict]) rfl rfl (by decide) (by decide) (by decide)
example : ReducedThroughout (convict 20080310 201001 203012) :=
  reducedThroughout_new _ rfl (Or.inl (Or.inl ⟨rfl, rfl⟩)) rfl rfl rfl (by decide) (by decide)
    (Or.inr ⟨_, rfl, by decide⟩) (ground _ _ _ _)

/-- 형이 확정된 달의 연금은 감액하지 않는다. -/
example : ¬ SentenceReduces (convict 20160701 201607 201607) 201607 := by
  rintro ⟨h, _⟩
  simp [PayReached, convict] at h
example : PayReached (convict 20160701 201608 201608) 201608 := Or.inl ⟨rfl, 20160701, rfl, by decide⟩

/-- 일반사건은 소급효가 제한된다는 판단이 없으면 2009년분에 대해 아무 결론도 나오지 않는다. -/
example : ¬ StruckLimited { World.base with suitStage := some .later } := by simp [StruckLimited, World.base]
example : StruckReaches { World.base with suitStage := some .later } := Or.inr ⟨rfl, fun h => h⟩

/-- 직무와 관련 없는 과실: 구법 문언에는 들고 개정 문언에는 들지 않는다. -/
def offDuty : World :=
  { World.base with
    scheme := some .civil, part := some .whole, reason := some .sentence
    penalty := some .imprisonment, final := some true
    crimes := some [⟨.inService, .negligentOffDuty, false⟩] }
example : SentenceGround offDuty .old :=
  ⟨rfl, Or.inl rfl, ⟨_, rfl, _, List.mem_singleton.mpr rfl, Or.inl rfl, fun h => by cases h⟩, Or.inl (Or.inl ⟨rfl, rfl⟩)⟩
example : ¬ SentenceGround offDuty .amended := by
  rintro ⟨_, _, ⟨cs, h, c, hc, hk⟩, _⟩
  simp [offDuty] at h; subst h
  simp at hc; subst hc
  exact hk.2 rfl (Or.inl rfl)

/-- 퇴직일 당일의 범행은 재직 중이 아니고 전날의 범행은 재직 중이다(퇴직일 0시에 신분을 잃는다). -/
def w0 : World := { World.base with part := some .whole, hiredOn := some 20000101, exit := some (.actual 20090430) }
example : InService w0 ⟨.dated 20090429 20090429, .intent, false⟩ := by simp [InService, ReachesPart, w0, Exit.date]
example : ¬ InService w0 ⟨.dated 20090430 20090430, .intent, false⟩ := by simp [InService, ReachesPart, w0, Exit.date]

/-- 시효: 1983. 11. 15. 퇴직이면 1988. 11. 15.의 청구는 기간 안이고 11. 16.의 청구는 늦다. -/
def exited (acts : List Act) : World :=
  { World.base with right := some (.abstract .onExit), exit := some (.actual 19831115), acts := some acts }
example : ¬ Late 19831115 19881115 := by simp [Late, fiveYearsAfter]
example : Late 19831115 19881116 := by simp [Late, fiveYearsAfter]
example : Late 20240229 20290301 ∧ ¬ Late 20240229 20290228 := by simp [Late, fiveYearsAfter]
example : Expired (exited [.claim 19881116]) :=
  ⟨19831115, ⟨_, rfl, rfl⟩, _, rfl, Or.inl ⟨_, List.mem_singleton.mpr rfl, _, rfl⟩, by
    simp [Act.exerciseDate, Late, fiveYearsAfter]⟩

/-- 기간 안에 한 청구가 하나라도 있으면 지나지 않는다. 파면무효확인의 소는 세지 않는다. -/
example : ¬ Expired (exited [.claim 19870325, .claim 19890522]) := by
  rintro ⟨a, ⟨e, he, ha⟩, as, has, _, h⟩
  simp [exited] at he has; subst he has
  simp [Exit.date] at ha; subst ha
  exact absurd (h (.claim 19870325) (by simp) 19870325 rfl) (by simp [Late, fiveYearsAfter])
example : Expired (exited [.expulsionNullitySuit 19870325, .claim 19890522]) :=
  ⟨19831115, ⟨_, rfl, rfl⟩, _, rfl, Or.inl ⟨.claim 19890522, by simp, _, rfl⟩, by
    simp [Act.exerciseDate, Late, fiveYearsAfter]⟩

/-- 검토에서 나온 반례: 한 번도 청구하지 않은 사람도 공단이 5년 뒤에 거절했으면 시효가 지난 것이고, 거절일을 모르면
지나지 않았다고 말할 수 없다. -/
example : Expired { exited [.expulsionNullitySuit 19870325] with refusedOn := some 20200101 } :=
  ⟨19831115, ⟨_, rfl, rfl⟩, _, rfl, Or.inr ⟨_, rfl, by simp [Late, fiveYearsAfter]⟩, by
    simp [Act.exerciseDate]⟩

/-- 검토에서 나온 반례: 2009년에 급여사유가 생긴 일시금은 2010년에 지급해도 병행사건에서 감액하지 못한다. -/
def lump2010 : World :=
  { convict 20091220 201001 201001 with pay := some .lump, exit := some (.actual 20091220) }
example : ¬ SentenceReduces lump2010 201001 := by
  simp [SentenceReduces, StruckLimited, lump2010, convict, Exit.date, World.base]

/-- 검토에서 나온 반례: 파면된 달까지의 연금은 감액하지 않는다. -/
def expelled : World :=
  { World.base with
    scheme := some .civil, part := some .whole, reason := some .expulsion, expelledOn := some 20200615
    pay := some .pension }
example : ¬ ReducedAt expelled 202006 := by
  simp [ReducedAt, ExpulsionGround, ReachesPart, Governs, DisciplineReached, expelled, World.base]
example : ReducedAt expelled 202007 := by
  simp [ReducedAt, ExpulsionGround, ReachesPart, Governs, DisciplineReached, expelled, World.base]

/-- 검토에서 나온 반례: 군인이라는 사실만으로 감액사유가 없다는 결론은 나오지 않는다. -/
example : ∃ w : World, w.scheme = some .military ∧ w.part = some .whole ∧ w.reason = some .sentence ∧ Ground w .old :=
  ⟨{ offDuty with scheme := some .military, militaryReduction := True }, rfl, rfl, rfl,
    Or.inl ⟨rfl, rfl, Or.inl rfl, ⟨_, rfl, _, List.mem_singleton.mpr rfl, Or.inl rfl, fun h => by cases h⟩,
      Or.inr (Or.inl ⟨Or.inl ⟨rfl, rfl⟩, trivial⟩)⟩⟩

/-- 검토에서 나온 반례: 공무원으로 퇴직했다는 것만으로 합산한 군 복무기간분까지 공무원연금법으로 감액됐다(99두7258). -/
def civilWithPrior (s : Scheme) : World := { convict 20080310 200804 200812 with part := some (.prior s), causeReachesPrior := True }
example : ¬ Ground (civilWithPrior .military) .old := by
  simp [Ground, SentenceGround, RoleOk, Governs, civilWithPrior, convict, World.base]
/-- 같은 반례: 합산한 사립학교 사무직원 기간분에 형 때문에 퇴직했을 것이라는 제한이 걸리지 않았다(2002다19933). -/
example : ¬ Ground { civilWithPrior .school with schoolRole := some .clerk, leftBySentence := some false } .old := by
  simp [Ground, SentenceGround, RoleOk, Governs, civilWithPrior, convict, World.base]
/-- 같은 반례: 사립학교 교원으로 퇴직했다는 것만으로 합산한 군 복무기간분이 감액됐다. -/
example : ¬ Ground { civilWithPrior .military with scheme := some .school, schoolRole := some .teacher } .old := by
  simp [Ground, SentenceGround, RoleOk, Governs, civilWithPrior, convict, World.base]
/-- 급여분이 어느 기간의 것인지 모르면 공무원이라는 것만으로 감액사유가 나오지 않는다. -/
example : ¬ RoleOk { World.base with scheme := some .civil } := by simp [RoleOk, Governs, World.base]

/-- 검토에서 나온 반례: 공무원 기간을 합산한 사립학교 교직원이 합산 뒤에 한 범행으로 공무원연금법의 종전 부분까지
감액사유가 됐다. 이제 `causeReachesPrior`를 정하지 않으면 어느 쪽 결론도 나오지 않는다. -/
def schoolWithCivil (reaches : Prop) : World :=
  { convict 20080310 200804 200812 with
    scheme := some .school, part := some (.prior .civil), causeReachesPrior := reaches }
example : ¬ Ground (schoolWithCivil False) .old := by
  simp [Ground, SentenceGround, Counts, InService, ReachesPart, schoolWithCivil, convict, World.base]
example : Ground (schoolWithCivil True) .old := by
  simp [Ground, SentenceGround, Counts, InService, ReachesPart, Final, RoleOk, Governs, schoolWithCivil, convict]
/-- 파면과 해임도 같다. -/
example : ¬ ExpulsionGround { schoolWithCivil False with expelledOn := some 20200615 } := by
  simp [ExpulsionGround, ReachesPart, schoolWithCivil, convict]
example : ¬ RemovalGround { schoolWithCivil False with removedOn := some 20200615, misconducts := some [.publicFunds] } := by
  simp [RemovalGround, ReachesPart, schoolWithCivil, convict]
/-- 같은 연금법의 종전 기간을 합산했으면 전체에 미친다(2007다56876). -/
example : InService { schoolWithCivil False with part := some (.prior .school) } ⟨.inService, .intent, false⟩ := by
  simp [InService, ReachesPart, schoolWithCivil, convict]

/-- 제3호는 공무원·사립학교 급여에는 2005. 7. 1.부터의 해임에 적용한다. -/
def removed (s : Scheme) (d : Date) (m : Misconduct) : World :=
  { World.base with
    scheme := some s, part := some .whole, reason := some .removal, removedOn := some d, misconducts := some [m] }
example : RemovalGround (removed .civil 20050701 .publicFunds) := by
  simp [RemovalGround, RemovalClauseApplies, ReachesPart, Governs, Covered, removed]
example : ¬ RemovalGround (removed .civil 20050630 .publicFunds) := by
  simp [RemovalGround, RemovalClauseApplies, ReachesPart, Governs, Covered, removed]
example : ¬ RemovalGround (removed .civil 20081224 (.received .private_)) := by
  simp [RemovalGround, RemovalClauseApplies, ReachesPart, Governs, Covered, removed]
/-- 검토에서 나온 반례: 군인연금법에 해임 감액이 없던 2006. 1. 3. 해임도 공무원연금법의 날짜로 감액사유가 됐다.
군인은 2006. 10. 4.부터의 해임에 적용한다. -/
example : ¬ RemovalGround (removed .military 20060103 .publicFunds) := by
  simp [RemovalGround, RemovalClauseApplies, ReachesPart, Governs, Covered, removed]
example : ¬ RemovalGround (removed .military 20061003 .publicFunds) := by
  simp [RemovalGround, RemovalClauseApplies, ReachesPart, Governs, Covered, removed]
example : RemovalGround (removed .military 20061004 .publicFunds) := by
  simp [RemovalGround, RemovalClauseApplies, ReachesPart, Governs, Covered, removed]

/-- 연금수급자는 합산해도 받은 연금을 반납하지 않는다. -/
example : ¬ RepaymentDuty { World.base with merged := some true, priorBenefit := some .paidPension } := by
  simp [RepaymentDuty]
example : RepaymentDuty { World.base with merged := some true, priorBenefit := some .paidLump } := by
  simp [RepaymentDuty, VoidDismissal, World.base]

/-- 합산 신청기한: 1995. 12. 31. 재직자는 1997. 12. 31.까지, 1998. 3. 1. 임용자는 2000. 3. 1.까지. -/
example : AppliedInTime { World.base with appliedOn := some 19971231, inOffice19951231 := some true } :=
  ⟨_, rfl, by simp⟩
example : ¬ AppliedInTime { World.base with appliedOn := some 19980101, inOffice19951231 := some true } := by
  simp [AppliedInTime, World.base]
example : AppliedInTime { World.base with appliedOn := some 20000301, rehiredOn := some 19980301 } := by
  simp [AppliedInTime, World.base]
example : ¬ AppliedInTime { World.base with appliedOn := some 20000302, rehiredOn := some 19980301 } := by
  simp [AppliedInTime, World.base]

/-- 1983. 1. 1. 0시에 퇴직한 사람에게는 현역병 산입 규정을 적용하지 않고, 다음 날 퇴직한 사람에게는 적용한다. -/
def conscriptee (d : Date) : World :=
  { World.base with
    service := some .conscript, exit := some (.actual d), decidedOn := some 19850101
    optedOut := some false, conscriptInPrior := some false }
example : ¬ Counted (conscriptee 19830101) := by
  simp [Counted, ConscriptCounted, conscriptee, Exit.date]
example : Counted (conscriptee 19830102) := by
  simp [Counted, ConscriptCounted, conscriptee, Exit.date]

/-- 2000. 12. 31. 재직자는 공단이 2001년 뒤에 판단해도 현역병 복무기간이 당연히 산입된다(현행 부칙 제32조). -/
example : Counted { conscriptee 20100101 with decidedOn := some 20050301, inOffice20001231 := some true } := by
  simp [Counted, ConscriptCounted, conscriptee, Exit.date]

/-- 사회복무요원 복무기간은 2년까지만 산입한다. -/
example : Counted { World.base with service := some .socialService, neverApplied := some false, inOfficeAtApplication := some true, periodFrom := some 20080804, periodTo := some 20100803 } := by simp [Counted, SocialServiceCounted]
example : ¬ Counted { World.base with service := some .socialService, neverApplied := some false, inOfficeAtApplication := some true, periodFrom := some 20080804, periodTo := some 20100804 } := by simp [Counted, SocialServiceCounted, World.base]
/- 한도 규정에 흠이 있어 효력이 없으면 전부 산입한다. -/
example : Counted { World.base with service := some .socialService, neverApplied := some false, inOfficeAtApplication := some true, periodFrom := some 20080804, periodTo := some 20100804, capFlawed := fun _ => True } := by
  simp [Counted, SocialServiceCounted]; exact ⟨.happiness, trivial⟩
/- 재직 중에 생긴 폐질은 그날 급여사유가 생겼다고 하지 않는다. -/
example : ¬ AccruedOn { World.base with right := some (.abstract .disability), disabledOn := some 19850101, exit := some (.actual 19860101) } 19850101 := by
  simp [AccruedOn, Exit.date]
/- 1996년부터 퇴직한 사람의 퇴직급여는 종류를 모르면 급여사유가 생긴 날을 말하지 않는다. -/
example : ¬ AccruedOn { World.base with scheme := some .civil, right := some (.abstract .retirement), exit := some (.actual 19960101) } 19960101 := by
  simp [AccruedOn]

/-- 아무 사실도 모르는 세계는 감액하지 않는 세계도, 시효가 지난 세계도 된다. 전제 없이 어느 쪽도 증명되지 않는다. -/
example : ∃ w, Ground w .old := ⟨offDuty, Or.inl ⟨rfl, rfl, Or.inl rfl,
  ⟨_, rfl, _, List.mem_singleton.mpr rfl, Or.inl rfl, fun h => by cases h⟩, Or.inl (Or.inl ⟨rfl, rfl⟩)⟩⟩
example : ∃ w, ¬ Ground w .old := ⟨World.base, by simp [Ground, World.base]⟩

/-- 비율과 하한. 5년(60개월)이 경계다. -/
example : benefitCut .sentence 59 = (1, 4) ∧ benefitCut .sentence 60 = (1, 2) := by decide
example : benefitCut .removal 59 = (1, 8) ∧ benefitCut .removal 60 = (1, 4) := by decide
example : reducedBenefit 100 30 (1, 2) = 50 ∧ reducedBenefit 100 70 (1, 2) = 70 := by decide

end VJK.Admin.PublicPension.Tests
