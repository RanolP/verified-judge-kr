import VerifiedJudgeKr.Basic

/-!
# 민법 제766조, 국가재정법 제96조 등: 불법행위 손해배상청구권의 소멸시효 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/민법/법률/제766조/index.tsv` 등과
`docs/tort766/rules.json`에 있다. 각 정의 옆에 조문 번호와 공포번호·시행일을 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 청구의 근거, 당사자가 국가인지,
   소 제기일·최고일, 성년이 된 날 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/tort766/rules.json`의 `evaluative` 목록):
   '손해 및 가해자를 안 날', '불법행위를 한 날(손해가 현실화된 날)', 채무 승인, 신의칙 위반의 특별한 사정처럼
   원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/tort766/rules.json`의 `doctrines`에 적는다.

## 본문과 재항변

시효 항변의 요건(기산일부터 시효기간이 지난 뒤에 권리를 행사했다)을 `Lapsed w`로 둔다.
중단(`Interrupted`), 미성년자 성적 침해의 진행 정지(`MinorTolled`), 위헌결정에 따른 장기시효 배제(`LongExcluded`),
신의칙에 따른 항변 배척(`DefenseBarred`)은 `Lapsed`에 넣지 않고 따로 둔다. 이런 사유가 '없다'는 것은
판결문에 문장이 없는 한 전제할 수 없기 때문이다.

법원이 시효 완성을 인정한 쟁점은 `Lapsed w`를, 시효기간이 지나지 않았다고 본 쟁점은 `¬ Lapsed w`
(법원이 한쪽 기간만 판단했으면 `¬ ShortLapsed w` 또는 `¬ LongLapsed w`)를, 재항변을 받아들인 쟁점은
그 재항변 술어를 증명한다.

## 기간 계산

날짜는 `YYYYMMDD` 자연수다. 초일 불산입(민법 제157조 본문)과 역에 의한 계산(제160조)에 따라
기산점이 되는 날 `d`의 `n`년 뒤 같은 날(`addYears d n`)이 기간의 말일이고, 그날이 지난 뒤(`addYears d n < c`)의
권리행사는 기간이 지난 뒤의 것이다. 해당일이 없는 달(2월 29일 등)은 `YYYYMMDD` 대소 비교에서 그 달 말일과 같은 결과가 된다(제160조 제3항).
말일이 토요일·공휴일이면 다음 날 만료한다는 제161조는 옮기지 않았다(`docs/tort766/rules_notes.md`).
사람 검토 전이다.
-/

namespace VJK.Civil.TortLimitation

/-! ## 원자 사실의 어휘 -/

/-- 원고가 내세운 청구권의 근거(청구원인). 어느 조문에 기대어 청구했는가는 소송상 사실이다. -/
inductive Basis
  /-- 불법행위로 인한 손해배상청구(민법 제750조 이하, 국가배상법 포함). -/
  | tort
  /-- 상법 제401조(제401조의2에 따라 적용되는 경우 포함)에 기한 이사·업무집행지시자 등의 제3자에 대한 손해배상청구. -/
  | directorThirdParty
  /-- 이사·감사의 회사에 대한 임무해태를 이유로 한 손해배상청구(상법 제399조·제414조). 이 책임이 불법행위책임이 아니라
  위임관계의 채무불이행책임이라는 것은 법리(`ShortRunOut`의 mandate_basis)가 말한다. -/
  | mandateBreach
  /-- 상법 제401조의2 제1항에 따라 이사로 보는 자의 회사에 대한 손해배상청구(제401조의2 제1항, 제399조). 이 책임에 민법 제766조 제1항이
  적용되는지는 법리(`ShortRunOut`의 art401_2_basis)가 말한다. -/
  | deemedDirector
  /-- 그 밖의 근거. -/
  | other
  deriving Repr, DecidableEq

/-- 채권자·채무자가 국가나 지방자치단체인지. -/
inductive Party
  | privateParty
  /-- 국가(대한민국). -/
  | state
  /-- 지방자치단체. -/
  | localGov
  deriving Repr, DecidableEq

/-- 재판상 청구의 방법(민법 제170조의 '재판상의 청구'에 드는지를 가른다). -/
inductive ClaimKind
  /-- 소의 제기(반소, 청구의 추가·확장 포함). -/
  | suit
  /-- 지급명령의 신청. -/
  | paymentOrder
  /-- 그 밖(압류·가압류·가처분 신청 등). -/
  | other
  deriving Repr, DecidableEq

