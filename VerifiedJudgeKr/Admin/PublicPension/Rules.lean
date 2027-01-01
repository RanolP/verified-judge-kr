import VerifiedJudgeKr.Basic

/-!
# 공무원연금 감액·재직기간 합산·급여 시효 (명제 규칙)

공무원연금법 제65조(2018. 9. 21. 전 제64조), 제25조·제26조(전 제23조·제24조), 제88조(전 제81조)와
군인연금법 제38조(전 제33조)·제5조·제52조(전 제8조), 사립학교교직원 연금법 제42조의 준용을 옮긴다.
조문 원문은 싣지 않는다. 참조와 확인하지 못한 옛 버전은 `docs/opens65/rules.json`, `docs/opens65/rules_notes.md`에 있다.

1. **원자 사실**(`World`의 값 필드): 퇴직일, 형 확정일, 범행 시기, 청구일처럼 인정사실 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 원자 사실로 풀지 못한 판단. `Assessments`에만 쓴다.
   법원이 다툰 점에 대해 내린 평가를 여기로 받으면 순환이므로 그 쟁점은 미증명으로 둔다.
3. **법령 규칙**(`def`). 판례에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

판결이 말하지 않은 사실에서 부정 결론이 나오지 않도록, 값 필드는 `Option`이고 부정 결론은
"그 값이 `some …`이다"라는 전제가 있어야만 나온다. `= none`은 전제로 쓰지 않는다. 사람 검토 전이다.

다루지 않는 것: 산재, 건강보험, 징계 자체의 적법성, 환수처분의 재량·신뢰보호 제한, 환수금의 공제, 분할연금, 소의 적법성,
군사기밀 보호법 위반에 따른 전액 지급제한(군인연금법 제38조 제4항), 시효의 특례(군인연금법 제52조 제2항·제4항).
-/

namespace VJK.Admin.PublicPension

/-! ## 원자 사실의 어휘 -/

/-- 급여를 정하는 연금법. -/
inductive Scheme
  /-- 공무원연금법. -/
  | civil
  /-- 군인연금법. -/
  | military
  /-- 사립학교교직원 연금법(제42조로 공무원연금법 제65조를 준용). -/
  | school
  deriving Repr, DecidableEq

/-- 공단이 든 급여 제한사유의 종류. -/
inductive Reason
  /-- 재직 중의 사유로 금고 이상의 형(제65조 제1항 제1호). -/
  | sentence
  /-- 탄핵 또는 징계에 의한 파면(제2호). -/
  | expulsion
  /-- 금품·향응 수수, 공금의 횡령·유용으로 징계 해임(제3호). -/
  | removal
  deriving Repr, DecidableEq

/-- 선고된 형. -/
inductive Penalty
  /-- 금고 이상의 형(징역·금고 등). 집행유예가 붙어도 여기에 든다. -/
  | imprisonment
  /-- 벌금 등 금고보다 가벼운 형. -/
  | lighter
  /-- 형의 선고유예. -/
  | suspendedImposition
  deriving Repr, DecidableEq

/-- 범죄사실의 시기. -/
inductive CrimeTime
  /-- 법원이 인정한 범행의 첫날과 마지막 날. -/
  | dated (first last : Date)
  /-- 법원이 공무원·교직원으로 재직하던 중의 범행이라고 인정했다. -/
  | inService
  /-- 법원이 퇴직한 뒤의 범행이라고 인정했다. -/
  | afterExit
  /-- 해임처분으로 공무를 맡지 않던 기간의 범행이다(뒤에 해임이 취소되어 복직). -/
  | whileRemoved
  deriving Repr, DecidableEq

/-- 범죄의 주관적 요소. 죄명에서 정해진다. -/
inductive Fault
  | intent
  /-- 직무와 관련이 있는 과실. -/
  | negligentOnDuty
  /-- 직무와 관련이 없는 과실. -/
  | negligentOffDuty
  deriving Repr, DecidableEq

/-- 형 하나의 대상이 된 범죄사실 하나. -/
structure Crime where
  time : CrimeTime
  fault : Fault
  /-- 내란·외환, 군형법의 반란·이적, 국가보안법(제10조 제외)의 죄(제65조 제4항). -/
  treason : Bool
  deriving Repr, DecidableEq

/-- 준 돈이나 받은 돈이 무엇에 관한 것인지(사실). -/
inductive Link
  /-- 자기의 직무에 관한 것이거나 자기의 지위를 이용한 것, 자기의 지위(승진 등)에 관한 것. -/
  | dutyOrPost
  /-- 직무·지위와 관련이 없는 사적인 것. -/
  | private_
  deriving Repr, DecidableEq

/-- 해임처분이 유지되는 징계사유 하나. -/
inductive Misconduct
  /-- 금품·향응을 받았다. `dutyOrPost`는 직무와 직접 관련되거나 공무원의 지위를 이용해 받은 것이다. -/
  | received (l : Link)
  /-- 금품·향응을 주었다. -/
  | gave (l : Link)
  /-- 공금을 횡령하거나 유용했다(법원이 다툼 없이 그렇게 인정한 경우만). -/
  | publicFunds
  /-- 업무상 배임 등 공금의 유용인지가 다투어지는 행위. -/
  | breach
  /-- 그 밖의 비위. -/
  | other
  deriving Repr, DecidableEq

/-- 퇴직(신분 상실). -/
inductive Exit
  /-- 의원면직·정년·명예퇴직·파면·해임·전역 등 처분이나 발령으로 퇴직한 날. -/
  | actual (d : Date)
  /-- 당연퇴직사유가 생긴 날. 그 뒤 사실상 근무했어도 이 날 신분을 잃는다. -/
  | byLaw (d : Date)
  deriving Repr, DecidableEq

/-- 문제된 급여의 지급 방식. -/
inductive Pay
  /-- 매월 이행기가 오는 연금. -/
  | pension
  /-- 일시금·퇴직수당. -/
  | lump
  deriving Repr, DecidableEq

/-- `YYYYMM` 꼴의 달. -/
abbrev Month := Nat

/-- 문제된 급여분의 끝. -/
inductive DueTo
  | until_ (m : Month)
  /-- 끝을 정하지 않고 장래의 급여분 모두. -/
  | onward
  deriving Repr, DecidableEq

/-- 문제된 급여가 어느 기간에 대응하는지. -/
inductive Part
  /-- 급여 전체(또는 지금 연금법의 기간에 대응하는 부분). -/
  | whole
  /-- 합산한 종전 기간에 대응하는 부분. 그 기간에 적용되던 연금법을 적는다. -/
  | prior (s : Scheme)
  deriving Repr, DecidableEq

/-- 위헌결정 당시 소송의 단계. -/
inductive SuitStage
  /-- 그 규정이 재판의 전제가 되어 법원에 계속 중이었다(당해·동종·병행사건). -/
  | pending
  /-- 위헌결정 뒤에 제소했다(일반사건). -/
  | later
  deriving Repr, DecidableEq

/-- 사립학교 교직원의 지위. -/
inductive SchoolRole
  | teacher
  | clerk
  deriving Repr, DecidableEq

/-- 퇴직이나 사망으로 추상적으로 생기는 급여. 급여사유 발생일이 다르다. -/
inductive Benefit
  /-- 공무원연금법의 퇴직급여. 판결이 퇴직연금인지 퇴직일시금인지 밝히지 않은 경우다. 어느 쪽이든 급여사유가 언제 생기는지는 `AccruedOn`이 조문에서 끌어낸다. -/
  | retirement
  /-- 퇴직과 동시에 받을 수 있는 급여(퇴직일시금, 퇴직수당, 개시연령 요건이 없는 퇴직급여). -/
  | onExit
  /-- 개시연령 등 지급개시 요건이 따로 있는 퇴직연금. -/
  | pension
  /-- 유족급여. -/
  | survivor
  /-- 장해(폐질)급여. -/
  | disability
  deriving Repr, DecidableEq