/-- 한 쟁점(한 청구권 또는 그 일부)의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 청구와 당사자
  /-- 이 쟁점에서 시효가 문제된 청구권의 근거. -/
  basis : Basis
  /-- 채무자(피고). -/
  debtor : Party
  /-- 채권자(원고). -/
  creditor : Party
  -- 권리행사의 사실(민법 제168조 제1호·제2호)
  /-- 권리자가 이 청구권을 재판상 청구(소 제기, 청구의 추가·확장, 지급명령 신청)나 압류·가압류·가처분 신청으로
  행사한 날. 여럿이면 판결문이 인정한 가장 이른 날.
  [법리 separate_claims] 같은 목적을 위한 여러 채권 가운데 하나로 청구한 것은 다른 채권을 행사한 것이 아니어서, 특별한 사정이
  없는 한 다른 청구권으로 낸 소의 날은 적지 않는다(2001다6145). -/
  claimDate : Option Date
  /-- 재판 밖에서 이행을 청구(최고)한 날(민법 제174조). -/
  demandDate : Option Date
  /-- `claimDate`에 한 재판상 행사의 방법. -/
  claimKind : Option ClaimKind
  /-- `claimDate`에 한 재판상 청구가 각하·기각·취하로 끝난 날(민법 제170조). -/
  dismissedOn : Option Date
  /-- 그 뒤에 같은 청구권으로 다시 소를 제기한 날. -/
  refiledDate : Option Date
  -- 가해행위와 손해에 관한 사실
  /-- 가해행위(또는 손해를 낳은 사고)가 있은 날. 민법 제766조 제2항의 '불법행위를 한 날'(`tortOn`)에 해당하는지는 따로 평가한다. -/
  actDate : Option Date
  /-- 이 손해가 조세채권자가 부가가치세 등 조세를 부과징수할 수 없게 되어 입은 손해일 때, 그 부과처분을 취소하는 판결이 확정된 날. -/
  taxLostOn : Option Date
  /-- 피해자가 가해자를 그 가해행위로 고소했다가 도리어 그 일로 무고 등으로 기소되었을 때, 그 무죄판결이 확정된 날. -/
  counterAcquittedOn : Option Date
  /-- 이 청구가 종전 소송 등에서 예측된 여명기간을 지나 생존해 생긴 추가손해의 배상청구일 때, 그 예측된 여명기간이 끝나는 날. -/
  predictedLifeEnd : Option Date
  /-- 이 청구가 피고 소속 군인·경찰이 민간인(주민, 보도연맹원 등)을 집단으로 살해한 일로 생긴 손해의 배상청구일 때, 그 살해가 있은 날. -/
  killedOn : Option Date
  /-- 이 손해가 파면·면직·전역처분과 그 처분을 받아내는 과정의 가혹행위로 생긴 손해일 때, 그 처분이 무효라는 판결이 확정된 날. -/
  voidedOn : Option Date
  /-- 이 청구가 공정거래위원회의 시정명령을 받은 부당한 공동행위로 생긴 손해의 배상청구이고 공동행위자들이 그 처분을 행정소송으로 다투었을 때,
  공동행위자 가운데 처음으로 그 행정소송 판결이 확정된 날. -/
  cartelFinalOn : Option Date
  /-- 이 손해가 수사기관이 몰수하여야 할 압수물을 폐기해 생긴 손해일 때, 그 형사사건의 무죄판결이 확정된 날. -/
  seizedAcquittalOn : Option Date
  /-- 이 청구가 사람의 사망이나 상해(질병 포함)로 생긴 손해의 배상청구일 때, 그 사망이나 상해가 생긴 날. 가해행위가 그보다 앞서 있었어도 된다. -/
  bodyHarmOn : Option Date
  /-- 이 청구가 후유증 등으로 불법행위 뒤에 새로 생기거나 확대된 손해의 배상청구일 때, 그 후유증 등이 신체감정·진단 등으로 밝혀진 날. -/
  laterFoundOn : Option Date
  /-- 피해자나 그 피용 운전자가 그 사고의 가해자로 형사소추를 받았을 때, 그것이 사실과 다름을 밝힌 형사판결(본인 사건에서 잘못이 없다고 한
  판결이나 상대방의 위증 유죄판결)이 확정된 날. -/
  blameReversedOn : Option Date
  /-- 이 청구권자가 다른 사람의 형사사건 수사에서 그 사람의 유죄를 뒷받침할 증거를 얻기 위한 불법 구금·가혹행위를 당했고, 그 조서 등이 증거로 쓰여
  그 사람의 유죄판결이 확정되었다가 재심에서 무죄가 되었을 때, 그 재심 무죄판결이 확정된 날. 이 청구권자 자신은 유죄판결을 받지 않았다. -/
  coConvictClearedOn : Option Date
  /-- 이 손해가 가처분 등 보전처분의 집행으로 생긴 손해일 때, 피해자가 그 보전처분을 다툰 소송에서 승소판결이 선고된 날(확정된 날이 아니다). -/
  injunctionWonOn : Option Date
  /-- 피해자가 법인이고, 그 대표자가 그 불법행위에 가담했다. -/
  repComplicit : Bool
  /-- 이 손해가 속거나 허위로 기재된 자료를 믿고 돈(보험금, 증권 인수대금 등)을 지급해 생긴 손해일 때, 그 돈을 지급한 날.
  손해가 나중에 얼마를 회수하는지에 달린 투자상품의 권유(2016다212272)나 소유권을 잃는지가 다른 소송에 달린 매수(2010다18829)는 여기에 적지 않는다. -/
  paidLossOn : Option Date
  /-- 이 손해가 토지구획정리사업 시행자가 환지를 정하지 않고 청산금도 주지 않은 채 환지처분을 공고해 토지 소유권을 잃은 손해일 때, 그 공고일. -/
  replottedOn : Option Date
  /-- 이 손해가 공공사업 시행자가 환매할 토지가 생겼다는 통지나 공고를 하지 않아 환매권을 잃은 손해일 때, 환매권을 잃은 날. -/
  repurchaseLostOn : Option Date
  /-- 고엽제법에 따른 고엽제후유증환자 등록일. -/
  registeredOn : Option Date
  -- 공동광업권자의 손해배상청구권(96다1733)
  /-- 공동광업권자들이 광업권 침해로 갖는 손해배상청구권이다. -/
  jointMiningClaim : Bool
  /-- 그때의 공동광업권자가 이 손해배상을 구하는 소를 제기한 날. -/
  holdersSuit : Option Date
  /-- 이 쟁점의 채권자는 그 소가 제기된 뒤에 광업권의 지분을 양수해 공동광업권자가 된 사람이다. -/
  joinedAfterSuit : Bool
  -- 권리를 행사할 수 없는 상태(민법 제166조 제1항)에 관한 사실
  /-- 공무원의 직무수행 중 불법행위로 납북된 사람 본인이 그 납북을 원인으로 갖는 국가배상청구권이다. 가족 고유의 청구권은 아니다. -/
  abductedSelf : Bool
  /-- 그날 그 사람이 납북된 상태에 있었다. -/
  inNorth : Date → Bool
  /-- 국가유공자법 등 다른 법령에 따른 보상을 받을 수 없음이 판명된 날(보훈수혜 대상이 아니라는 통지를 받은 날 등). -/
  pensionDeniedOn : Option Date
  -- 미성년자 성적 침해(민법 제766조 제3항)
  /-- 피해자가 미성년자일 때 성폭력·성추행·성희롱 등 성적 침해를 당해 생긴 손해의 배상청구다. -/
  minorSexual : Bool
  /-- 피해자가 성년이 된 날. -/
  majorityDate : Option Date
  -- 위헌결정(헌법재판소 2018. 8. 30. 2014헌바148 등)
  /-- 위헌결정 당시(2018. 8. 30.) 이 소송이 법원에 계속되어 있었다. -/
  pendingAtUnconst : Bool
  /-- 이 소송이 그 위헌결정을 받은 헌법소원(헌법재판소법 제68조 제2항)의 전제가 된 당해 사건이다. -/
  unconstPetitioner : Bool
  -- 과거사정리법에 따른 진실규명결정(2012다202819)
  /-- 진실·화해를 위한 과거사정리위원회가 피해자를 희생자로 확인 또는 추정하는 진실규명결정을 한 날. -/
  truthFindingDate : Option Date
  /-- 진실규명결정(한센인 사건에서는 피해자 결정) 뒤 이 권리행사 때까지 국가가 피해회복을 위한 입법 등 적극적 조치를 하지 않았다. -/
  noRedress : Bool
  /-- 과거사정리법 제2조 제1항 제3호·제4호 사건에 관해 그 위원회가 진실규명결정을 한 날. 희생자를 확인·추정한 결정(`truthFindingDate`)에 한하지 않는다. -/
  findingOn : Option Date
  /-- 그 진실규명결정통지서가 권리자에게 송달된 날. -/
  findingNoticeOn : Option Date
  -- 한센인피해사건법에 따른 피해자 결정(2014다230535)
  /-- 한센인피해사건법에 따라 이 권리자를 한센인피해사건 피해자로 결정한 날. -/
  hansenDecidedOn : Option Date
  -- 일제강점기 강제동원(2018다303653)
  /-- 일제강점기 강제동원 피해자(또는 그 상속인)가 일본 기업에 대하여 갖는, 강제동원의 불법행위를 이유로 한 위자료청구권이다. -/
  forcedLabor : Bool
  -- 위법한 수사와 유죄판결(2013다201844, 2019다276307)
  /-- 국가기관이 수사과정에서 불법 체포·구금, 고문 등 위법행위를 했고, 이 청구는 그 위법행위로 생긴 손해의 배상청구다. -/
  illegalInvestigation : Bool
  /-- 그 사건에서 유죄판결이 확정되었다. -/
  convicted : Bool
  /-- 그 유죄판결의 공소는 그 위법행위로 얻은 자백 등 증거에 기초해 제기되었다. -/
  taintedEvidence : Bool
  -- 재심 무죄판결 뒤의 형사보상(2013다201844)
  /-- 재심 무죄판결이 확정된 날. -/
  acquittalFinalDate : Option Date
  /-- 형사보상법에 따른 형사보상을 청구한 날. -/
  compClaimDate : Option Date
  /-- 형사보상결정이 확정된 날. -/
  compFinalDate : Option Date
  -- 평가적 원시 술어
  /-- [평가] `d`가 민법 제766조 제1항의 '피해자나 그 법정대리인이 그 손해 및 가해자를 안 날'이다.
  [법리 knew_concrete] 손해의 발생, 가해자, 가해행위가 불법행위로서 손해배상을 청구할 수 있다는 것을 현실적·구체적으로 인식한 날이다
  (98다30285 등). 후발손해는 그것이 판명된 날이다(2001다9496).
  [법리 subrogation_same] 산재보험급여 등을 하고 법률에 따라 대위취득한 손해배상청구권은 동일성이 유지되므로, 대위한 사람이 아니라 본래 피해자나
  그 법정대리인이 안 날을 적는다(95다37421 전원합의체, 99다3143). -/
  knewOn : Date → Prop
  /-- [평가] `d`일 현재 피해자가 이 채무자가 가해자라는 것(그 가해행위에 가담했거나, 국가배상책임·사용자책임 등으로 손해배상청구의 상대방이
  될 자라는 것)을 알고 있었다. '손해 및 가해자를 안 날'(`knewOn`)의 한 요소인 가해자 인식만 말한다. -/
  knewWrongdoer : Date → Prop
  /-- [평가] `d`일 현재 피해자가 그 손해가 그 가해행위로 생겼다는 것(인과관계)을 알고 있었다. `knewOn`의 한 요소다. -/
  knewCausation : Date → Prop
  /-- [평가] `d`일 현재 피해자(또는 법정대리인)에게 손해와 그것이 불법행위로 생겼다는 것을 인식할 만한 정신적 능력이나 지능이 있었다. -/
  ableToKnow : Date → Prop
  /-- [평가] `d`일 현재 피해 법인의 이익을 정당하게 보전할 권한을 가진 다른 임원·사원·직원 등(가담한 사람은 뺀다)이 손해배상청구권을
  행사할 수 있을 정도로 손해 및 가해자를 알고 있었다. -/
  guardKnew : Date → Prop
  /-- [평가] `laterFoundOn`의 손해가 불법행위 당시에는 전혀 예견할 수 없었던 새로운 손해이거나 예상외로 확대된 손해다. -/
  laterUnforeseen : Prop
  /-- [평가] `d`일 현재 피해자가 예측된 여명기간을 지나 생존하리라고 예상할 수 있는 사정이 생겨 있었다. -/
  overrunForeseen : Date → Prop
  /-- [평가] `d`가 민법 제766조 제2항의 '불법행위를 한 날'이다.
  [법리 realized] 가해행위와 손해 발생 사이에 시간적 간격이 있으면 손해의 결과 발생이 현실적인 것으로 된 날이다(2005다55312, 97다36613). -/
  tortOn : Date → Prop
  /-- [평가] 채무자가 `d`일에 채무를 승인했다(민법 제168조 제3호. 승인의 뜻은 2009다99105). -/
  acknowledged : Date → Prop
  /-- [평가][법리] 채무자가 시효완성 전에 채권자의 권리행사나 시효중단을 불가능 또는 현저히 곤란하게 했거나
  그런 조치가 불필요하다고 믿게 하는 행동을 했다(2011다36091, 2001다60392). -/
  obstructed : Prop
  /-- [평가][법리] 채권자 보호의 필요성이 크고 같은 조건의 다른 채권자가 변제를 받는 등으로 채무이행의 거절을 인정함이
  현저히 부당하거나 불공평하다(2011다36091). -/
  grosslyUnfair : Prop
  /-- [평가][법리] 객관적으로 채권자가 권리를 행사할 수 없는 장애사유가 있다가 `d`일에 해소되었다(2013다201844).
  소 제기 때까지 장애가 이어졌다고 본 경우에는 장애가 해소된 것으로 본 날을 적는다. -/
  barLiftedOn : Date → Prop
  /-- [평가][법리] 채무자가 `d`일에 시효완성 후 시효를 원용하지 않을 것 같은 태도를 보여 권리자가 이를 신뢰하게 했다(2012다202819). -/
  trustGivenOn : Date → Prop
  /-- [평가][법리] 권리행사의 '상당한 기간'을 시효정지에 준하는 단기간보다 늘려 인정할 매우 특수한 사정이 있다(2012다202819). -/
  specialDelay : Prop
  /-- [평가] 과거사정리법 제2조 제1항 제3호의 민간인 집단 희생사건 또는 제4호의 중대한 인권침해사건·조작의혹사건에서
  공무원의 위법한 직무집행으로 입은 손해의 배상청구권이다. -/
  pastHistory34 : Prop
  /-- [평가] 그 밖의 이유로 위헌결정의 효력이 이 사건에 미친다(당해 사건, 위헌제청신청을 한 사건 등). -/
  unconstApplies : Prop
  /-- [평가] 채무자가 시효완성 후에 시효의 이익을 포기했다(민법 제184조 제1항의 반대해석). -/
  waived : Prop
  /-- [평가] 군인·군무원·경찰공무원·예비군대원이 전투·훈련 등 직무집행과 관련하여 입은 공상으로 생긴 손해의 배상청구권이다
  (국가배상법 제2조 제1항 단서의 앞부분). -/
  serviceInjury : Prop
  /-- [평가] 납북된 사람이 납북상태에서도 국가배상청구권을 행사할 수 있었다고 볼 '다른 특별한 사정'이 있다(2009다33754 s11의 유보). -/
  abductedSpecial : Prop

/-! ## 기간 계산: 민법 제157조, 제160조 -/

/-- `d`의 `n`년 뒤 같은 날. `d`의 다음 날부터 센 `n`년 기간의 말일이다(민법 제157조 본문, 제160조 제2항). -/
def addYears (d : Date) (n : Nat) : Date := d + n * 10000

/-- `d`의 `n`개월 뒤 같은 날. `d`의 다음 날부터 센 `n`개월 기간의 말일이다(민법 제157조 본문, 제160조 제2항). -/
def addMonths (d : Date) (n : Nat) : Date :=
  (d / 10000 + (d / 100 % 100 - 1 + n) / 12) * 10000 + ((d / 100 % 100 - 1 + n) % 12 + 1) * 100 + d % 100

/-! ## 시효기간 -/

/-- 국가나 지방자치단체가 채권자 또는 채무자인 금전채권이다(손해배상청구권은 금전의 급부를 목적으로 한다).
* 국가재정법 제96조 제1항·제2항(법률 제8050호, 2007. 1. 1. 시행. 그 뒤 개정은 제3항·제4항 정비).
* 그 전은 구 예산회계법 제96조(1989년 전부개정 전 제71조), 구 재정법, 구 회계법 제32조(2012다202819).
  이 법률들의 원문은 저장소에 없다(판결문이 인용한 범위에서만 확인).
* 지방자치단체는 지방재정법 제82조 제1항·제2항. -/
def PublicMoney (w : World) : Prop := w.debtor ≠ .privateParty ∨ w.creditor ≠ .privateParty

instance (w : World) : Decidable (PublicMoney w) := by unfold PublicMoney; exact inferInstance

/-- 객관적 기산점('불법행위를 한 날')부터 세는 장기 시효기간의 햇수.
민법 제766조 제2항은 10년, 국가·지방자치단체에 대한(또는 국가·지방자치단체의) 금전채권은 5년이다.
[법리 state_5y] 10년을 정한 민법 제766조 제2항은 예산회계법 제96조의 '다른 법률의 규정'이 아니므로 5년이 적용된다(2000다57856). -/
def longYears (w : World) : Nat := if PublicMoney w then 5 else 10

/-! ## 시효 항변의 본문 요건: 민법 제766조 제1항·제2항 -/

/-- `d`일 현재 단기 시효기간이 지났다: 손해 및 가해자를 안 날부터 3년(민법 제766조 제1항, 법률 제471호, 1960. 1. 1. 시행).
* 불법행위로 인한 손해배상청구권이어야 한다.
  [법리 not_tort_basis] 상법 제401조의 책임(2004다63354)에는 적용되지 않는다.
  [법리 mandate_basis] 이사·감사의 회사에 대한 임무해태 책임(2005다51471, 84다카1954)에는 적용되지 않는다.
  [법리 art401_2_basis] 상법 제401조의2 제1항에 따라 이사로 보는 자의 책임(2020다236848, 2025다216025)에도 적용되지 않는다.
* [법리 state_short] 국가배상청구권에도 민법 제766조 제1항이 적용된다(2011다54709). -/
def ShortRunOut (w : World) (d : Date) : Prop :=
  w.basis = .tort ∧ ∃ k, w.knewOn k ∧ addYears k 3 < d

/-- `d`일 현재 장기 시효기간이 지났다: 불법행위를 한 날부터 10년(민법 제766조 제2항) 또는 5년(`longYears`).
[법리] 이 10년은 제척기간이 아니라 소멸시효기간이다(2000다16893). 그래서 중단(`Interrupted`)이 적용된다. -/
def LongRunOut (w : World) (d : Date) : Prop :=
  w.basis = .tort ∧ ∃ t, w.tortOn t ∧ addYears t (longYears w) < d

/-- 단기 시효기간이 지난 뒤에 권리를 행사했다(민법 제766조 제1항). -/
def ShortLapsed (w : World) : Prop := ∃ c, w.claimDate = some c ∧ ShortRunOut w c

/-- 장기 시효기간이 지난 뒤에 권리를 행사했다(민법 제766조 제2항, 국가재정법 제96조 등). -/
def LongLapsed (w : World) : Prop := ∃ c, w.claimDate = some c ∧ LongRunOut w c

/-- 시효 항변의 본문 요건을 갖췄다: 두 기간 가운데 하나라도 지난 뒤에 권리를 행사했다.
민법 제766조 제2항의 "전항과 같다"는 제1항과 따로 시효로 소멸한다는 뜻이다. -/
def Lapsed (w : World) : Prop := ShortLapsed w ∨ LongLapsed w

/-! ## 단기시효의 진행: 민법 제166조 제1항

[법리 exercisable_start] 민법 제766조 제1항의 3년에도 제166조 제1항이 적용되어, '손해 및 가해자를 안 날'에 더하여 '권리를 행사할 수 있는 때'가
도래해야 시효가 진행한다(98다7001 s15, 2009다33754 s11, 2023다285162 전원합의체 s55).
`ShortRunOut`은 안 날만으로 세므로, 권리를 행사할 수 없었던 사유가 다투어진 쟁점은 아래 정의로 따로 말한다.
그런 사유가 있는 세계에서는 `ShortRunOut`이 서더라도 시효가 완성되지 않은 것이다.

권리를 행사할 수 없었는지를 '권리행사의 객관적·합리적 기대가능성'으로 두루 고려해 정하는 경우(2023다285162 s58~s60, 긴급조치 사건)는
종합 평가여서 옮기지 않았다. 판례가 어떤 상태이면 행사할 수 없다고 일반적으로 말한 것만 `Barred`에 둔다. -/

/-- [법리 abducted_no_run] [법리 service_comp_bar] `e`일에는 권리를 행사할 수 없었다(민법 제166조 제1항).
* `abducted`: 납북된 사람 본인이 납북을 원인으로 국가배상청구권을 행사하는 것은 객관적으로도 불가능하므로, 납북상태가 지속되는
  동안은 시효가 진행하지 않는다(2009다33754 s11). 판결의 "다른 특별한 사정이 없는 한"이라는 유보를 `abductedSpecial`로 둔다.
* `serviceComp`: 군인 등이 공상을 입은 경우 다른 법령에 따른 보상을 받을 수 없음이 판명되어 국가배상법 제2조 제1항 단서의
  적용이 배제됨이 확정될 때까지는 법률상 장애가 있다(98다7001 s15). -/
inductive Barred (w : World) (e : Date) : Prop
  | abducted : w.basis = .tort → w.debtor = .state → w.abductedSelf = true → w.inNorth e = true →
      ¬ w.abductedSpecial → Barred w e
  | serviceComp (n : Date) : w.basis = .tort → w.debtor ≠ .privateParty → w.serviceInjury →
      w.pensionDeniedOn = some n → e < n → Barred w e

/-- `e`일에는 아직 민법 제766조 제1항의 '손해 및 가해자를 안 날'이 왔다고 볼 수 없다. 판례가 어떤 사실이 있으면 그렇다고 말한 것만 둔다.
* `counterProsecuted`: [법리 counter_prosecution] 피해자가 가해자를 고소했다가 도리어 그 일로 무고 등으로 기소되었으면, 유죄가 되면 배상을
  받을 수 없고 오히려 배상해야 할 처지가 되므로 무죄판결이 확정된 때에야 배상청구가 사실상 가능하고 그때부터 시효가 진행한다
  (2010다71592 s10, 2011다54686 s13·s14, 89다카6584).
* `lifeOverrun`: [법리 life_overrun] 예측된 여명기간을 지나 생존해 생긴 추가손해는, 그 전에 예상할 수 있었던 사정이 없는 이상 예측된
  여명기간이 지난 때 예견할 수 있었던 것이다(2016다11257 s25, 2001다9496 s10).
* `wrongdoerUnknown`: [법리 knew_concrete] '안 날'은 손해가 그 가해자의 불법행위로 생겼다는 것까지 안 날이므로, 채무자가 가해행위에
  가담했음을 알지 못한 날은 안 날이 아니다(98다30285, 2000다22249 s9).
* `retrial`: [법리 retrial_known] 수사과정에서 위법행위를 당하고 유죄판결이 확정된 사건에서는 재심으로 그 유죄판결이 취소되어 무죄판결이
  확정된 이후에야 불법행위의 요건사실을 현실적·구체적으로 인식했다고 본다(2019다276307 s18, 2019다231625 s12, 2020다206564).
* `findingNotice`·`findingPending`: [법리 finding_notice] 과거사정리법 제2조 제1항 제3호·제4호 사건에 진실규명결정이 있으면 안 날은 결정일이
  아니라 그 통지서가 송달된 날이다(2020다205455 s17, 2019다220526 s33). 통지는 결정 뒤에 하므로 송달일이 분명하지 않아도 결정 전의 날은
  안 날이 아니다(2020다205455 s20).
* `voidDisposition`: [법리 void_disposition] 무효인 파면·면직·전역처분으로 생긴 손해는 그 무효확인 판결이 확정된 때에 비로소 알았다고 본다
  (80다1713, 92다22831, 2019다241455 s27).
* `cartelSuit`: [법리 cartel_suit] 공정거래위원회의 처분이 행정소송으로 다투어지는 동안에는 부당한 공동행위로 인한 손해의 발생을 현실적·구체적으로
  알았다고 볼 수 없고, 공동행위자 가운데 1인의 행정소송 판결이 확정된 때에야 안다(2013다215843 s22).
* `beforeHarm`: [법리 knew_concrete] 민법 제766조 제1항의 '안 날'은 손해의 발생을 현실적·구체적으로 인식한 날이므로, 사망이나 상해가 생기기 전의 날은
  그 사망·상해로 생긴 손해를 안 날이 될 수 없다(70다452 s13).
* `laterDamage`: [법리 later_damage] 불법행위 당시 예견할 수 없었던 후발손해·확대손해는 그 사유가 판명된 때에 안 것으로 본다(2001다9496, 87다카2005 s8).
* `blamed`: [법리 victim_blamed] 피해자 쪽이 도리어 그 사고의 가해자로 형사소추를 받아 배상청구가 사실상 불가능했으면, 그 사정을 뒤집는 형사판결이
  확정된 때에야 시효가 진행한다(89다카6584, 95다33450).
* `coInvestigated`: [법리 co_investigated] 다른 사람의 유죄 증거를 얻기 위한 불법 수사를 함께 당한 사람은, 자신에 대한 유죄판결이 없어도 그 다른
  사람의 재심 무죄판결이 확정된 이후에야 불법행위의 요건사실을 현실적·구체적으로 인식했다고 본다(2020다206564 s32·s34·s35).
* `injunction`: [법리 wrongful_injunction] 가처분명령의 집행으로 손해를 받은 사람은 상대방의 청구권 등이 가처분 당시 없었다는 것이 재판상 확정된 것을
  안 때에야 불법행위로 인한 손해임을 안다(63다626 s10). 확정은 판결 선고보다 앞설 수 없으므로 승소판결 선고 전의 날은 안 날이 아니다.
* `causationUnknown`: [법리 knew_concrete] '안 날'이라고 하려면 가해행위와 손해 사이에 인과관계가 있다는 것까지 알아야 한다(95다32228 s8, 2000다22249 s9).
* `incapable`: [법리 knowing_capacity] 손해와 그것이 불법행위로 생겼다는 것을 인식할 정신적 능력이나 지능이 없었던 날은 안 날이 아니다(94다30263 s8).
* `repComplicit`: [법리 rep_complicit] 법인의 대표자가 그 법인에 대한 불법행위를 했거나 가담했으면 대표자가 안 것만으로는 부족하고, 법인의 이익을 정당하게
  보전할 권한을 가진 다른 임원 등이 손해배상청구권을 행사할 수 있을 정도로 안 때에야 진행한다(98다34126 s21, 2012다20475, 2013다50435).