/-- 시효가 문제된 권리. -/
inductive Right
  /-- 지급결정 전의 추상적 급여청구권. -/
  | abstract (b : Benefit)
  /-- 지급결정으로 생긴 구체적 연금수급권(기본권). 다른 유족에게 법률상 이전된 것을 포함한다. -/
  | basic
  /-- 구체적 연금수급권에서 매달 생기는 월별 수급권. 몇 월분인지를 적는다. 지급일은 `payday`가 정한다. -/
  | monthly (m : Month)
  deriving Repr, DecidableEq

/-- 권리자가 한 행위. -/
inductive Act
  /-- 급여의 지급 청구(수급권 이전 청구를 포함한다). -/
  | claim (d : Date)
  /-- 파면처분 무효확인의 소. -/
  | expulsionNullitySuit (d : Date)
  deriving Repr, DecidableEq

/-- 재직기간에 넣을지가 문제된 기간의 종류. -/
inductive Service
  /-- 그 연금법의 공무원·군인 신분으로 근무했는지가 문제된 기간(제25조 제1항). -/
  | own
  /-- 종전 연금법이 적용되던 재직·복무기간(제25조 제2항의 합산). -/
  | prior
  /-- 임용 전 현역병·지원하지 않고 임용된 부사관 복무기간(제25조 제3항 제1호). -/
  | conscript
  /-- 임용 전 사회복무요원 복무기간(제25조 제3항 제1호, 시행령 제18조). -/
  | socialService
  /-- 장교 등으로 임용되기 전의 무관후보생 교육기간. 장교·준사관·부사관으로 복무하다가 지원한 경우(현행 군인연금법
  제5조 제2항이 복무기간에 넣는다)는 여기에 적지 않는다. -/
  | cadet
  /-- 병의 전투종사기간을 군인연금법의 3배로 계산할 때 더해지는 부분. -/
  | enlistedCombatBonus
  /-- 1948. 8. 15.부터 1959. 12. 31.까지 공무원으로 재직한 기간(1982년 전부개정법 부칙 제7조 제2항의 소급통산). -/
  | retroactive
  /-- 1982년 전부개정법 부칙 제7조 제2항의 소급통산에서, 대통령령으로 정하는 임시직원으로 근무한 기간. -/
  | temporaryByDecree
  deriving Repr, DecidableEq

/-- 그 뒤의 근무기간이 문제된 일(사실). 이것이 당연퇴직사유인지는 `Forfeits`가 정한다. -/
inductive StatusEvent
  /-- 형의 선고유예가 확정되었다. -/
  | suspendedImpositionFinal
  deriving Repr, DecidableEq

/-- 사회복무요원 복무기간을 2년까지만 넣는 규정이 효력이 없다고 다툰 까닭. -/
inductive CapFlaw
  /-- 공무원연금법 제25조 제3항 제1호의 포괄위임. -/
  | blanketDelegation
  /-- 시행령 제18조 제2호의 복위임. -/
  | subdelegation
  /-- 현역병과의 차별. -/
  | conscriptEquality
  /-- 다시 임용된 공무원(종전 재직기간 전부 합산)과의 차별. -/
  | rehiredEquality
  /-- 인간다운 생활을 할 권리의 침해. -/
  | decentLife
  /-- 행복추구권의 침해. -/
  | happiness
  /-- 병역의무 이행으로 인한 불이익한 처우(헌법 제39조 제2항). -/
  | militaryDuty
  deriving Repr, DecidableEq

/-- 종전 기간에 대해 받은 급여. -/
inductive PriorBenefit
  /-- 퇴직급여를 일시금으로 받았다. -/
  | paidLump
  /-- 퇴직연금·조기퇴직연금·퇴역연금을 받는다. -/
  | paidPension
  /-- 아직 청구하지 않았고 시효로 소멸하지도 않았다. -/
  | unclaimed
  /-- 퇴직급여를 받을 권리가 시효로 소멸해 받지 못했다. -/
  | lapsed
  /-- 퇴직급여가 아니라 군인연금법의 상이연금을 받는다. -/
  | injuryPension
  deriving Repr, DecidableEq

/-- 이미 지급한 군인연금법상 급여를 환수하면서 든 사유. -/
inductive ClawbackCause
  /-- 허위 기타 부정한 방법으로 급여를 받았다. -/
  | fraud
  /-- 전역한 뒤 내란·반란 등의 죄로 금고 이상의 형을 받았다. -/
  | treasonSentence
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. -/
structure World where
  -- 신분
  /-- 문제된 급여의 연금법. -/
  scheme : Option Scheme
  /-- 임용일. 재직기간을 합산한 사람은 최초 임용일을 적는다. -/
  hiredOn : Option Date
  /-- 퇴직. -/
  exit : Option Exit
  -- 급여 제한(제65조)
  /-- 공단이 든 제한사유. -/
  reason : Option Reason
  /-- 그 사유가 된 형. -/
  penalty : Option Penalty
  /-- 그 형이 확정되었다. -/
  final : Option Bool
  /-- 그 형이 확정된 날. -/
  finalOn : Option Date
  /-- 그 형 하나의 대상이 된 범죄사실 전부. -/
  crimes : Option (List Crime)
  /-- 형 선고 뒤 사면·복권을 받았다(형 선고 효력이 재심으로 없어진 것은 아니다). -/
  pardoned : Option Bool
  /-- 사립학교 교직원의 지위. -/
  schoolRole : Option SchoolRole
  /-- 그 형 때문에 정관·취업규칙 등에 따라 퇴직했다. -/
  leftBySentence : Option Bool
  /-- 파면된 날. -/
  expelledOn : Option Date
  /-- 징계 해임된 날. -/
  removedOn : Option Date
  /-- 해임처분이 유지되는 징계사유 전부. -/
  misconducts : Option (List Misconduct)
  -- 문제된 급여분
  pay : Option Pay
  dueFrom : Option Month
  dueTo : Option DueTo
  part : Option Part
  /-- 군인으로 퇴역(전역)한 날. 군인연금법상 급여사유가 생긴 날이다. -/
  militaryExitOn : Option Date
  /-- 급여 제한의 소급 규정(2009. 12. 31. 부칙) 또는 면직의 근거규정에 대한 위헌결정과 이 소송의 관계. -/
  suitStage : Option SuitStage
  -- 시효(제88조)
  right : Option Right
  /-- 유족급여의 원인이 된 사망일. -/
  diedOn : Option Date
  /-- 장해(폐질) 상태가 확정된 날. -/
  disabledOn : Option Date
  /-- 권리자가 그 권리에 관하여 한 행위로서 법원이 인정한 것 전부. 권리자가 아무 행위도 더 하지 않았다는 뜻이 아니다.
  시효를 중단시킬 행위는 시효완성을 다투는 쪽이 밝혀야 하므로([법리 interruption_burden]), 법원이 인정하지 않은 행위는 없는 것으로 다룬다. -/
  acts : Option (List Act)
  /-- 공단이 시효 완성을 들어 지급을 거절한 날. -/
  refusedOn : Option Date
  -- 재직기간(제25조, 제26조)
  service : Option Service
  /-- 문제된 기간의 첫날과 끝날. -/
  periodFrom : Option Date
  periodTo : Option Date
  /-- 문제된 기간에 그 사람이 공무원의 신분이 아닌 직원이었다. -/
  nonOfficial : Option Bool
  /-- 문제된 기간이 당연퇴직사유가 생긴 뒤의 사실상 근무기간이다. -/
  afterForfeiture : Option Bool
  /-- 당연퇴직 등으로 신분을 잃은 날. 파면·해임·면직으로 떠났다가 그 처분이 취소되거나 무효로 되어 복직한
  사람은 신분을 잃은 것이 아니므로 그 처분일을 여기에 적지 않는다. -/
  statusLostOn : Option Date
  /-- 신분을 잃은 뒤 다시 임용된 날. 해임 등이 취소되어 복직한 날은 적지 않는다. -/
  rehiredOn : Option Date
  /-- 합산·산입을 신청한 날. -/
  appliedOn : Option Date
  /-- 신청 없이 퇴직했다. 신청한 사람이면 `some false`다. -/
  neverApplied : Option Bool
  /-- 신청할 때 공무원으로 재직 중이었다. -/
  inOfficeAtApplication : Option Bool
  /-- 1995. 12. 31. 현재 공무원으로 재직 중이었다. -/
  inOffice19951231 : Option Bool
  /-- 2000. 12. 31. 현재 공무원으로 재직 중이었다. -/
  inOffice20001231 : Option Bool
  /-- 현역병 복무기간이 종전 재직기간에 이미 산입되었다. -/
  conscriptInPrior : Option Bool
  /-- 본인이 현역병 복무기간의 산입을 원하지 않았다. -/
  optedOut : Option Bool
  /-- 공단이 그 기간의 산입 여부를 판단한 날. -/
  decidedOn : Option Date
  /-- 종전 기간에 대해 받은 급여. -/
  priorBenefit : Option PriorBenefit
  /-- 합산을 인정받았다. -/
  merged : Option Bool
  /-- 종전 퇴직이, 위헌으로 결정된 법률규정에 의한 면직이다. -/
  dismissedUnderVoidLaw : Option Bool
  -- 2027-01에 더한 원자 사실
  /-- 급여를 감액·환수한 처분의 날. -/
  dispositionOn : Option Date := none
  /-- 이미 지급한 군인연금법상 급여의 환수 사유로 든 것. -/
  clawbackCause : Option ClawbackCause := none
  /-- 태어난 날(퇴직연금의 개시연령을 셈한다). -/
  bornOn : Option Date := none
  /-- 문제된 기간이 이 일이 있은 뒤에 사실상 근무한 기간이다. -/
  servedAfter : Option StatusEvent := none
  /-- 기간을 정하여 임용된 국·공립대학 교원의 임용기간이 끝난 날. 재임용을 거부당했다가 그 거부처분이 취소된 사람도 적는다. -/
  termEndedOn : Option Date := none
  /-- 공단이 소급통산을 승인했다(1982년 전부개정법 부칙 제7조 제2항). -/
  retroApproved : Option Bool := none
  -- 평가적 원시 술어
  /-- [평가] 소속 상관의 정당한 직무상 명령에 따르다가 과실로 죄를 지었다. -/
  followingOrder : Prop
  /-- [평가] `breach`가 공금의 횡령·유용에 해당한다. -/
  breachIsMisuse : Prop
  /-- [평가] 직무·지위와 관련 없이 금품을 준 것도 제3호의 금품 수수에 든다. -/
  privateMoneyCovered : Prop
  /-- [평가] 금품 수수·공금 횡령·유용이 해임의 주된 징계사유다. -/
  mainReason : Prop
  /-- [평가] 그 사유만으로도 해임할 수 있을 정도다. -/
  sufficientAlone : Prop
  /-- [평가] 일반사건에서 법적 안정성·신뢰보호가 앞서 위헌결정의 소급효가 제한된다. -/
  stabilityPrevails : Prop
  /-- [평가] 소멸시효 완성을 주장하는 것이 신의칙에 반하는 권리남용이다. -/
  abuse : Prop
  /-- [평가] 군인연금법 제38조(구 제33조) 제1항에 따라 그 급여를 감액할 수 있다. 옛 조문을 확인하지 못해 풀지 않았다. -/
  militaryReduction : Prop
  /-- [평가] 합산한 종전 기간의 연금법이 지금 연금법과 다를 때, 그 범행·파면·해임이 종전 기간에 대응하는 급여분에도
  재직(복무) 중의 사유로 미친다. 합산 뒤의 사유가 종전 연금법의 부분에 미치는지 정한 조문이나 판결을 찾지 못해 풀지 않았다.
  범행·처분이 어느 기간의 것인지 가르는 필드가 없어, 종전 기간 중의 사유도 여기서 받는다. -/
  causeReachesPrior : Prop
  /-- [평가] 급여사유가 2009. 1. 1. 전에 생긴 일시금이나 그 전의 급여분을, 그날 뒤에 확정되거나 지급할 때에도 구법에 따라 감액할 수 있다. -/
  oldTextSurvives : Prop
  /-- [평가] 신청기한 조문을 확인하지 못한 시기(1996. 1. 1. 전, 2007. 11. 5. 뒤 2021. 3. 16. 전)의 신청이 기한을 지켰다. -/
  deadlineMet : Prop
  /-- [평가] 구 병역법 시행령 제151조(2011. 11. 23. 개정 전)가 정하지 않는 사회복무요원 기간을 산입할 수 있다. -/
  otherSocialService : Prop
  /-- [평가] 퇴직한 사람에게 2010년 한 해 합산신청을 허용한 법률 제9905호 부칙 제4조 제1항의 요건을 갖췄다. -/
  lateApplicant : Prop
  /-- [평가] 임용기간이 끝나도 신분관계가 끝나지 않는다고 볼 특별한 사정이 있다(2009두416). -/
  termSpecial : Prop := False
  /-- [평가] 상이연금을 받는 퇴직군인인데도 합산을 허용할 특별한 사정이 있다(2014두41534). -/
  injurySpecial : Prop := False
  /-- [평가] 2년 한도 규정에 그 흠이 있어 효력이 없다. -/
  capFlawed : CapFlaw → Prop := fun _ => False

/-- 퇴직의 날짜. -/
def Exit.date : Exit → Date
  | .actual d => d
  | .byLaw d => d

/-! ## 1. 형벌에 따른 감액사유: 제65조 제1항 제1호 -/

/-- 제1호의 문언. -/
inductive Text
  /-- 2009. 12. 31. 법률 제9905호 전. 재직 중의 사유로 금고 이상의 형. 과실범 예외가 없다.
  헌법불합치(2005헌바33, 2007. 3. 29.)로 2008. 12. 31.까지만 효력이 있다. -/
  | old
  /-- 법률 제9905호부터. 직무와 관련 없는 과실, 상관의 정당한 직무상 명령에 따르다가 한 과실을 뺀다. -/
  | amended
  deriving Repr, DecidableEq

/-- 그 사람에게 생긴 사유가 문제된 급여분에 미친다.
* 지금 연금법의 급여분이면 미친다.
* 같은 연금법의 종전 기간을 합산했으면 연속해 재직한 것으로 보아 미친다([법리] 2007다56876). 합산제외신청을 해서 뺀 기간은
  합산한 기간이 아니므로 `prior`로 적지 않는다.
* 다른 연금법의 종전 기간이면 `causeReachesPrior`를 받는다. 99두7258·2014다234032는 그 부분을 종전 연금법이 정한다는 데서
  그치고, 합산 뒤의 범행이 그 법의 "재직(복무) 중의 사유"인지는 말하지 않는다. 그래서 어느 쪽 결론도 나오지 않는다. -/
def ReachesPart (w : World) : Prop :=
  w.part = some .whole ∨ ∃ s, w.part = some (.prior s) ∧ (w.scheme = some s ∨ w.causeReachesPrior)

/-- 문제된 급여분에 대하여 재직 중의 범행이다(`ReachesPart`). 직무와 관련이 있는지는 묻지 않는다([법리] 95누14046).
* 날짜로 볼 때는 임용일부터 퇴직일 전날까지와 겹치면 된다. 퇴직일은 그날 0시에 신분을 잃는다([법리] 85누531).
* [법리] 해임되어 공무를 맡지 않던 기간은 뒤에 해임이 취소되어도 재직 중이 아니다(2005두3646). -/
def InService (w : World) (c : Crime) : Prop :=
  match c.time with
  | .dated a b => (∃ h, w.hiredOn = some h ∧ h ≤ b) ∧ (∃ e, w.exit = some e ∧ a < e.date) ∧
      ReachesPart w
  | .inService => ReachesPart w
  | .afterExit => False
  | .whileRemoved => False

/-- 법률 제9905호가 뺀 과실범이다. -/
def ExemptNegligence (w : World) (c : Crime) : Prop :=
  c.fault = .negligentOffDuty ∨ (c.fault = .negligentOnDuty ∧ w.followingOrder)

/-- 범죄사실 하나가 문언 `t`의 "재직 중의 사유"다. -/
def Counts (w : World) (t : Text) (c : Crime) : Prop :=
  InService w c ∧ (t = .amended → ¬ ExemptNegligence w c)

/-- 형이 확정되었다. -/
def Final (w : World) : Prop := w.final = some true ∨ ∃ f, w.finalOn = some f