`wrongdoerUnknown`의 가해자는 [법리 wrongdoer_party] 손해배상청구의 상대방이 될 자다(79다586 s15, 2005다32913). -/
inductive NotYetKnown (w : World) (e : Date) : Prop
  | counterProsecuted (x : Date) : w.counterAcquittedOn = some x → e < x → NotYetKnown w e
  | lifeOverrun (p : Date) : w.predictedLifeEnd = some p → e < p → ¬ w.overrunForeseen e → NotYetKnown w e
  | wrongdoerUnknown : ¬ w.knewWrongdoer e → NotYetKnown w e
  | retrial (d : Date) : w.illegalInvestigation = true → w.convicted = true → w.acquittalFinalDate = some d → e < d →
      NotYetKnown w e
  | findingNotice (n : Date) : w.findingNoticeOn = some n → e < n → NotYetKnown w e
  | findingPending (d : Date) : w.findingOn = some d → e < d → NotYetKnown w e
  | voidDisposition (d : Date) : w.voidedOn = some d → e < d → NotYetKnown w e
  | cartelSuit (d : Date) : w.cartelFinalOn = some d → e < d → NotYetKnown w e
  | beforeHarm (h : Date) : w.bodyHarmOn = some h → e < h → NotYetKnown w e
  | laterDamage (f : Date) : w.laterFoundOn = some f → w.laterUnforeseen → e < f → NotYetKnown w e
  | blamed (x : Date) : w.blameReversedOn = some x → e < x → NotYetKnown w e
  | coInvestigated (x : Date) : w.coConvictClearedOn = some x → e < x → NotYetKnown w e
  | injunction (x : Date) : w.injunctionWonOn = some x → e < x → NotYetKnown w e
  | causationUnknown : ¬ w.knewCausation e → NotYetKnown w e
  | incapable : ¬ w.ableToKnow e → NotYetKnown w e
  | repComplicit : w.repComplicit = true → ¬ w.guardKnew e → NotYetKnown w e

/-- `d`일에 단기시효가 진행하고 있다: 그날까지 손해 및 가해자를 알았고, 그날 아직 알았다고 볼 수 없는 사유(`NotYetKnown`)나
권리를 행사할 수 없는 사유(`Barred`)가 없다. -/
def ShortRuns (w : World) (d : Date) : Prop :=
  w.basis = .tort ∧ (∃ k, w.knewOn k ∧ k ≤ d) ∧ ¬ Barred w d ∧ ¬ NotYetKnown w d

/-- `c`일 현재, 진행하기 시작한 날부터 3년이 지나 단기시효가 완성되었다(제166조 제1항까지 본 것). -/
def ShortDone (w : World) (c : Date) : Prop := ∃ d, ShortRuns w d ∧ addYears d 3 < c

/-- 불법행위가 있은 날부터는 단기시효가 진행하지 않는다. 그날 손해 및 가해자를 알았더라도 같다. -/
def NotRunFromTort (w : World) : Prop := ∃ t, w.actDate = some t ∧ ¬ ShortRuns w t

/-- 단기시효가 완성되기 전에 권리를 행사했다(민법 제766조 제1항, 제166조 제1항).
`¬ ShortLapsed`와 달리 안 날을 평가로 받지 않고도, 안 날이 될 수 없는 날(`NotYetKnown`)과 행사할 수 없던 날(`Barred`)에서 말할 수 있다. -/
def ShortInTime (w : World) : Prop := ∃ c, w.claimDate = some c ∧ ¬ ShortDone w c

/-- [법리 life_overrun] 예측된 여명기간을 지나 생존해 생긴 손해의 배상청구권은, 늦어도 예측된 여명기간이 지난 때부터 단기시효가 진행한다
(2016다11257 s15·s25). 그 앞에 예상할 수 있는 사정이 생겼으면 더 일찍 진행할 뿐이다. 그래서 그 기간이 끝난 날부터 3년이 지난 뒤에 권리를
행사했으면 단기시효가 완성된 뒤다(민법 제766조 제1항).
[법리 insurer_direct] 가해자의 보험자에 대한 직접청구권(상법 제724조 제2항)도 손해배상청구권이어서 제766조 제1항이 적용되므로
`Basis.tort`에 든다(2003다6774, 98다40466). -/
def OverrunLapsed (w : World) : Prop :=
  w.basis = .tort ∧ ∃ p c, w.predictedLifeEnd = some p ∧ w.claimDate = some c ∧ addYears p 3 < c

/-! ## 장기시효의 진행: 손해의 현실화 -/

/-- `e`일에는 아직 민법 제766조 제2항의 '불법행위를 한 날'이 왔다고 볼 수 없다.
* `beforeAct`: 가해행위가 있기 전의 날은 '불법행위를 한 날'이 될 수 없다(민법 제766조 제2항의 문언).
* `taxSuit`: [법리 tax_loss_final] 부과처분 취소소송에서 져 조세를 부과징수할 수 없게 된 손해는, 부과징수할 수 없는지가 그 소송의 결과로
  비로소 가려지므로 취소판결이 확정된 때 현실화한다(2010다54566 s14). 소유권 상실이 등기말소 소송의 결과에 달린 경우에 같은 취지: 2007다36445.
* `seizedDestroyed`: [법리 seized_destroyed] 수사기관의 위법한 압수물 폐기로 피압수자가 입은 손해는 형사재판 결과에 달려 있어, 무죄판결이
  확정된 때 현실화한다(2019다282197 s55).
* `beforeHarm`: [법리 realized] 사망이나 상해가 생기기 전의 날에는 그로 인한 손해의 결과가 아직 현실적으로 발생하지 않았다(97다36613 s16: 부실시공이 아니라
  건물이 무너진 사고가 있은 날).
* `repurchase`: [법리 repurchase_loss] 통지나 공고를 하지 않아 환매권을 잃게 한 불법행위의 손해는 환매권을 상실한 때 생기고, 환매권이 아직 상실되지 않은
  때부터는 시효가 진행하지 않는다(94다13435 s11, 2015다238963). -/
inductive HarmUnrealized (w : World) (e : Date) : Prop
  | beforeAct (a : Date) : w.actDate = some a → e < a → HarmUnrealized w e
  | taxSuit (x : Date) : w.taxLostOn = some x → e < x → HarmUnrealized w e
  | seizedDestroyed (x : Date) : w.seizedAcquittalOn = some x → e < x → HarmUnrealized w e
  | beforeHarm (h : Date) : w.bodyHarmOn = some h → e < h → HarmUnrealized w e
  | repurchase (x : Date) : w.repurchaseLostOn = some x → e < x → HarmUnrealized w e

/-- `d`일에 장기시효가 진행하고 있다: 그날까지 불법행위를 한 날이 왔고, 그날 손해가 아직 현실화하지 않았다고 볼 사유가 없다.
[법리 realized] 가해행위와 손해 발생 사이에 시간적 간격이 있으면 손해의 결과 발생이 현실적인 것으로 된 때가 기산점이다(2005다55312, 97다36613).
권리를 행사할 수 없던 날(`Barred`)은 장기시효에 관해서는 옮기지 않았다. -/
def LongRuns (w : World) (d : Date) : Prop :=
  w.basis = .tort ∧ (∃ t, w.tortOn t ∧ t ≤ d) ∧ ¬ HarmUnrealized w d

/-- `c`일 현재, 진행하기 시작한 날부터 장기 기간(`longYears`)이 지나 장기시효가 완성되었다. -/
def LongDone (w : World) (c : Date) : Prop := ∃ d, LongRuns w d ∧ addYears d (longYears w) < c

/-- 장기시효가 완성되기 전에 권리를 행사했다(민법 제766조 제2항, 국가재정법 제96조 등). -/
def LongInTime (w : World) : Prop := ∃ c, w.claimDate = some c ∧ ¬ LongDone w c

/-- `d`일에 손해의 결과가 현실적으로 발생했다고, 판례가 어떤 사실이 있으면 일반적으로 말한 것이다. 그날이 민법 제766조 제2항의 '불법행위를 한 날'이다
([법리 realized] 2005다55312, 97다36613).
* `paid`: [법리 paid_loss] 속거나 허위 기재를 믿고 돈을 지급해 생긴 손해는 그 돈을 지급한 날 곧바로 현실적으로 발생한다(2021다220642 s20,
  2025다211537 s52, 2017다841).
* `replotted`: [법리 replot_loss] 환지를 정하지 않고 청산금도 주지 않은 채 한 환지처분의 공고로 소유권을 잃은 손해는 공고일이 끝난 때 발생해 그 다음 날부터
  시효가 진행한다(90다16474 s17, 97다44539 s8). 이 파일의 기간은 기산일의 다음 날부터 세므로 공고일을 그대로 적는다. -/
inductive RealizedOn (w : World) (d : Date) : Prop
  | paid : w.paidLossOn = some d → RealizedOn w d
  | replotted : w.replottedOn = some d → RealizedOn w d

/-- 손해가 현실적으로 발생한 날(`RealizedOn`)부터 장기 기간이 지난 뒤에 권리를 행사했다(민법 제766조 제2항, 국가재정법 제96조 등).
`LongLapsed`와 같은 말이지만 '불법행위를 한 날'을 평가로 받지 않고 사실과 법리에서 정한다. -/
def RealizedLapsed (w : World) : Prop :=
  w.basis = .tort ∧ ∃ d c, RealizedOn w d ∧ w.claimDate = some c ∧ addYears d (longYears w) < c

/-! ## 재항변 1: 시효중단 (민법 제168조, 제174조, 제178조) -/

/-- `d`일 현재 시효가 완성되지 않았다(그 전의 승인에 따른 중단을 반영).
* `running`: 어느 기간도 지나지 않았다. 아직 알았다고 볼 수 없거나 행사할 수 없던 날(`ShortRuns`), 손해가 현실화하지 않은 날(`LongRuns`)은
  세지 않는다. 안 날·불법행위를 한 날만으로 세어도(`ShortRunOut`, `LongRunOut`) 지나지 않았으면 이 조건을 채운다(`alive_of_not_runOut`).
* `afterAck`: 완성 전인 `a`일에 채무자가 승인했고(제168조 제3호) 그때부터 새로 진행한 기간(제178조 제1항) 안이다.
  새 기간은 짧은 쪽인 3년으로 센다(장기 기간만 문제되는 사안에서는 충분조건일 뿐이다). -/
inductive Alive (w : World) : Date → Prop
  | running (d : Date) : ¬ ShortDone w d → ¬ LongDone w d → Alive w d
  | afterAck (a d : Date) : Alive w a → w.acknowledged a → a ≤ d → d ≤ addYears a 3 → Alive w d

/-- 시효가 중단되어 완성되지 않았다.
* 승인(제168조 제3호, 제178조 제1항): 완성 전에 승인이 있었고 그로부터 3년 안에 권리를 행사했다.
* 최고(제174조): 완성 전에 최고했고 그로부터 6월 안에 재판상 청구 등을 했다. -/
def Interrupted (w : World) : Prop :=
  ∃ c, w.claimDate = some c ∧
    ((∃ a, Alive w a ∧ w.acknowledged a ∧ a ≤ c ∧ c ≤ addYears a 3) ∨
     (∃ d, w.demandDate = some d ∧ Alive w d ∧ d ≤ c ∧ c ≤ addMonths d 6))

/-- 민법 제170조의 '재판상의 청구'다. [법리 payment_order_claim] 소의 제기에 한정되지 않고, 이행의 소를 대신하는 지급명령의 신청도 포함한다
(2011다54686 s19). -/
def JudicialClaim (k : ClaimKind) : Prop := k = .suit ∨ k = .paymentOrder