/-- 문제된 급여분을 정하는 연금법.
[법리] 다른 연금법의 기간을 합산해도 그 기간에 대응하는 급여의 제한·환수는 종전 연금법에 따른다(99두7258, 2014다234032).
같은 연금법 안에서 합산한 기간은 연속해 재직한 것으로 보므로 재임용 뒤의 사유로 전체가 감액된다(2007다56876). -/
def Governs (w : World) (s : Scheme) : Prop :=
  (w.part = some .whole ∧ w.scheme = some s) ∨ w.part = some (.prior s)

/-- 준용의 한계.
[법리] 사립학교 사무직원은 형 때문에 정관·취업규칙 등에 따라 퇴직한 때에만 제1호를 준용한다(2002다19933).
공무원에게는 이 제한이 없다. 군인은 옛 조문을 확인하지 못해 `militaryReduction`을 받는다(그래서 군인이라는
사실만으로 감액사유가 없다는 결론도 나오지 않는다).
지금 연금법(`scheme`)이 아니라 문제된 급여분을 정하는 연금법(`Governs`)으로 가른다. 공무원이나 사립학교 교직원으로
퇴직했어도 합산한 군 복무기간분은 군인 갈래, 합산한 사립학교 재직기간분은 사립학교 갈래에 든다(99두7258, 2002다19933). -/
def RoleOk (w : World) : Prop :=
  Governs w .civil ∨
  (Governs w .military ∧ w.militaryReduction) ∨
  (Governs w .school ∧
    (w.schoolRole = some .teacher ∨ (w.schoolRole = some .clerk ∧ w.leftBySentence = some true)))

/-- 제1호의 감액사유다(문언 `t`).
[법리] 형 하나가 재직 중의 죄와 퇴직 뒤의 죄에 함께 선고된 경합범이어도, 재직 중의 죄가 들어 있으면 된다
(2005두8740, 2020두40693). 재직 중의 죄만으로 금고 이상의 형이 나왔을지는 따지지 않는다.
사면·복권은 이미 생긴 효과를 바꾸지 않으므로(사면법 제5조 제2항) 요건에 넣지 않는다. -/
def SentenceGround (w : World) (t : Text) : Prop :=
  w.penalty = some .imprisonment ∧ Final w ∧
  (∃ cs, w.crimes = some cs ∧ ∃ c ∈ cs, Counts w t c) ∧ RoleOk w

/-! ## 2. 파면·해임에 따른 감액사유: 제65조 제1항 제2호·제3호 -/

/-- 제2호: 징계에 의하여 파면되었다. 파면처분이 취소되거나 무효가 되지 않은 경우만 `expelledOn`에 적는다. -/
def ExpulsionGround (w : World) : Prop := (∃ d, w.expelledOn = some d) ∧ ReachesPart w

/-- 징계사유 하나가 제3호의 금품·향응 수수나 공금의 횡령·유용이다.
[법리] 금품 수수는 받는 것과 주는 것을 모두 말하고, 자기 지위·직무에 관한 청탁을 위해 준 것도 든다(2017두46127).
[법리] 직무와 관련 없고 지위를 이용한 것도 아닌 사적 관계의 수수는 들지 않는다(2011두28981). -/
def Covered (w : World) : Misconduct → Prop
  | .received .dutyOrPost => True
  | .gave .dutyOrPost => True
  | .received .private_ => False
  | .gave .private_ => w.privateMoneyCovered
  | .publicFunds => True
  | .breach => w.breachIsMisuse
  | .other => False

/-- 날 `d`의 해임에 제3호가 적용된다. 도입일은 연금법마다 다르고, 시행 전에 급여사유가 생긴 사람은 종전 규정에 따른다.
* 공무원연금법: 2005. 5. 31. 법률 제7543호로 신설, 2005. 7. 1. 시행(그 부칙). 사립학교는 이 조문을 준용한다.
* 군인연금법: 2006. 10. 4. 법률 제8023호로 제33조 제1항 제3호를 신설, 그날 시행(그 부칙 제1항·제2항, 현행 부칙의
  급여사유 발생 경과조치 제9항).
어느 연금법의 급여분인지 모르면 적용된다는 결론이 나오지 않는다. -/
def RemovalClauseApplies (w : World) (d : Date) : Prop :=
  ((Governs w .civil ∨ Governs w .school) ∧ 20050701 ≤ d) ∨ (Governs w .military ∧ 20061004 ≤ d)

/-- 제3호의 감액사유다.
[법리] 여러 징계사유가 겹칠 때 금품·공금 사유가 주된 사유도 아니고 그것만으로 해임할 정도도 아니면
제3호에 해당하지 않는다(2011두11488). -/
def RemovalGround (w : World) : Prop :=
  (∃ d, w.removedOn = some d ∧ RemovalClauseApplies w d) ∧ ReachesPart w ∧
  ∃ ms, w.misconducts = some ms ∧ (∃ m ∈ ms, Covered w m) ∧
    ((∀ m ∈ ms, Covered w m) ∨ w.mainReason ∨ w.sufficientAlone)

/-- 공단이 든 사유가 제65조 제1항의 감액사유다. `t`는 그 처분에 적용된 제1호의 문언이다. -/
def Ground (w : World) (t : Text) : Prop :=
  (w.reason = some .sentence ∧ SentenceGround w t) ∨
  (w.reason = some .expulsion ∧ ExpulsionGround w) ∨
  (w.reason = some .removal ∧ RemovalGround w)

/-! ## 3. 헌법불합치·부칙과 급여분별 감액 -/

/-- 위헌결정이 이 소송에 미친다.
[법리] 당해·동종·병행사건에는 미친다. 일반사건에도 원칙으로 미치지만 법적 안정성·신뢰보호를 위해 제한될 수 있다
(2015다233982). 일반사건은 제한되지 않는다는 판단까지 있어야 미친다. -/
def StruckReaches (w : World) : Prop :=
  w.suitStage = some .pending ∨ (w.suitStage = some .later ∧ ¬ w.stabilityPrevails)

/-- 일반사건이고 소급효가 제한된다.
[법리 struck_reaches_pending] 위헌결정 때 법원에 계속 중이던 사건(`pending`)에는 위헌결정이 미치므로 제한이 없다(2001두6111, 2011두22273). -/
def StruckLimited (w : World) : Prop :=
  w.suitStage = some .later ∧ w.stabilityPrevails

/-- 연금은 감액사유가 생긴 날이 속하는 달까지 감액하지 않는다(시행령 제61조 제1항, 전 제55조 제1항).
일시금·퇴직수당은 이미 지급했어도 감액분을 환수한다(제37조, 전 제31조). -/
def PayReached (w : World) (m : Month) : Prop :=
  (w.pay = some .pension ∧ ∃ f, w.finalOn = some f ∧ f / 100 < m) ∨ (w.pay = some .lump ∧ Final w)

/-- 파면·해임일 `d`에 생긴 감액사유가 달 `m`의 급여에 미친다(같은 조문). -/
def DisciplineReached (w : World) (d : Date) (m : Month) : Prop :=
  (w.pay = some .pension ∧ d / 100 < m) ∨ w.pay = some .lump

/-- 달 `m`에 이행기가 오는 공무원·사립학교 급여를 제1호로 감액할 수 있다(제65조 제1항, 전 제64조 제1항. 법률 제9905호는 부칙 제1조
본문에 따라 2010. 1. 1. 시행).
* 2008. 12.까지: 구법 문언(헌법불합치결정이 정한 시한까지 계속 적용). 형이 2009. 1. 1. 이후 확정되면 `oldTextSurvives`를 받는다.
* 2009. 1.~12.: 구법은 효력을 잃었고 개선입법이 없었다. 2009. 12. 31. 법률 제9905호 부칙 제1조 단서·제7조 제1항 단서 후단
  (사립학교는 법률 제9908호 부칙 제1조 단서)이 2009. 1. 1.로 소급시켰으나 위헌(2010헌바354 등 2013. 8. 29.,
  2013헌바170 2013. 9. 26.)이다. 그래서 위헌결정의 효력이 미치지 않는 사건에서만 감액할 수 있다.
  [법리 old_text_expired] 구법은 시한이 지난 2009. 1. 1.부터 효력을 잃었다(2013두6435, 2014다12270).