/-- 민법 제170조 제2항(법률 제471호, 그 뒤 개정 없음): 재판상 청구가 각하·기각·취하로 끝났어도 그로부터 6월 안에 다시
재판상 청구를 했으면 시효는 최초의 재판상 청구로 중단된 것으로 본다. 최초의 청구 때 시효가 완성되지 않았어야 한다.
2011다54686 s20은 지급명령 신청에 관해 '특별한 사정이 없는 한'이라고 유보하지만 어떤 사정인지 말하지 않고 조문에도 없어 옮기지 않았다. -/
def RefiledInterrupted (w : World) : Prop :=
  (∃ k, w.claimKind = some k ∧ JudicialClaim k) ∧
    ∃ c x r, w.claimDate = some c ∧ w.dismissedOn = some x ∧ w.refiledDate = some r ∧
      Alive w c ∧ c ≤ x ∧ x ≤ r ∧ r ≤ addMonths x 6

/-- [법리 joint_mining] 공동광업권자는 조합계약을 한 것으로 보아(광업법 제34조, 제19조 제6항) 광업권 침해로 인한 손해배상청구권을 준합유하므로,
기존 공동광업권자의 소 제기로 청구권 전부의 시효가 중단되고, 그 뒤에 지분을 양수한 공동광업권자의 지분 부분만 따로 시효가
진행하지 않는다(96다1733 s20). 소 제기 때 시효가 완성되지 않았어야 한다. -/
def JointInterrupted (w : World) : Prop :=
  w.basis = .tort ∧ w.jointMiningClaim = true ∧ w.joinedAfterSuit = true ∧ ∃ d, w.holdersSuit = some d ∧ Alive w d

/-- 다시 제기한 소가 단기시효가 완성되기 전에 제기되었다. -/
def RefiledInTime (w : World) : Prop := ∃ c, w.refiledDate = some c ∧ ¬ ShortDone w c

/-! ## 이사의 제3자에 대한 책임: 일반 채권의 10년 -/

/-- 민법 제162조 제1항의 10년 시효가 적용되는, 상법 제401조에 기한 손해배상채권이다.
[법리 art401_ten_years] 별도로 시효를 정한 규정이 없는 이상 일반 채권으로서 10년이다(2004다63354 s18).
[법리 audit_act_excluded] 제3자가 상법 제401조의 책임만 묻는 소송에는 주식회사의 외부감사에 관한 법률 제17조 제7항의 단기시효도
적용되지 않는다(2006다82601 s19, 2005다60369 s73). -/
def TenYearClaim (w : World) : Prop := w.basis = .directorThirdParty

/-! ## 상사시효 -/

/-- 상법 제64조의 5년 상사시효가 적용되는 채권이다.
[법리 no_commercial] 상사시효는 상행위로 인한 채권에 적용되고, 불법행위로 인한 손해배상채권에는 적용되지 않는다(84다카966, 2021다220642 s9).
불법행위 청구가 아닌 채권이 상행위로 인한 것인지는 옮기지 않아, 이 정의는 필요조건만 말한다. -/
def CommercialMayApply (w : World) : Prop := w.basis ≠ .tort

/-! ## 재항변 2: 미성년자 성적 침해 (민법 제766조 제3항) -/

/-- 민법 제766조 제3항(법률 제17503호 신설, 2020. 10. 20. 시행)이 적용되어 시효가 완성되지 않았다.
* 부칙 제2조: 시행 전의 성적 침해로 생긴 청구권은 시행 당시 종전 규정에 따른 시효가 완성되지 않았어야 한다
  (2020. 10. 20. 현재 어느 기간도 지나지 않았다. 시행 뒤의 침해는 이 조건을 당연히 채운다).
* 성년이 될 때까지 진행하지 않으므로 성년이 된 날부터 센다. 성년이 된 날부터 3년 안에 행사했거나,
  장기 기간(10년·5년) 안에 행사했고 안 날부터 3년이 지나지 않았으면 완성되지 않았다.
* 성년은 생일 오전 영시에 되므로(제158조) 성년이 된 날은 기간에 넣는다(제157조 단서). 그래서 성년이 된 날부터 센
  `n`년 기간의 말일은 `n`년 뒤 같은 날의 전날이고(제160조 제2항), 그 안의 행사는 `c < addYears m n`이다. -/
def MinorTolled (w : World) : Prop :=
  w.minorSexual = true ∧ ¬ ShortRunOut w 20201020 ∧ ¬ LongRunOut w 20201020 ∧
    ∃ m c, w.majorityDate = some m ∧ w.claimDate = some c ∧
      (c < addYears m 3 ∨ (c < addYears m (longYears w) ∧ ¬ ShortRunOut w c))

/-! ## 재항변 3: 위헌결정에 따른 장기시효 배제 -/

/-- [법리 mass_killing] 과거사정리법 제2조 제1항 제3호의 민간인 집단 희생사건(1945. 8. 15.부터 한국전쟁 전후의 시기에 불법적으로 이루어진 것)에서
국가의 군인·경찰이 민간인을 집단으로 살해해 생긴 손해의 배상청구권이다(2019다216879: 군인이 1951년에 주민 수백 명을 사살한 거창사건이 제3호에 해당한다).
'전후'가 언제까지인지는 조문이 말하지 않아 정전협정일(1953. 7. 27.)까지만 옮긴다. -/
def MassKilling (w : World) : Prop :=
  w.debtor = .state ∧ ∃ t, w.killedOn = some t ∧ 19450815 ≤ t ∧ t ≤ 19530727

/-- 장기 시효(민법 제766조 제2항, 국가재정법 제96조 제2항·구 예산회계법 제96조 제2항의 5년)가 적용되지 않는다.
헌법재판소 2018. 8. 30. 2014헌바148 등 결정: 민법 제166조 제1항, 제766조 제2항 중 과거사정리법 제2조 제1항
제3호·제4호 사건에 적용되는 부분은 위헌이다.
[법리 unconst] 그 위헌결정의 효력이 미치면 제3호·제4호 사건의 국가배상청구권에는 민법 제766조 제2항이 적용되지 않고, 5년 시효도 객관적
기산점을 전제로 하는 한 적용되지 않는다(2018다233686, 2019다231625).
[법리 unconst_effect] 위헌결정의 효력은 그 당해 사건(`unconstPetitioner`)과 결정 당시 법원에 계속된 사건(`pendingAtUnconst`)에 미친다
(2018다233686 s21, 2019다231625 s10). 결정문 원문은 저장소에 없다(판결문이 인용한 범위에서만 확인). -/
def LongExcluded (w : World) : Prop :=
  (w.pastHistory34 ∨ MassKilling w) ∧ (w.pendingAtUnconst = true ∨ w.unconstPetitioner = true ∨ w.unconstApplies)

/-- [법리 killing_5y] 한국전쟁 전후 희생사건의 국가에 대한 손해배상청구권은 희생자에게 피해가 생긴 날부터 5년이 지난 때 시효가 완성되고,
진실규명결정이 있었어도 같다(2012다202819 s56, 2013다203529 s12). 그 뒤 2018. 8. 30. 위헌결정으로 이 장기시효가 배제되는 사건(`LongExcluded`)에는
이 법리가 서지 않으므로 조건으로 둔다. -/
def KillingLapsed (w : World) : Prop :=
  ¬ LongExcluded w → w.debtor = .state ∧ ∃ t c, w.killedOn = some t ∧ 19450815 ≤ t ∧ t ≤ 19530727 ∧ w.claimDate = some c ∧ addYears t 5 < c

/-! ## 재항변 4: 신의성실의 원칙에 따른 시효 항변의 배척 (민법 제2조) -/

/-- [법리 reasonable_period] 장애가 해소되거나 신뢰가 부여된 날 `d`부터 '상당한 기간' 안인 `c`일에 권리를 행사했다.
* `within6`: 특별한 사정이 없는 한 민법상 시효정지에 준하는 단기간(6개월) 안이어야 한다(2012다202819, 2013다201844).
  어느 경로든 3년을 넘을 수 없다는 조건을 함께 적는다(올바른 날짜에서는 6개월 조건이 3년 조건을 포함한다).
* `special`: 매우 특수한 사정이 있어 기간을 늘리더라도 민법 제766조 제1항의 3년을 넘을 수 없다(2012다202819).
* `criminalComp`: [법리 criminal_comp] 재심 무죄판결 확정일(`d`)부터 6개월 안에 형사보상을 청구했으면 형사보상결정 확정일부터 6개월 안에
  소를 제기하면 된다. 이때도 재심 무죄판결 확정일부터 3년을 넘을 수 없다(2013다201844).
  이 경로는 `d`가 재심 무죄판결 확정일일 때만 쓸 수 있다(진실규명결정일 등 다른 날에는 이 법리가 없다).
* `awaitedRedress`: [법리 await_redress] 진실규명결정(`d`) 뒤 국가가 피해회복을 위한 입법 등 적극적 조치를 하지 않자 결정일부터 3년이 지나기 전에
  소를 제기했으면 상당한 기간 안의 권리행사다(2013다23464 s28, 2012다202819 s75·s76). 과거사정리법의 진실규명결정일에만 쓸 수 있다.
  군의문사 진상규명결정 등에는 3년 안이면 당연히 상당한 기간이라는 법리가 없다(2013다206429 s12, 2013다212646 s9).
* `hansenRedress`: [법리 hansen_decision] 한센인피해사건법의 피해자 결정(`d`) 뒤 국가가 적극적 조치를 하지 않자 결정일부터 3년이 지나기 전에
  소를 제기했으면 상당한 기간 안의 권리행사다(2014다230535 s44·s45, 2016다267920, 2017다202166). -/
inductive Timely (w : World) (d c : Date) : Prop
  | within6 : c ≤ addMonths d 6 → c ≤ addYears d 3 → Timely w d c
  | special : w.specialDelay → c ≤ addYears d 3 → Timely w d c
  | criminalComp (q f : Date) : w.acquittalFinalDate = some d → w.compClaimDate = some q → q ≤ addMonths d 6 →
      w.compFinalDate = some f → c ≤ addMonths f 6 → c ≤ addYears d 3 → Timely w d c
  | awaitedRedress : w.truthFindingDate = some d → w.noRedress = true → c ≤ addYears d 3 → Timely w d c
  | hansenRedress : w.hansenDecidedOn = some d → w.noRedress = true → c ≤ addYears d 3 → Timely w d c

/-- 판례가 어떤 사실이 있으면 `d`일까지 권리행사를 기대할 수 없는 객관적 장애가 있었다고(또는 `d`일에 신뢰를 주었다고) 일반적으로 말한 것이다.
* `retrial`: [법리 retrial_bar] 수사과정의 위법행위로 수집한 증거에 기초해 공소가 제기되고 유죄판결이 확정되었다가 재심에서 무죄판결이 확정되면,
  그 확정 때까지 국가에 대한 손해배상청구를 기대할 수 없는 사실상의 장애가 있었다고 본다(2013다201844 s21, 2016다258148).