* 2010. 1.부터: 개정 문언. [법리] 급여사유가 그 전에 생겼어도 이 뒤에 이행기가 오는 연금에 적용한다
  (2013두26552, 2014다12270). [법리 pension_cut_equal] 퇴직연금수급자를 합리적 이유 없이 차별하는 것도 아니다(2014다12270). 일시금·퇴직수당은 급여사유가 2010. 1. 1. 전에 생겼으면 부칙 제7조 제1항 본문에 따라
  종전 규정에 따르므로 개정 문언을 적용하지 않는다.
* [법리] 시한이 지날 때 법원에 계속 중이던 사건에도 2008. 12. 31.까지는 구법을 적용한다(2013두6435). -/
def SentenceReduces (w : World) (m : Month) : Prop :=
  PayReached w m ∧
  ((m < 200901 ∧ SentenceGround w .old ∧
      ((∃ f, w.finalOn = some f ∧ f < 20090101) ∨ w.oldTextSurvives)) ∨
   (200901 ≤ m ∧ m < 201001 ∧ SentenceGround w .amended ∧ StruckLimited w) ∨
   (201001 ≤ m ∧ SentenceGround w .amended ∧
      (w.pay = some .pension ∨ ∃ e, w.exit = some e ∧
        (20100101 ≤ e.date ∨ (20090101 ≤ e.date ∧ StruckLimited w) ∨ w.oldTextSurvives))))

/-- 달 `m`의 급여를 공단이 든 사유로 감액할 수 있다. 군인연금법이 정하는 부분은 `militaryReduction`을 받는다. -/
def ReducedAt (w : World) (m : Month) : Prop :=
  (Governs w .military ∧ w.militaryReduction) ∨
  ((Governs w .civil ∨ Governs w .school) ∧
    ((w.reason = some .sentence ∧ SentenceReduces w m) ∨
     (w.reason = some .expulsion ∧ ExpulsionGround w ∧ ∃ d, w.expelledOn = some d ∧ DisciplineReached w d m) ∨
     (w.reason = some .removal ∧ RemovalGround w ∧ ∃ d, w.removedOn = some d ∧ DisciplineReached w d m)))

/-- 달 `m`이 문제된 급여분에 든다. -/
def InDue (w : World) (m : Month) : Prop :=
  (∃ a, w.dueFrom = some a ∧ a ≤ m) ∧
  (w.dueTo = some .onward ∨ ∃ b, w.dueTo = some (.until_ b) ∧ m ≤ b)

/-- 문제된 급여분 전부를 감액할 수 있다. -/
def ReducedThroughout (w : World) : Prop :=
  (∃ m, InDue w m) ∧ ∀ m, InDue w m → ReducedAt w m

/-- 문제된 급여분 가운데 감액할 수 있는 것이 없다. -/
def NowhereReduced (w : World) : Prop :=
  (∃ m, InDue w m) ∧ ∀ m, InDue w m → ¬ ReducedAt w m

/-- 2008. 12. 31.까지의 처분이 그 당시의 문언으로는 문제된 연금 전부(장래의 급여분 포함)를 제1호로 감액할 수 있는 것이었다.
[법리] 처분이 위법한지는 특별한 사정이 없으면 처분 당시의 법령으로 판단한다(2020두39297, 2019다264700).
감액은 형이 확정된 달의 다음 달부터다(시행령 제55조 제1항, `PayReached`). 처분 뒤의 법 변경(2009년의 공백, 개정 문언)으로
그 뒤의 급여분이 어떻게 되는지는 말하지 않는다. 그것은 `ReducedThroughout`이 달마다 따진다. -/
def ReducibleAtDisposition (w : World) : Prop :=
  (∃ d, w.dispositionOn = some d ∧ d < 20090101) ∧ w.reason = some .sentence ∧
  (Governs w .civil ∨ Governs w .school) ∧ SentenceGround w .old ∧
  (∃ m, InDue w m) ∧ ∀ m, InDue w m → PayReached w m

/-! ### 감액 비율: 시행령 제61조 제1항 (전 제55조 제1항) -/

/-- 퇴직급여의 감액 비율(분자, 분모). `months`는 재직기간의 달수다. -/
def benefitCut (r : Reason) (months : Nat) : Nat × Nat :=
  match r with
  | .removal => if months < 60 then (1, 8) else (1, 4)
  | _ => if months < 60 then (1, 4) else (1, 2)

/-- 퇴직수당의 감액 비율. -/
def allowanceCut : Reason → Nat × Nat
  | .removal => (1, 4)
  | _ => (1, 2)

/-- 감액한 퇴직급여. 낸 기여금과 이자의 합계(`floor`) 아래로 줄일 수 없다(제65조 제1항 뒷문장). -/
def reducedBenefit (amount floor : Nat) (cut : Nat × Nat) : Nat :=
  max (min amount floor) (amount - amount * cut.1 / cut.2)

/-! ### 전액 지급제한: 제65조 제4항 (전 제64조 제3항), 군인연금법 제38조 제4항 (전 제33조 제3항) -/

/-- 전액 지급제한 규정이 그 급여에 적용된다. 군인연금법의 규정은 1994. 1. 5. 개정으로 생겼고, 1994. 7. 1. 전에
급여사유가 생긴 사람에게는 종전 규정을 쓴다(그 부칙 제2항, 99두7258). 공무원연금법의 신설 시기는 확인하지 못해
시기 조건을 두지 않았다. -/
def TreasonClauseApplies (w : World) : Prop :=
  Governs w .civil ∨ Governs w .school ∨
  (Governs w .military ∧ ∃ d, w.militaryExitOn = some d ∧ 19940701 ≤ d)

/-- 내란·외환·반란·이적·국가보안법 위반으로 금고 이상의 형이 확정되어 급여를 지급하지 않는다.
[법리] 옛 문언에 "재직 중의 사유"가 없던 때에도 재직 중의 범행이어야 한다(2000두4514). -/
def Withheld (w : World) : Prop :=
  TreasonClauseApplies w ∧ w.penalty = some .imprisonment ∧ Final w ∧
  ∃ cs, w.crimes = some cs ∧ ∃ c ∈ cs, c.treason = true ∧ InService w c

/-- 이미 지급한 급여 가운데 군인연금법이 정하는 부분을 그 사유로 환수할 수 있다(군인연금법 제15조 제1항).
* 1994. 1. 5. 법률 제4705호(1994. 7. 1. 시행) 전: 허위 기타 부정한 방법으로 받은 급여만 환수한다. 제33조 제1항의 급여 제한은
  앞으로 지급할 급여를 줄이는 규정이고 환수 규정이 아니다(시행령 제42조 "지급될 급여액중에서").
* 그 법부터: 급여를 받은 뒤 급여의 사유가 소급하여 소멸한 때(제2호) 등에도 환수한다. 다만 1994. 7. 1. 전에 급여사유가 생긴 사람,
  곧 그 전에 전역한 사람에 대한 급여는 종전 규정에 따른다(그 부칙 제2항). 내란죄 등의 형이 제2호에 드는지는 다툼이 없어
  든다고 보아 넓게 적었다(이 술어의 부정만 쓴다).
합산한 군 복무기간분은 군인연금법이 정한다(`Governs`, 99두7258, 2014다234032). -/
def MilitaryClawback (w : World) : Prop :=
  Governs w .military ∧
    (w.clawbackCause = some .fraud ∨
      (w.clawbackCause = some .treasonSentence ∧ ∃ d, w.militaryExitOn = some d ∧ 19940701 ≤ d))

/-! ## 4. 급여를 받을 권리의 시효: 제88조 제1항 (전 제81조 제1항), 군인연금법 제52조 (전 제8조) -/

/-- 몇 월분 연금의 지급일: 그 달 25일(군인연금법 시행령 제32조 제1항, 공무원연금법 시행령 제31조). 토요일이나 공휴일이면
앞당기지만 그 며칠이 문제된 판결은 없어 옮기지 않았다. -/
def payday (m : Month) : Date := m * 100 + 25

/-- 퇴직연금의 지급이 시작되는 날. 1995. 12. 31. 이전에 임용되어 20년 이상 재직하고 2017년이나 2018년에 퇴직한 공무원은
만 58세가 되는 날이다(2000. 12. 30. 법률 제6328호 부칙 제10조 제2항 제9호, 2018. 3. 20. 법률 제15523호 부칙 제11조).
다른 해에 퇴직한 사람의 개시연령은 옮기지 않았으므로 시작일을 말하지 않는다. -/
def PensionStart (w : World) (d : Date) : Prop :=
  ∃ b h e, w.bornOn = some b ∧ w.hiredOn = some h ∧ w.exit = some e ∧ h ≤ 19951231 ∧ h + 200000 ≤ e.date ∧
    20170101 ≤ e.date ∧ e.date ≤ 20181231 ∧ d = b + 580000

/-- 급여의 사유가 발생한 날.
* 퇴직과 동시에 받는 급여는 퇴직한 날. [법리] 당연퇴직이면 그 사유가 생긴 날이고 사실상 근무를 마친 날이 아니다(2011두242).
* 1983. 1. 1.부터 1995. 12. 31.까지 퇴직한 공무원의 퇴직급여는 종류를 몰라도 퇴직한 날이다. 20년 이상 재직했으면 퇴직연금을
  개시연령 없이 퇴직한 때부터 지급하고(구 공무원연금법 제46조 제1항), 20년 미만이면 퇴직한 때 퇴직일시금을 지급한다(제48조
  제1항. 법률 제3586호·제4334호 문언). 1996. 1. 1. 법률 제5117호부터 개시연령이 생겼다.
* 개시요건이 따로 있는 퇴직연금은 지급이 시작되는 날([하급심 법리] 2025구합54475).
* 유족급여는 사망일([법리] 2007두18314, 2011두13309).
* 장해급여는 퇴직한 뒤에 폐질상태로 된 경우 그 상태로 된 날(구 공무원연금법 제51조 제1항). 재직 중에 그 상태가 된 사람은 퇴직한
  때이지만 옮기지 않았으므로 결론이 나오지 않는다.
* 구체적 연금수급권(기본권)은 독립해 시효에 걸리지 않고, 월별 수급권은 매달 연금지급일부터 진행한다([법리] 2018두46780). -/
def AccruedOn (w : World) (d : Date) : Prop :=
  match w.right with
  | some (.abstract .onExit) => ∃ e, w.exit = some e ∧ e.date = d
  | some (.abstract .retirement) =>
      w.scheme = some .civil ∧ (∃ e, w.exit = some e ∧ e.date = d) ∧ 19830101 ≤ d ∧ d < 19960101
  | some (.abstract .pension) => PensionStart w d
  | some (.abstract .survivor) => w.diedOn = some d
  | some (.abstract .disability) => w.disabledOn = some d ∧ ∃ e, w.exit = some e ∧ e.date ≤ d
  | some .basic => False
  | some (.monthly m) => payday m = d
  | none => False

/-- 시효를 중단시키는 권리행사의 날.
[법리] 파면처분 무효확인의 소는 신분의 존속을 주장하는 것이어서 퇴직급여청구권의 행사가 아니다(90누2024). -/
def Act.exerciseDate : Act → Option Date
  | .claim d => some d
  | .expulsionNullitySuit _ => none

/-- 5년 뒤의 같은 날(민법 제160조). 없는 날(2월 29일)이면 그 숫자 이하의 마지막 날이 말일이 되어 비교가 맞는다. -/
def fiveYearsAfter (d : Date) : Date := d + 50000

/-- 날 `x`의 행사가 5년을 넘겼다. 첫날을 세지 않으면(민법 제157조 본문) 5년 뒤의 같은 날까지는 기간 안이다.
0시에 생긴 권리라면 하루 이르게 끝나지만 그 하루가 문제된 판결이 없어 옮기지 않았다. -/
def Late (accrued x : Date) : Prop := fiveYearsAfter accrued < x

/-- 급여를 받을 권리를 급여사유 발생일부터 5년간 행사하지 않아 시효기간이 지났다.
(공무원연금법 제88조 제1항, 전 제81조 제1항. 군인연금법 제52조, 전 제8조 제1항.)
기간 안의 행사가 없고([법리 interruption_burden] 중단사유는 시효완성을 다투는 쪽이 밝힌다, 96다46484), 기간이 지난 뒤에 처음 행사했거나 공단이 기간이 지난 뒤에 거절했다. 행사가 없다는 것만으로는
기간이 지났는지 알 수 없으므로, 어느 날도 모르면 지났다는 결론도 지나지 않았다는 결론도 나오지 않는다.
권리를 몰랐다는 사정은 진행을 막지 않는다([법리] 2011두242). 권리남용은 넣지 않았다. -/
def Expired (w : World) : Prop :=
  ∃ a, AccruedOn w a ∧ ∃ as, w.acts = some as ∧
    ((∃ x ∈ as, ∃ d, x.exerciseDate = some d) ∨ ∃ r, w.refusedOn = some r ∧ Late a r) ∧
    ∀ x ∈ as, ∀ d, x.exerciseDate = some d → Late a d

/-- 시효가 완성됐고 그 주장이 권리남용도 아니다. -/
def FinallyBarred (w : World) : Prop := Expired w ∧ ¬ w.abuse

/-- 시효기간은 지났으나 그 주장이 권리남용이어서 허용되지 않는다. -/
def AbusivelyRaised (w : World) : Prop := Expired w ∧ w.abuse

/-! ## 5. 재직기간의 계산·산입·합산: 제25조·제26조 (전 제23조·제24조), 군인연금법 제5조·제6조 -/

/-- 그 일로 공무원 신분을 잃는다(당연퇴직).
형의 선고유예: 구 지방공무원법 제61조·제31조 제5호(2001두205 s7이 옮긴 문언). 이 부분은 헌법재판소 2002. 8. 29. 2001헌마788
등 결정으로 위헌이 되었다(2003두14963, 2005두5628이 적은 대로). 그래서 그날 전에 확정된 선고유예에만 쓴다. 그 결정 전에 이미 생긴
당연퇴직에도 위헌결정의 소급효가 미치는지는 옮기지 않았다(2003두14963은 일반사건에서 제한했다).
[법리 forfeiture_stays] 뒤에 선고유예가 면소로 간주되는 등 사유가 없어져도 이미 생긴 당연퇴직의 효력은 그대로다(95누5905, 2001두205). -/
def Forfeits : StatusEvent → Prop
  | .suspendedImpositionFinal => True

/-- 문제된 기간에 적법한 신분이 없었다. 재직기간은 공무원으로 임명된 날부터 퇴직한 날까지의 기간이다(제25조, 구 제23조 제1항).
[법리 no_status] 당연퇴직 뒤의 사실상 근무기간은 기여금을 냈어도 재직기간이 아니다(95누6496, 2001두205, 2001다61012).
[법리 term_expiry] 기간을 정하여 임용된 국·공립대학 교원은 특별한 사정이 없는 한 임용기간이 끝나면 신분을 잃고,
[법리 renewal_refusal_annulled] 재임용거부처분이 판결로 취소되어도 신분이 그때로 소급해 돌아오지 않는다. 그래서 임용기간이 끝난
뒤 다시 임용될 때까지의 기간도 재직기간이 아니다(2009두416). 그동안 사실상 강의를 했거나 경력이 호봉에 반영된 것은 상관없다.
해임 뒤 그 처분이 취소되어 복직한 사람의 해임기간은 여기서 제외한다(이 술어로 신분이 없었다고 하지 않는다).
2005두3646은 그 기간의 범행이 재직 중의 사유가 아니라고 했을 뿐이고(`CrimeTime.whileRemoved`), 재직기간에 들지 않는다고
한 것이 아니다. -/
def NoStatus (w : World) : Prop :=
  w.nonOfficial = some true ∨ w.afterForfeiture = some true ∨ (∃ v, w.servedAfter = some v ∧ Forfeits v) ∨
  (∃ f t l r, w.periodFrom = some f ∧ w.periodTo = some t ∧
    (w.statusLostOn = some l ∨ (w.termEndedOn = some l ∧ ¬ w.termSpecial)) ∧ w.rehiredOn = some r ∧
    l ≤ f ∧ t ≤ r)