* `hansen`: [법리 hansen_decision] 한센인피해사건법에 따른 피해자 결정을 받은 사람에게는 그 결정 때까지 객관적 장애가 있었거나, 그 결정에 기초해
  상당한 기간 안에 권리를 행사하면 국가가 시효 완성을 주장하지 않으리라는 신뢰를 가질 특별한 사정이 있다(2014다230535 s44·s45, 2016다267920).
* `forcedLabor`: [법리 forced_labor_bar] 강제동원 피해자나 그 상속인에게는 대법원이 2018. 10. 30. 전원합의체 판결로 그 위자료청구권이 청구권협정의
  적용 대상이 아니라고 밝힐 때까지 일본 기업을 상대로 권리를 사실상 행사할 수 없는 객관적 장애가 있었다(2018다303653 s29, 2018다47533 s31). -/
inductive RuledRelief (w : World) (d : Date) : Prop
  | retrial : w.debtor ≠ .privateParty → w.illegalInvestigation = true → w.taintedEvidence = true → w.convicted = true →
      w.acquittalFinalDate = some d → RuledRelief w d
  | hansen : w.debtor = .state → w.hansenDecidedOn = some d → RuledRelief w d
  | forcedLabor : w.forcedLabor = true → d = 20181030 → RuledRelief w d

/-- [법리 truth_finding_trust] `d`일에 권리행사의 장애가 해소되었거나 채무자가 시효를 원용하지 않을 것이라는 신뢰를 주었다.
* 객관적 장애사유의 해소(`barLiftedOn`), 신뢰 부여(`trustGivenOn`)는 법원의 판단으로 받는다.
* 국가가 과거사정리법의 적용 대상인 피해자를 희생자로 확인 또는 추정하는 진실규명결정을 했으면, 피해자나 유족이
  상당한 기간 안에 권리를 행사할 때 국가가 시효 완성을 주장하지 않을 것이라고 신뢰할 만한 특별한 사정이 있다
  (2012다202819, 2012다204273). 이 경우는 채무자가 국가라는 사실과 결정일에서 바로 나온다.
  [법리 ex_officio_finding] 신청이 아니라 직권으로 한 진실규명결정도 같다(2013다16602, 2012다203652).
* 그 밖에 판례가 일반적으로 말한 경우(`RuledRelief`). -/
def ReliefOn (w : World) (d : Date) : Prop :=
  w.barLiftedOn d ∨ w.trustGivenOn d ∨ (w.debtor = .state ∧ w.truthFindingDate = some d) ∨ RuledRelief w d

/-- [법리 abuse_types] 채무자의 시효완성 주장이 신의성실의 원칙에 반하는 권리남용이어서 허용되지 않는다(민법 제2조).
판례가 드는 네 유형이다(2011다36091).
* 채무자가 시효완성 전에 권리행사나 시효중단을 불가능·현저히 곤란하게 했다(`obstructed`).
* 채무이행의 거절이 현저히 부당하거나 불공평하다(`grosslyUnfair`).
* 객관적 장애사유가 있었거나, 시효완성 후 채무자가 시효를 원용하지 않을 것 같은 신뢰를 주었다(`ReliefOn`).
  이 두 유형은 그때부터 상당한 기간(`Timely`) 안에 권리를 행사해야 한다(2012다202819, 2013다201844).

앞의 두 유형은 평가적 원시 술어 하나로 바로 성립한다. 그 판단을 원자 사실로 푸는 법리가 판결문에 없기 때문이다.
`grosslyUnfair`는 채무자가 같은 처지의 다른 채권자에게는 임의로 변제하면서 이 채권자에게만 시효를 주장하는 것과 같은 정도의
특별한 사정이 있는 경우를 말한다(2012다202819 전원합의체 s83). 불법의 중대성만으로는 이 유형이 아니다. -/
def DefenseBarred (w : World) : Prop :=
  w.obstructed ∨ w.grosslyUnfair ∨
    ∃ d c, ReliefOn w d ∧ w.claimDate = some c ∧ Timely w d c

/-- [법리] 판례가 드는 권리남용 네 유형의 근거(`DefenseBarred`의 `obstructed`·`grosslyUnfair`·장애 해소·신뢰 부여)가 없다
(2011다36091). 법원이 시효 항변이 권리남용이라는 주장을 일반적으로 배척한 쟁점에서 결론과 함께 쓴다.
진실규명결정에서 나오는 신뢰(`ReliefOn`의 셋째 갈래)는 날짜로 가리므로 여기에 넣지 않는다(`LateAfterRelief`). -/
def NoBarGround (w : World) : Prop :=
  ¬ w.obstructed ∧ ¬ w.grosslyUnfair ∧ ∀ d, ¬ w.barLiftedOn d ∧ ¬ w.trustGivenOn d

/-- [법리 reasonable_period] 장애가 해소되거나 신뢰가 부여된 날부터 3년을 넘겨 권리를 행사했다.
이때는 상당한 기간 안의 권리행사가 아니어서 그 사정으로는 시효 항변을 막지 못한다(2012다202819). -/
def LateAfterRelief (w : World) : Prop :=
  ∃ d c, ReliefOn w d ∧ w.claimDate = some c ∧ addYears d 3 < c

/-- 진실규명결정 말고는 시효 항변을 막을 사정이 없다: 권리행사를 곤란하게 하지도, 이행 거절이 현저히 부당하지도 않았고, 다른 장애 해소나
신뢰 부여가 있었더라도 진실규명결정일보다 늦지 않다. 판결이 다루지 않은 사정을 목표의 조건으로 드러낼 때 쓴다.
[법리 late_not_abuse] 이때 진실규명결정부터 3년을 넘긴 권리행사에 시효 완성을 주장하는 것은 권리남용이 아니다
(2013다203529 s15, 2013다210220 s8). 규칙에서는 `not_barred_of_late`가 끌어낸다. -/
def NoOtherBar (w : World) : Prop :=
  ¬ w.obstructed ∧ ¬ w.grosslyUnfair ∧ ∀ d, ReliefOn w d → ∃ t, w.truthFindingDate = some t ∧ d ≤ t

/-! ## 규칙에 관한 일반 정리 -/

/-- 기산점이 `x` 이전이면 `x`부터 센 기간이 지난 날에는 그 기산점부터 센 기간도 지났다("늦어도 `x`에는 알았다"). -/
theorem addYears_lt_of_le {k x c : Date} {n : Nat} (h : k ≤ x) (hx : addYears x n < c) : addYears k n < c :=
  Nat.lt_of_le_of_lt (Nat.add_le_add_right h _) hx

/-- 기산점이 `x` 이후이면 `x`부터 센 기간 안의 날은 그 기산점부터 센 기간 안이다("`x` 전에는 알지 못했다"). -/
theorem le_addYears_of_le {k x c : Date} {n : Nat} (h : x ≤ k) (hx : c ≤ addYears x n) : c ≤ addYears k n :=
  Nat.le_trans hx (Nat.add_le_add_right h _)

theorem lapsed_of_short (w : World) (h : ShortLapsed w) : Lapsed w := Or.inl h

theorem lapsed_of_long (w : World) (h : LongLapsed w) : Lapsed w := Or.inr h

/-- 불법행위 청구이고, 안 날 `k`부터 3년이 지난 `c`일에 권리를 행사했으면 단기 시효기간이 지났다. -/
theorem short_lapsed_intro (w : World) (k c : Date) (hb : w.basis = .tort) (hk : w.knewOn k)
    (hc : w.claimDate = some c) (h : addYears k 3 < c) : ShortLapsed w :=
  ⟨c, hc, hb, k, hk, h⟩

/-- 불법행위 청구이고, 불법행위를 한 날 `t`부터 장기 기간이 지난 `c`일에 권리를 행사했으면 장기 시효기간이 지났다. -/
theorem long_lapsed_intro (w : World) (t c : Date) (hb : w.basis = .tort) (ht : w.tortOn t)
    (hc : w.claimDate = some c) (h : addYears t (longYears w) < c) : LongLapsed w :=
  ⟨c, hc, hb, t, ht, h⟩

/-- 장기 기간은 길어야 10년이다. -/
theorem longYears_le_ten (w : World) : longYears w ≤ 10 := by
  unfold longYears
  split <;> decide

/-- 불법행위를 한 날 `t`부터 10년이 지난 `c`일에 권리를 행사했으면, 당사자가 국가인지와 관계없이 장기 시효기간이 지났다. -/
theorem long_lapsed_of_ten (w : World) (t c : Date) (hb : w.basis = .tort) (ht : w.tortOn t)
    (hc : w.claimDate = some c) (h : addYears t 10 < c) : LongLapsed w :=
  long_lapsed_intro w t c hb ht hc
    (Nat.lt_of_le_of_lt (Nat.add_le_add_left (Nat.mul_le_mul_right _ (longYears_le_ten w)) _) h)

/-- 손해가 현실적으로 발생한 날부터 10년이 지났으면, 당사자가 국가인지와 관계없이 장기 기간이 지났다. -/
theorem realized_lapsed_of_ten (w : World) (d c : Date) (hb : w.basis = .tort) (hd : RealizedOn w d)
    (hc : w.claimDate = some c) (h : addYears d 10 < c) : RealizedLapsed w :=
  ⟨hb, d, c, hd, hc,
    Nat.lt_of_le_of_lt (Nat.add_le_add_left (Nat.mul_le_mul_right _ (longYears_le_ten w)) _) h⟩

/-- 불법행위 청구가 아니면 민법 제766조 제1항의 단기 시효기간은 지나지 않는다. -/
theorem not_short_of_basis (w : World) (h : w.basis ≠ .tort) : ¬ ShortLapsed w :=
  fun ⟨_, _, hb, _⟩ => h hb

/-- 불법행위 청구가 아니면 민법 제766조 제2항의 장기 시효기간은 지나지 않는다. -/
theorem not_long_of_basis (w : World) (h : w.basis ≠ .tort) : ¬ LongLapsed w :=
  fun ⟨_, _, hb, _⟩ => h hb

/-- `c`일에 권리를 행사했고 안 날이 모두 `c`의 3년 전 이후이면 단기 시효기간은 지나지 않았다. -/
theorem not_short_of_knew (w : World) (c : Date) (hc : w.claimDate = some c)
    (h : ∀ k, w.knewOn k → c ≤ addYears k 3) : ¬ ShortLapsed w := by
  intro ⟨c', hc', _, k, hk, hlt⟩
  have : c' = c := by rw [hc] at hc'; exact (Option.some.inj hc').symm
  subst this
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (h k hk))

/-- `c`일에 권리를 행사했고 불법행위를 한 날이 모두 `c`의 장기 기간 전 이후이면 장기 시효기간은 지나지 않았다. -/
theorem not_long_of_tort (w : World) (c : Date) (hc : w.claimDate = some c)
    (h : ∀ t, w.tortOn t → c ≤ addYears t (longYears w)) : ¬ LongLapsed w := by
  intro ⟨c', hc', _, t, ht, hlt⟩
  have : c' = c := by rw [hc] at hc'; exact (Option.some.inj hc').symm
  subst this
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (h t ht))