/-- 문제된 기간 전부가 임용일부터 신분을 잃은 날까지의 안에 있다(제25조 제1항). -/
def WithinTenure (w : World) : Prop :=
  ∃ h f t e, w.hiredOn = some h ∧ w.periodFrom = some f ∧ w.periodTo = some t ∧ w.exit = some e ∧
    h ≤ f ∧ t < e.date

/-- 합산 신청기한을 지켰다.
* 1996. 1. 1.~2007. 11. 5. 신청: 1995. 12. 29. 법률 제5117호 제24조 제1항은 임용된 날부터 2년,
  부칙 제5조는 1995. 12. 31. 현재 재직 중이던 사람에게 1997. 12. 31.까지로 정했다(2000두2211, 2001두7695).
  [법리] 기한을 알지 못했다는 사정은 묻지 않는다(2000두2211).
  [법리 cancel_notice_no_restart] 당연퇴직 뒤 사실상 근무한 기간의 채용계약을 취소한다는 통지가 뒤에 있었어도 재임용일과 기한은 그대로다(2001두7695).
  2년 기한이 없어진 날은 확인하지 못했고, 2007. 11. 5. 신청에 적용한 하급심(2007구합44856)까지만 쓴다.
* 2021. 3. 16. 뒤 신청: 시행령 제20조 제1항이 퇴직일 전날까지로 정한다. 재직 중 신청이면 된다(`ProperlyApplied`).
* 그 밖의 시기에 한 신청은 조문을 확인하지 못해 `deadlineMet`을 받는다. -/
def AppliedInTime (w : World) : Prop :=
  ∃ a, w.appliedOn = some a ∧
    if 20210316 ≤ a then True
    else if 19960101 ≤ a ∧ a ≤ 20071105 then
      (w.inOffice19951231 = some true ∧ a ≤ 19971231) ∨
      (∃ r, w.rehiredOn = some r ∧ 19960101 ≤ r ∧ a ≤ r + 20000)
    else w.deadlineMet

/-- 본인이 재직 중에 기한 안에 신청했다(제25조 제2항, 제26조 제1항).
[법리] 재직 중인 공무원만 신청할 수 있다(2014두43264, 2015두35789). 예외로 법률 제9905호 부칙 제4조 제1항은 일정한
퇴직자에게 시행 뒤 1년(2010년) 안의 신청을 허용했다(2013구합22598이 인용). -/
def ProperlyApplied (w : World) : Prop :=
  w.neverApplied = some false ∧
  ((w.inOfficeAtApplication = some true ∧ AppliedInTime w) ∨
   (w.lateApplicant ∧ ∃ a, w.appliedOn = some a ∧ 20100101 ≤ a ∧ a ≤ 20101231))

/-- 종전 기간을 합산할 수 있다.
[법리] 퇴직급여가 아니라 상이연금을 받는 퇴직군인의 복무기간은 특별한 사정이 없는 한 합산 대상이 아니다(2014두41534). -/
def PriorCounted (w : World) : Prop :=
  ProperlyApplied w ∧ ∃ b, w.priorBenefit = some b ∧ (b = .injuryPension → w.injurySpecial)