/-- 날짜 계산의 예: 2009. 8. 18.의 6개월 뒤는 2010. 2. 18., 2011. 10. 31.의 6개월 뒤는 2012. 4. 31.(= 4월 말일까지). -/
example : addMonths 20090818 6 = 20100218 ∧ addMonths 20111031 6 = 20120431 ∧ addYears 20090818 3 = 20120818 := by
  decide

theorem not_lapsed_intro (w : World) (hs : ¬ ShortLapsed w) (hl : ¬ LongLapsed w) : ¬ Lapsed w :=
  fun h => h.elim hs hl

/-- 국가나 지방자치단체가 채무자이면 장기 기간은 5년이다. -/
theorem longYears_of_public_debtor (w : World) (h : w.debtor ≠ .privateParty) : longYears w = 5 := by
  simp [longYears, PublicMoney, h]

/-- 국가나 지방자치단체가 채권자이면 장기 기간은 5년이다. -/
theorem longYears_of_public_creditor (w : World) (h : w.creditor ≠ .privateParty) : longYears w = 5 := by
  simp [longYears, PublicMoney, h]

/-- 채권자와 채무자가 모두 국가·지방자치단체가 아니면 장기 기간은 10년이다. -/
theorem longYears_of_private (w : World) (hd : w.debtor = .privateParty) (hc : w.creditor = .privateParty) :
    longYears w = 10 := by
  simp [longYears, PublicMoney, hd, hc]

/-- 3년을 넘기면 어느 경로로도 상당한 기간 안이 아니다. -/
theorem not_timely_of_late (w : World) (d c : Date) (h : addYears d 3 < c) : ¬ Timely w d c := by
  intro ht
  cases ht with
  | within6 _ h3 => exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h3)
  | special _ h3 => exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h3)
  | criminalComp _ _ _ _ _ _ _ h3 => exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h3)
  | awaitedRedress _ _ h3 => exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h3)
  | hansenRedress _ _ h3 => exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h3)

/-- 국가가 진실규명결정을 한 날은 신뢰가 부여된 날이다. -/
theorem relief_of_truth_finding (w : World) (d : Date) (hs : w.debtor = .state)
    (ht : w.truthFindingDate = some d) : ReliefOn w d := Or.inr (Or.inr (Or.inl ⟨hs, ht⟩))

/-- 판례가 일반적으로 말한 장애·신뢰의 날은 장애가 해소되거나 신뢰가 부여된 날이다. -/
theorem relief_of_ruled {w : World} {d : Date} (h : RuledRelief w d) : ReliefOn w d := Or.inr (Or.inr (Or.inr h))

/-- 진실규명결정일부터 3년을 넘겨 권리를 행사했고 다른 사정이 없으면 시효 항변은 권리남용이 아니다. -/
theorem not_barred_of_late {w : World} {t c : Date} (ht : w.truthFindingDate = some t) (hc : w.claimDate = some c)
    (hlt : addYears t 3 < c) : NoOtherBar w → ¬ DefenseBarred w := by
  intro ⟨ho, hg, hr⟩ hb
  rcases hb with h | h | ⟨d, c', hd, hc', htm⟩
  · exact ho h
  · exact hg h
  · obtain ⟨t', ht', hle⟩ := hr d hd
    have e1 : t' = t := by rw [ht] at ht'; exact (Option.some.inj ht').symm
    have e2 : c' = c := by rw [hc] at hc'; exact (Option.some.inj hc').symm
    subst e1 e2
    exact not_timely_of_late w d c' (addYears_lt_of_le hle hlt) htm

/-- 권리를 행사할 수 없었던 날은 단기시효가 진행하지 않는다. -/
theorem not_runs_of_barred {w : World} {d : Date} (h : Barred w d) : ¬ ShortRuns w d := fun hr => hr.2.2.1 h

/-- `n`일 전에는 권리를 행사할 수 없었고 `c`가 `n`일부터 3년 안이면 `c`일에 단기시효는 완성되지 않았다. -/
theorem not_done_of_barred {w : World} {n c : Date} (h : ∀ e, e < n → Barred w e) (hc : c ≤ addYears n 3) :
    ¬ ShortDone w c := by
  intro ⟨d, hr, hlt⟩
  have hd : n ≤ d := Nat.le_of_not_lt (fun hx => hr.2.2.1 (h d hx))
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le hd hc))

/-- `n`일 전에는 안 날이 왔다고 볼 수 없었고 `c`가 `n`일부터 3년 안이면 `c`일에 단기시효는 완성되지 않았다. -/
theorem not_done_of_unknown {w : World} {n c : Date} (h : ∀ e, e < n → NotYetKnown w e) (hc : c ≤ addYears n 3) :
    ¬ ShortDone w c := by
  intro ⟨d, hr, hlt⟩
  have hd : n ≤ d := Nat.le_of_not_lt (fun hx => hr.2.2.2 (h d hx))
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le hd hc))

/-- `n`일 전에는 손해가 현실화하지 않았고 `c`가 `n`일부터 장기 기간 안이면 `c`일에 장기시효는 완성되지 않았다. -/
theorem not_longDone_of_unrealized {w : World} {n c : Date} (h : ∀ e, e < n → HarmUnrealized w e)
    (hc : c ≤ addYears n (longYears w)) : ¬ LongDone w c := by
  intro ⟨d, hr, hlt⟩
  have hd : n ≤ d := Nat.le_of_not_lt (fun hx => hr.2.2 (h d hx))
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (le_addYears_of_le hd hc))

/-- 장기 기간은 짧아야 5년이다. -/
theorem five_le_longYears (w : World) : 5 ≤ longYears w := by
  unfold longYears
  split <;> decide

/-- 안 날부터 센 3년이 지나지 않았으면 단기시효는 완성되지 않았다. -/
theorem not_done_of_not_runOut {w : World} {c : Date} (h : ¬ ShortRunOut w c) : ¬ ShortDone w c :=
  fun ⟨_, ⟨hb, ⟨k, hk, hle⟩, _⟩, hlt⟩ => h ⟨hb, k, hk, addYears_lt_of_le hle hlt⟩

/-- 불법행위를 한 날부터 센 장기 기간이 지나지 않았으면 장기시효는 완성되지 않았다. -/
theorem not_longDone_of_not_runOut {w : World} {c : Date} (h : ¬ LongRunOut w c) : ¬ LongDone w c :=
  fun ⟨_, ⟨hb, ⟨t, ht, hle⟩, _⟩, hlt⟩ => h ⟨hb, t, ht, addYears_lt_of_le hle hlt⟩

/-- 두 기간이 모두 지나지 않았으면 시효가 완성되지 않았다. -/
theorem alive_of_not_runOut {w : World} {d : Date} (hs : ¬ ShortRunOut w d) (hl : ¬ LongRunOut w d) : Alive w d :=
  .running d (not_done_of_not_runOut hs) (not_longDone_of_not_runOut hl)

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  basis := .tort
  debtor := .privateParty
  creditor := .privateParty
  claimDate := none
  demandDate := none
  claimKind := none
  dismissedOn := none
  refiledDate := none
  actDate := none
  taxLostOn := none
  counterAcquittedOn := none
  predictedLifeEnd := none
  killedOn := none
  voidedOn := none
  cartelFinalOn := none
  seizedAcquittalOn := none
  bodyHarmOn := none
  laterFoundOn := none
  blameReversedOn := none
  coConvictClearedOn := none
  injunctionWonOn := none
  repComplicit := false
  paidLossOn := none
  replottedOn := none
  repurchaseLostOn := none
  registeredOn := none
  jointMiningClaim := false
  holdersSuit := none
  joinedAfterSuit := false
  abductedSelf := false
  inNorth := fun _ => false
  pensionDeniedOn := none
  minorSexual := false
  majorityDate := none
  pendingAtUnconst := false
  unconstPetitioner := false
  truthFindingDate := none
  noRedress := false
  findingOn := none
  findingNoticeOn := none
  hansenDecidedOn := none
  forcedLabor := false
  illegalInvestigation := false
  convicted := false
  taintedEvidence := false
  acquittalFinalDate := none
  compClaimDate := none
  compFinalDate := none
  knewOn := fun _ => False
  knewWrongdoer := fun _ => True
  knewCausation := fun _ => True
  ableToKnow := fun _ => True
  guardKnew := fun _ => True
  laterUnforeseen := False
  overrunForeseen := fun _ => False
  tortOn := fun _ => False
  acknowledged := fun _ => False
  obstructed := False
  grosslyUnfair := False
  barLiftedOn := fun _ => False
  trustGivenOn := fun _ => False
  specialDelay := False
  pastHistory34 := False
  unconstApplies := False
  waived := False
  serviceInjury := False
  abductedSpecial := False

/-! ## 시험: 더한 규칙의 요건이 빠지면 결론이 서지 않는다 -/

section Tests

/-- 각하 뒤 6월을 넘겨 다시 소를 제기하면 최초의 청구로 중단된 것으로 보지 않는다(2007. 11. 13. 각하, 2008. 5. 14. 제소). -/
example : ¬ RefiledInterrupted { World.base with claimKind := some .paymentOrder, claimDate := some 20070921, dismissedOn := some 20071113, refiledDate := some 20080514 } := by
  rintro ⟨_, c, x, r, _, hx, hr, _, _, _, h⟩
  simp [World.base] at hx hr
  subst hx hr
  revert h; decide

/-- 지분을 소 제기 뒤에 양수했다는 사실이 없으면 이 법리가 서지 않는다. -/
example : ¬ JointInterrupted { World.base with jointMiningClaim := true, holdersSuit := some 19940101 } := by
  simp [JointInterrupted, World.base]

/-- 납북된 본인이 아니라 가족 고유의 청구권이면 안 날부터 단기시효가 진행한다(2009다33754 쟁점 2). -/
example : ShortRuns { World.base with debtor := .state, inNorth := (fun _ => true), knewOn := (fun d => d = 19771013) } 19771013 := by
  refine ⟨rfl, ⟨19771013, rfl, Nat.le_refl _⟩,?_, by intro h; cases h <;> simp_all [World.base]⟩
  intro h
  cases h with
  | abducted _ _ h _ _ => simp [World.base] at h
  | serviceComp _ _ _ h _ _ => simp [World.base] at h

/-- 납북된 본인이어도 특별한 사정이 있으면 이 규칙이 서지 않아 안 날부터 진행한다. -/
example : ShortRuns { World.base with debtor := .state, abductedSelf := true, inNorth := (fun _ => true), abductedSpecial := True, knewOn := (fun d => d = 19771012) } 19771012 := by
  refine ⟨rfl, ⟨19771012, rfl, Nat.le_refl _⟩,?_, by intro h; cases h <;> simp_all [World.base]⟩
  intro h
  cases h with
  | abducted _ _ _ _ h => exact h trivial
  | serviceComp _ _ _ h _ _ => simp [World.base] at h

/-- 보상을 받을 수 없음이 판명된 날부터는 진행한다. -/
example : ShortRuns { World.base with debtor := .state, serviceInjury := True, pensionDeniedOn := some 19960307, knewOn := (fun d => d = 19920217) } 19960307 := by
  refine ⟨rfl, ⟨19920217, rfl, by decide⟩,?_, by intro h; cases h <;> simp_all [World.base]⟩
  intro h
  cases h with
  | abducted _ _ h _ _ => simp [World.base] at h
  | serviceComp n _ _ _ hn hlt =>
    simp [World.base] at hn
    subst hn
    exact Nat.lt_irrefl _ hlt

/-- 장애 사유가 없으면 안 날부터 3년이 지나 완성된다. -/
example : ShortDone { World.base with knewOn := (fun d => d = 19920217) } 19960918 := by
  refine ⟨19920217, ⟨rfl, ⟨19920217, rfl, Nat.le_refl _⟩, ?_, by intro h; cases h <;> simp_all [World.base]⟩, by decide⟩
  intro h
  cases h with
  | abducted _ h _ _ _ => simp [World.base] at h
  | serviceComp _ _ h _ _ _ => exact h rfl

/-- 국가가 적극적 조치를 하지 않았다는 사실이 없으면, 진실규명결정일부터 3년 안이라는 것만으로는 상당한 기간 안이 아니다(2013다206429 s12와 같은 방향). -/
example : ¬ Timely { World.base with debtor := .state, truthFindingDate := some 20090818 } 20090818 20120314 := by
  intro h
  cases h with
  | within6 h _ => revert h; decide
  | special h _ => exact h
  | criminalComp _ _ h _ _ _ _ _ => simp [World.base] at h
  | awaitedRedress _ h _ => simp [World.base] at h
  | hansenRedress h _ _ => simp [World.base] at h

/-- 진실규명결정일부터 3년을 넘기면 국가가 아무 조치를 하지 않았어도 상당한 기간 안이 아니다. -/
example : ¬ Timely { World.base with debtor := .state, truthFindingDate := some 20090818, noRedress := true } 20090818 20121030 :=
  not_timely_of_late _ _ _ (by decide)

/-- 무죄판결이 확정된 날부터는 단기시효가 진행한다. -/
example : ShortDone { World.base with counterAcquittedOn := some 20040924, knewOn := (fun d => d = 20000221) } 20080318 := by
  refine ⟨20040924, ⟨rfl, ⟨20000221, rfl, by decide⟩, ?_, ?_⟩, by decide⟩
  · intro h
    cases h with
    | abducted _ h _ _ _ => simp [World.base] at h
    | serviceComp _ _ h _ _ _ => exact h rfl
  · intro h
    cases h with
    | counterProsecuted x hx hlt => simp [World.base] at hx; subst hx; exact Nat.lt_irrefl _ hlt
    | lifeOverrun _ h _ _ => simp [World.base] at h
    | wrongdoerUnknown h => exact h trivial
    | retrial _ h _ _ _ => simp [World.base] at h
    | findingNotice _ h _ => simp [World.base] at h
    | findingPending _ h _ => simp [World.base] at h
    | voidDisposition _ h _ => simp [World.base] at h
    | cartelSuit _ h _ => simp [World.base] at h
    | beforeHarm _ h _ => simp [World.base] at h
    | laterDamage _ h _ _ => simp [World.base] at h
    | blamed _ h _ => simp [World.base] at h
    | coInvestigated _ h _ => simp [World.base] at h
    | injunction _ h _ => simp [World.base] at h
    | causationUnknown h => exact h trivial
    | incapable h => exact h trivial
    | repComplicit h _ => simp [World.base] at h

/-- 예측된 여명기간이 지나기 전이라도 더 살 것을 예상할 수 있었으면 그때부터 진행한다(99다42797). -/
example : ShortRuns { World.base with predictedLifeEnd := some 19980430, overrunForeseen := (fun _ => True), knewOn := (fun d => d = 19950101) } 19950101 := by
  refine ⟨rfl, ⟨19950101, rfl, Nat.le_refl _⟩, ?_, ?_⟩
  · intro h
    cases h with
    | abducted _ h _ _ _ => simp [World.base] at h
    | serviceComp _ _ h _ _ _ => exact h rfl
  · intro h
    cases h with
    | counterProsecuted _ h _ => simp [World.base] at h
    | lifeOverrun _ _ _ h => exact h trivial
    | wrongdoerUnknown h => exact h trivial
    | retrial _ h _ _ _ => simp [World.base] at h
    | findingNotice _ h _ => simp [World.base] at h
    | findingPending _ h _ => simp [World.base] at h
    | voidDisposition _ h _ => simp [World.base] at h
    | cartelSuit _ h _ => simp [World.base] at h
    | beforeHarm _ h _ => simp [World.base] at h
    | laterDamage _ h _ _ => simp [World.base] at h
    | blamed _ h _ => simp [World.base] at h
    | coInvestigated _ h _ => simp [World.base] at h
    | injunction _ h _ => simp [World.base] at h
    | causationUnknown h => exact h trivial
    | incapable h => exact h trivial
    | repComplicit h _ => simp [World.base] at h

/-- 가해행위가 있은 날 손해도 현실화했으면 그날부터 5년이 지나 완성된다(국가 채무자). -/
example : LongDone { World.base with debtor := .state, actDate := some 19801126, tortOn := (fun d => d = 19801126) } 20090605 := by
  refine ⟨19801126, ⟨rfl, ⟨19801126, rfl, Nat.le_refl _⟩, ?_⟩, by decide⟩
  intro h
  cases h with
  | beforeAct a ha hlt => simp [World.base] at ha; subst ha; exact Nat.lt_irrefl _ hlt
  | taxSuit _ h _ => simp [World.base] at h
  | seizedDestroyed _ h _ => simp [World.base] at h
  | beforeHarm _ h _ => simp [World.base] at h
  | repurchase _ h _ => simp [World.base] at h

/-- 재심 무죄판결이 확정되었어도 유죄판결의 증거가 위법한 수사로 얻은 것이라는 사실이 없으면 이 규칙으로는 장애가 서지 않는다(2013다217962와 같은 방향). -/
example : ¬ ReliefOn { World.base with debtor := .state, illegalInvestigation := true, convicted := true, acquittalFinalDate := some 20110127 } 20110127 := by
  rintro (h | h | ⟨_, h⟩ | h)
  · exact h
  · exact h
  · simp [World.base] at h
  · cases h with
    | retrial _ _ h _ _ => simp [World.base] at h
    | hansen _ h => simp [World.base] at h
    | forcedLabor h _ => simp [World.base] at h

/-- 진실규명결정통지서가 송달된 날부터는 진행한다(결정일부터 세면 3년이 지났어도 송달일부터 세면 지나지 않을 수 있다). -/
example : ShortInTime { World.base with claimDate := some 20120822, findingNoticeOn := some 20090911, knewOn := (fun _ => True) } ∧
    ShortDone { World.base with findingNoticeOn := some 20090911, knewOn := (fun _ => True) } 20120912 := by
  refine ⟨⟨20120822, rfl, not_done_of_unknown (n := 20090911) (fun e he => .findingNotice _ rfl he) (by decide)⟩,
    20090911, ⟨rfl, ⟨20090911, trivial, Nat.le_refl _⟩, ?_, ?_⟩, by decide⟩
  · intro h
    cases h with
    | abducted _ h _ _ _ => simp [World.base] at h
    | serviceComp _ _ h _ _ _ => exact h rfl
  · intro h
    cases h with
    | counterProsecuted _ h _ => simp [World.base] at h
    | lifeOverrun _ h _ _ => simp [World.base] at h
    | wrongdoerUnknown h => exact h trivial
    | retrial _ h _ _ _ => simp [World.base] at h
    | findingNotice n h hlt => simp [World.base] at h; subst h; exact Nat.lt_irrefl _ hlt
    | findingPending _ h _ => simp [World.base] at h
    | voidDisposition _ h _ => simp [World.base] at h
    | cartelSuit _ h _ => simp [World.base] at h
    | beforeHarm _ h _ => simp [World.base] at h
    | laterDamage _ h _ _ => simp [World.base] at h
    | blamed _ h _ => simp [World.base] at h
    | coInvestigated _ h _ => simp [World.base] at h
    | injunction _ h _ => simp [World.base] at h
    | causationUnknown h => exact h trivial
    | incapable h => exact h trivial
    | repComplicit h _ => simp [World.base] at h

/-- 위헌결정의 효력이 미친다는 사정이 없으면 민간인 집단 희생사건이라는 것만으로 장기시효가 배제되지 않는다. -/
example : ¬ LongExcluded { World.base with debtor := .state, killedOn := some 19501001 } := by
  simp [LongExcluded, World.base]

/-- 진실규명결정 뒤에 따로 장애가 해소되었으면 결정일부터 3년이 지났다는 것만으로 항변이 허용되지 않는다. -/
example : DefenseBarred { World.base with debtor := .state, truthFindingDate := some 20090105, claimDate := some 20120116, barLiftedOn := (fun d => d = 20111201) } :=
  Or.inr (Or.inr ⟨20111201, 20120116, Or.inl rfl, rfl, .within6 (by decide) (by decide)⟩)

/-- 후유증이 뒤늦게 밝혀졌어도 불법행위 당시 예견할 수 있었으면 그것만으로 안 날이 늦춰지지 않는다. -/
example : ShortRuns { World.base with laterFoundOn := some 19860331, knewOn := (fun d => d = 19830911) } 19830911 := by
  refine ⟨rfl, ⟨19830911, rfl, Nat.le_refl _⟩, ?_, ?_⟩ <;> (intro h; cases h <;> simp_all [World.base])

/-- 법인의 대표자가 가담하지 않았으면 다른 임원이 몰랐다는 것만으로 안 날이 늦춰지지 않는다. -/
example : ShortRuns { World.base with guardKnew := (fun _ => False), knewOn := (fun d => d = 19910824) } 19910824 := by
  refine ⟨rfl, ⟨19910824, rfl, Nat.le_refl _⟩, ?_, ?_⟩ <;> (intro h; cases h <;> simp_all [World.base])

/-- 환지처분 공고일부터 10년이 되는 날까지의 행사는 기간이 지난 뒤의 것이 아니다. -/
example : ¬ RealizedLapsed { World.base with replottedOn := some 19730704, claimDate := some 19830704 } := by
  rintro ⟨_, d, c, hd, hc, hlt⟩
  cases hd with
  | paid h => simp [World.base] at h
  | replotted h =>
    simp [World.base] at h hc
    subst h hc
    revert hlt; decide

end Tests

end VJK.Civil.TortLimitation