/-- 1948. 8. 15.~1959. 12. 31.의 재직기간을 소급통산한다(1982. 12. 28. 법률 제3586호 부칙 제7조 제2항 "재직한 기간이 있는
공무원은 공단의 승인을 얻어"). [법리 apply_in_office_retro] 신청할 때 공무원이어야 한다(89구8837). -/
def RetroCounted (w : World) : Prop :=
  w.neverApplied = some false ∧ w.inOfficeAtApplication = some true ∧ w.retroApproved = some true ∧
  ∃ f t, w.periodFrom = some f ∧ w.periodTo = some t ∧ 19480815 ≤ f ∧ t ≤ 19591231

/-- 임용 전 현역병 복무기간을 산입한다.
* 1982. 12. 28. 법률 제3586호(1983. 1. 1. 시행)가 산입 규정을 두었다. 그날 0시에 이미 신분을 잃은 사람에게는
  적용하지 않는다([법리] 85누531).
* 2000. 12. 30. 법률 제6328호(2001. 1. 1. 시행) 전에는 신청이 없어도 당연히 산입한다([법리] 86누142. 원하지 않은 경우는
  뺀다). 그날 전에 퇴직한 사람(현행 부칙 제15조 제9항)과 2000. 12. 31. 현재 재직 중인 사람(현행 부칙 제32조)에게는
  이 옛 규정을 계속 적용한다. 그 뒤 임용된 사람은 본인이 원해 신청해야 한다.
* [법리] 종전 재직기간에 이미 산입된 부분은 종전 기간과 함께 합산을 신청해야 한다(2001두7695). -/
def ConscriptCounted (w : World) : Prop :=
  if w.conscriptInPrior = some true then PriorCounted w
  else
    (∃ e, w.exit = some e ∧ 19830101 < e.date) ∧
    (((∃ d, w.decidedOn = some d ∧ d < 20010101) ∨ (∃ e, w.exit = some e ∧ e.date < 20010101) ∨
        w.inOffice20001231 = some true) ∧ w.optedOut = some false ∨
     (∃ a, w.appliedOn = some a ∧ 20010101 ≤ a) ∧ w.inOfficeAtApplication = some true)

/-- 사회복무요원 복무기간 전부를 산입한다. 재직 중에 본인이 신청해야 한다(제25조 제3항). 산입은 구 병역법 시행령 제151조(2011. 11. 23. 개정 전)가 정한 2년까지다
(시행령 제18조 제2호). 그 한도 규정이 위헌·위법이어서 효력이 없으면(`capFlawed`) 전부 산입한다. 어느 흠이 있는지는 평가로 받는다.
그 뒤 복무를 마친 경우는 `otherSocialService`를 받는다. -/
def SocialServiceCounted (w : World) : Prop :=
  w.neverApplied = some false ∧ w.inOfficeAtApplication = some true ∧
  ∃ f t, w.periodFrom = some f ∧ w.periodTo = some t ∧
    if t < 20111123 then t < f + 20000 ∨ ∃ g, w.capFlawed g else w.otherSocialService

/-- 문제된 기간 전부를 재직기간에 넣는다. -/
def Counted (w : World) : Prop :=
  match w.service with
  | some .own => ¬ NoStatus w ∧ WithinTenure w
  | some .prior => PriorCounted w
  | some .retroactive => RetroCounted w
  | some .conscript => ConscriptCounted w
  | some .socialService => SocialServiceCounted w
  /- [법리] 무관후보생은 군인연금법 제2조의 복무하는 군인이 아니고 산입 규정도 없다(2004두14748). -/
  | some .cadet => False
  /- [법리] 군인연금법 제2조는 병에게 복무기간 계산 규정을 적용하지 않는다(97누6032). -/
  | some .enlistedCombatBonus => False
  /- 부칙 제7조 제2항은 잡급직원·전문직원만 정하고 대통령령으로 정하는 임시직원은 정하지 않는다([법리] 89누7870). -/
  | some .temporaryByDecree => False
  | none => False

/-- 종전 퇴직이 무효다: 위헌결정의 효력이 미치는 사건에서 위헌인 규정에 의한 면직이다([법리] 92누12247). -/
def VoidDismissal (w : World) : Prop := w.dismissedUnderVoidLaw = some true ∧ StruckReaches w

/-- 합산을 인정받은 사람이 받은 퇴직급여에 이자를 더해 반납할 의무가 있다(제26조 제2항, 전 제24조 제2항).
* 연금수급자이면 연금인 급여는 반납하지 않는다(같은 항 단서).
* [법리] 시효로 소멸해 받지 못한 퇴직급여는 반납할 것이 없다(2012두22133).
* [법리] 종전 퇴직이 무효이면 퇴직한 공무원이 다시 임용된 경우가 아니어서 적용하지 않는다(92누12247). -/
def RepaymentDuty (w : World) : Prop :=
  w.merged = some true ∧ w.priorBenefit = some .paidLump ∧ ¬ VoidDismissal w

/-! ## 일반 정리 -/

theorem reaches_of_pending (w : World) (h : w.suitStage = some .pending) : ¬ StruckLimited w := by
  simp [StruckLimited, h]

/-- 병행사건에서 2009년분은 제1호로 감액할 수 없다. -/
theorem not_sentenceReduces_2009 (w : World) (h : w.suitStage = some .pending) {m : Month}
    (h1 : 200901 ≤ m) (h2 : m ≤ 200912) : ¬ SentenceReduces w m := by
  rintro ⟨_, ⟨h3, _⟩ | ⟨_, _, _, h4⟩ | ⟨h5, _⟩⟩
  · exact absurd h3 (Nat.not_lt.mpr h1)
  · exact reaches_of_pending w h h4
  · exact absurd (Nat.le_trans h5 h2) (by decide)

/-- 2009년분만 문제되고 병행사건이면, 공무원·사립학교 급여를 제1호로 감액할 수 없다. -/
theorem nowhereReduced_2009 (w : World) (hs : w.suitStage = some .pending) (hr : w.reason = some .sentence)
    (hg : ¬ Governs w .military) {a b : Month} (ha : w.dueFrom = some a) (hb : w.dueTo = some (.until_ b))
    (h1 : 200901 ≤ a) (h2 : a ≤ b) (h3 : b ≤ 200912) : NowhereReduced w := by
  refine ⟨⟨a, ⟨a, ha, Nat.le_refl a⟩, Or.inr ⟨b, hb, h2⟩⟩, ?_⟩
  rintro m ⟨⟨a', ha', hm⟩, hto⟩ hred
  rw [ha] at ha'; cases ha'
  have hmb : m ≤ b := by
    rcases hto with h | ⟨b', hb', h⟩
    · rw [hb] at h; cases h
    · rw [hb] at hb'; cases hb'; exact h
  rcases hred with ⟨h, _⟩ | ⟨_, ⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩⟩
  · exact hg h
  · exact not_sentenceReduces_2009 w hs (Nat.le_trans h1 hm) (Nat.le_trans hmb h3) h
  · rw [hr] at h; cases h
  · rw [hr] at h; cases h

/-- 개정 문언의 감액사유가 있고 확정 다음 달 이후의 2010. 1.분부터만 문제되면 연금 전부를 감액할 수 있다. -/
theorem reducedThroughout_new (w : World) (hr : w.reason = some .sentence)
    (hg : Governs w .civil ∨ Governs w .school) (hp : w.pay = some .pension) {f : Date} (hf : w.finalOn = some f)
    {a : Month} (ha : w.dueFrom = some a) (h1 : 201001 ≤ a) (h2 : f / 100 < a)
    (hto : w.dueTo = some .onward ∨ ∃ b, w.dueTo = some (.until_ b) ∧ a ≤ b)
    (hs : SentenceGround w .amended) : ReducedThroughout w := by
  refine ⟨⟨a, ⟨a, ha, Nat.le_refl a⟩, hto⟩, ?_⟩
  rintro m ⟨⟨a', ha', hm⟩, _⟩
  rw [ha] at ha'; cases ha'
  exact Or.inr ⟨hg, Or.inl ⟨hr, Or.inl ⟨hp, f, hf, Nat.lt_of_lt_of_le h2 hm⟩,
    Or.inr (Or.inr ⟨Nat.le_trans h1 hm, hs, Or.inl hp⟩)⟩⟩

/-- 2008. 12.까지의 연금은 구법 문언의 감액사유로 감액할 수 있다. -/
theorem reducedThroughout_old (w : World) (hr : w.reason = some .sentence)
    (hg : Governs w .civil ∨ Governs w .school) (hp : w.pay = some .pension) {f : Date} (hf : w.finalOn = some f)
    (hf2 : f < 20090101) {a b : Month} (ha : w.dueFrom = some a) (h2 : f / 100 < a)
    (hb : w.dueTo = some (.until_ b)) (hab : a ≤ b) (hb2 : b < 200901)
    (hs : SentenceGround w .old) : ReducedThroughout w := by
  refine ⟨⟨a, ⟨a, ha, Nat.le_refl a⟩, Or.inr ⟨b, hb, hab⟩⟩, ?_⟩
  rintro m ⟨⟨a', ha', hm⟩, hto⟩
  rw [ha] at ha'; cases ha'
  have hmb : m ≤ b := by
    rcases hto with h | ⟨b', hb', h⟩
    · rw [hb] at h; cases h
    · rw [hb] at hb'; cases hb'; exact h
  exact Or.inr ⟨hg, Or.inl ⟨hr, Or.inl ⟨hp, f, hf, Nat.lt_of_lt_of_le h2 hm⟩,
    Or.inl ⟨Nat.lt_of_le_of_lt hmb hb2, hs, Or.inl ⟨f, hf, hf2⟩⟩⟩⟩

/-- 구체적 연금수급권은 독립해 시효로 소멸하지 않는다. -/
theorem not_expired_basic (w : World) (h : w.right = some .basic) : ¬ Expired w := by
  rintro ⟨a, ha, _⟩
  simp [AccruedOn, h] at ha

/-- 모델을 적을 때 쓰는 기본값. -/
def World.base : World where
  scheme := none
  hiredOn := none
  exit := none
  reason := none
  penalty := none
  final := none
  finalOn := none
  crimes := none
  pardoned := none
  schoolRole := none
  leftBySentence := none
  expelledOn := none
  removedOn := none
  misconducts := none
  pay := none
  dueFrom := none
  dueTo := none
  part := none
  militaryExitOn := none
  suitStage := none
  right := none
  diedOn := none
  disabledOn := none
  acts := none
  refusedOn := none
  service := none
  periodFrom := none
  periodTo := none
  nonOfficial := none
  afterForfeiture := none
  statusLostOn := none
  rehiredOn := none
  appliedOn := none
  neverApplied := none
  inOfficeAtApplication := none
  inOffice19951231 := none
  inOffice20001231 := none
  conscriptInPrior := none
  optedOut := none
  decidedOn := none
  priorBenefit := none
  merged := none
  dismissedUnderVoidLaw := none
  followingOrder := False
  breachIsMisuse := False
  privateMoneyCovered := False
  mainReason := False
  sufficientAlone := False
  stabilityPrevails := False
  abuse := False
  militaryReduction := False
  causeReachesPrior := False
  oldTextSurvives := False
  deadlineMet := False
  otherSocialService := False
  lateApplicant := False

/-! ## 2027-01 규칙의 반례 -/

/- 부정한 방법으로 받은 급여는 1994년 전의 전역자에게서도 환수한다. -/
example : MilitaryClawback { World.base with
    part := some (.prior .military), clawbackCause := some .fraud, militaryExitOn := some 19800101 } :=
  ⟨Or.inr rfl, Or.inl rfl⟩
/- 1994. 7. 1. 뒤의 전역자이면 환수할 수 없다는 결론이 나오지 않는다. -/
example : MilitaryClawback { World.base with
    part := some (.prior .military), clawbackCause := some .treasonSentence, militaryExitOn := some 19940701 } :=
  ⟨Or.inr rfl, Or.inr ⟨rfl, _, rfl, by decide⟩⟩
/- 2009년 뒤의 처분에는 구법 문언을 쓰지 않는다. -/
example : ¬ ReducibleAtDisposition { World.base with dispositionOn := some 20100201 } := by
  simp [ReducibleAtDisposition]
/- 형이 확정된 달의 급여분까지 넣으면 처분 전부가 적법하다고 하지 않는다. -/
example : ¬ ReducibleAtDisposition { World.base with
    dispositionOn := some 19940621, pay := some .pension, finalOn := some 19890930,
    dueFrom := some 198909, dueTo := some .onward } := by
  rintro ⟨_, _, _, _, _, h⟩
  rcases h 198909 ⟨⟨198909, rfl, Nat.le_refl _⟩, Or.inl rfl⟩ with ⟨_, f, hf, hlt⟩ | ⟨hp, _⟩
  · cases hf; exact absurd hlt (by decide)
  · cases hp

end VJK.Admin.PublicPension
