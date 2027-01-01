import VerifiedJudgeKr.Basic

/-!
# 명의신탁재산의 증여의제 (명제 규칙)

상속세 및 증여세법 제45조의2(2004~), 제41조의2(1999~2003), 제43조(1997~1998), 구 상속세법 제32조의2(~1996).

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/상속세및증여세법/법률/제45조의2/index.tsv`,
`…/제43조/index.tsv`, `docs/gift45/versions.md`, `docs/gift45/rules.json`에 있다.
구 상속세법 제32조의2(1996년 이전)는 조문 자료가 저장소에 없다. 그 시기의 규칙은 대법원 판결문이 인용한 조문 문언에
기댄 것이고 정의마다 출처 판결을 적었다(`docs/gift45/rules_notes.md`의 "조문으로 확인하지 못한 점").

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 재산의 종류, 명의자 이름이 어느 장부에 어떻게 올랐는지, 날짜, 누가 승낙했는지 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `docs/gift45/rules.json`의 `evaluative`): 실제소유자가 명의자와 다른지,
   조세회피 목적이 있었는지처럼 원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`에만 쓸 수 있다.
3. **규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 것은 `[법리]`와 출처 사건번호를 적었다.

결론은 증여의제 본문 요건 `Deemed w`와, 본문과 따로 둔 적용 배제 사유(`Excepted`, `Unilateral`, `Repeated`, `Returned`)로
나뉜다. 단서·배제 사유가 "없다"는 것은 판결문에 문장이 없는 한 전제할 수 없으므로 `Deemed`에 넣지 않았다.
증여재산가액, 납세의무자(2019년 개정), 부과제척기간, 가산세는 다루지 않는다. 사람 검토 전이다.
-/

namespace VJK.Gift.NomineeTrust

/-! ## 원자 사실의 어휘 -/

/-- 재산의 종류(사실). 증여의제 대상인지는 `Target`이 정한다. -/
inductive Asset
  /-- 주식·출자지분(기명주식). -/
  | share
  /-- 기명식 사채(전환사채 포함). -/
  | bond
  /-- 토지. -/
  | land
  /-- 건물. -/
  | building
  /-- 자동차·선박·중기처럼 법률상 등록하는 재산. -/
  | registeredGoods
  /-- 골프회원권. -/
  | golfMembership
  /-- 아파트 분양권·당첨권. -/
  | presaleRight
  /-- 그 밖에 당사자 사이의 계약으로 장부에 이름을 적기로 한 채권. -/
  | contractualClaim
  /-- 예금 등 금전채권. -/
  | deposit
  /-- 그 밖의 재산. 등기등을 법률상 요하는지는 `World.legallyRegistrable`로 받는다. -/
  | other
  deriving Repr, DecidableEq

/-- 명의자 이름이 어떻게 장부에 올랐는가(사실). 이것이 "명의자로 등기등을 한" 것인지는 `Recorded`가 정한다. -/
inductive Record
  /-- 주주명부·사원명부(증권거래법상 실질주주명부 포함)에 명의자 이름으로 명의개서(등재)했다. -/
  | shareRegister
  /-- 사채원부에 명의자 이름으로 등재했다. -/
  | bondRegister
  /-- 부동산등기부에 명의자 이름으로 소유권보존·이전등기를 했다. -/
  | landRegistry
  /-- 자동차등록원부 등 법률상 등록부에 명의자 이름으로 등록했다. -/
  | goodsRegistry
  /-- 증권회사 고객계좌부·대체결제회사 예탁자계좌부에 명의자 이름으로 적혔을 뿐이다. -/
  | brokerAccount
  /-- 세무서에 낸 주식등변동상황명세서(주주 등에 관한 서류)에 명의자가 소유자로 적혔을 뿐이다. -/
  | changeStatement
  /-- 회원명부·분양자명부·분양계약서처럼 계약상 장부에 명의자 이름으로 적혔다. -/
  | contractualList
  /-- 그 밖의 장부에 명의자 이름으로 적혔다. -/
  | otherLedger
  /-- 실제소유자가 재산을 취득한 뒤 자기 이름으로 바꾸지 않아 종전 명의자 이름이 그대로 남아 있다
  (명의자 앞으로 새로 등기등을 한 것이 아니다). 종전 명의개서를 그대로 쓰기로 명의자와 합의했는지는
  `World.consent`로 받는다. -/
  | stale
  /-- 명의자 앞으로 아무 등기등도 하지 않았다(명의만 빌려 매수하고 등기 없이 전매한 경우 등). -/
  | none
  deriving Repr, DecidableEq

/-- 명의자 이름으로 된 재산이 어디에서 나왔는가(사실). -/
inductive Origin
  /-- 판결문에 경위가 없거나 아래 어느 것도 아니다. -/
  | unspecified
  /-- 기존 명의신탁재산에서 나온 것이 아닌 처음의 명의신탁(매수·설립 시 인수 등)이다. -/
  | initial
  /-- 유상증자에서 신주인수대금을 납입하고 명의자 이름으로 인수한 신주다. 그 대금이 과세되었거나 과세될 수 있는
  기존 명의신탁 주식의 매도대금이라고 인정된 것은 `saleProceeds`로 적는다(2014두2331 s78). -/
  | paidInIncrease
  /-- 기존 명의신탁 주식을 팔기 전에, 따로 연 증권계좌에 넣은 투자금으로 사서 같은 명의자 이름으로 명의개서한
  주식이다. -/
  | boughtBeforeSale
  /-- 준비금·이익잉여금의 자본전입으로 기존 명의신탁 주식에 지분비율대로 배정된 무상주다. -/
  | bonusIssue
  /-- 기존 명의신탁 주식을 판 대금으로 사서 같은 명의자 이름으로 명의개서한 주식이다. -/
  | saleProceeds
  /-- 흡수합병으로 기존 명의신탁 주식(합병구주)에 상응해 배정된 합병신주다. -/
  | merger
  /-- 주식의 포괄적 교환으로 기존 명의신탁 주식을 넘기고 받은 완전모회사의 신주다. -/
  | shareExchange
  /-- 명의신탁한 기명식 전환사채를 전환해 받은 주식이다. -/
  | bondConversion
  /-- 기존 명의신탁 주식을 담보로 빌린 돈으로 샀고, 명의개서 전에 기존 주식을 판 대금으로 그 대출금을 갚았다. -/
  | loanRepaidBeforeEntry
  /-- 기존 명의신탁 주식이 팔리지 않고 남아, 뒤의 주주명부 폐쇄일에도 같은 명의로 올라 있다.
  그 주식이 앞서 증여의제 대상이 되었는지는 `World.priorDeemable`·`priorTaxed`가 말한다. -/
  | retained
  /-- 기존 명의신탁 주식을 담보로 빌린 돈으로 사서 같은 명의자 이름으로 명의개서한 주식이다. 명의개서 전에 기존 주식을 판
  대금으로 그 대출금을 갚았다고 인정된 것은 `loanRepaidBeforeEntry`로 적는다(2018두37755 s21). -/
  | pledgedLoan
  deriving Repr, DecidableEq

/-- 실제소유자가 소유권을 취득한 원인(명의개서 해태형에 쓴다). -/
inductive Acquisition
  /-- 매매 등 양수. -/
  | purchase
  /-- 명의수탁자 앞으로 명의개서가 되어 있던 명의신탁 주식을 명의신탁자의 상속인이 상속으로 취득했다. -/
  | inheritance
  /-- 그 밖이거나 판결문에 없다. -/
  | other
  deriving Repr, DecidableEq

/-- 명의자가 돌려준 것(사실). -/
inductive ReturnKind
  /-- 돌려준 것이 없거나 판결문에 없다. -/
  | none
  /-- 명의신탁을 해지하고 그 재산의 명의를 명의신탁자 앞으로 돌렸다. -/
  | assetToTrustor
  /-- 명의신탁자의 지시에 따라 그 재산의 명의를 제3자 앞으로 옮겼다. -/
  | assetToThirdParty
  /-- 재산을 처분하고 그 대금(금전)을 명의신탁자에게 주었다. -/
  | proceeds
  deriving Repr, DecidableEq

/-- 명의자가 그 재산의 취득 대금을 어떻게 냈는가(사실). -/
inductive Funding
  /-- 판결문에 없거나 명의자가 낸 것이 아니다. -/
  | unstated
  /-- 명의자가 스스로 대금을 내고 그 재산을 취득했다. -/
  | nomineeOwn
  /-- 명의자가 그 재산을 양수하면서 대금을 빌려 냈고, 그 빚을 자기 채무로 적었다. -/
  | nomineeLoan
  deriving Repr, DecidableEq

/-- 명의자 이름으로 등기한 까닭이 된 사정(사실). 법원이 그 사정 때문에 명의를 달리했다고 인정한 것만 적는다. -/
inductive LentBecause
  /-- 판결문에 없거나 아래 어느 것도 아니다. -/
  | unstated
  /-- 양도인이 실제소유자 앞으로 등기를 넘겨주기를 거부했기 때문이다. -/
  | transferorRefused
  /-- 법령 때문에 실제소유자 이름으로 등기할 수 없었기 때문이다. -/
  | legalBar
  deriving Repr, DecidableEq

/-- [평가] 명의신탁을 한 이유에 관한 법원의 판단. 조세회피 목적이 있는지는 `World.avoidance`가 정한다. -/
inductive Reason
  /-- 판결문이 이유를 따로 판단하지 않았거나 옮기지 않았다. -/
  | unstated
  /-- 조세회피가 아닌 다른 이유에서 이루어졌음을 법원이 인정했다. -/
  | other
  /-- 조세회피 목적이 없었다는 점(조세회피와 상관없는 뚜렷한 목적이 있었다는 점)의 증명이 없거나 부족하다고 했다. -/
  | notShown
  deriving Repr, DecidableEq

/-- [평가] 명의신탁으로 줄어드는 조세에 관한 법원의 판단. -/
inductive Saving
  /-- 판결문이 따로 판단하지 않았거나 옮기지 않았다. -/
  | unstated
  /-- 줄어드는 조세가 없거나, 명의신탁에 부수하여 생긴 사소한 것에 불과하다고 했다. -/
  | minor
  /-- 다른 목적과 아울러 조세를 회피하려는 의도도 있었다고 했다. -/
  | alsoIntended
  deriving Repr, DecidableEq

/-- 한 쟁점의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  -- 판결문이 "구 상속세법(상속세 및 증여세법)(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  -- 다른 법률(국세기본법 등)의 공포번호는 넣지 않는다.
  lawBefore : Option Nat
  -- 판결문이 "상속세법(… 법률 제n호로 개정된 것)"이라고 적은 n. 표기가 없으면 none.
  lawAs : Option Nat
  -- 명의자 이름으로 등기·등록·명의개서를 한 날. 판결문에 없으면 none.
  regDate : Option Date
  -- 판결문이 그 재산을 명의자에게 명의신탁한 날이라고 적은 날. 명의개서한 날이라는 말이 따로 없을 때 쓴다.
  -- 명의자로 등기등을 한 날은 이 날보다 빠를 수 없다.
  trustDate : Option Date
  -- 재산과 장부
  asset : Asset
  record : Record
  -- 발행회사가 주주명부·사원명부를 작성했는가. 판결문에 없으면 none.
  registerExists : Option Bool
  -- 명의자가 소유자로 적힌 주식등변동상황명세서 등을 세무서에 낸 날.
  statementFiled : Option Date
  -- 명의자의 의사
  -- some true: 명의자가 승낙했거나 실제소유자와 합의·의사소통이 있었다고 법원이 인정했다.
  -- some false: 명의자의 승낙·의사소통 없이 실제소유자가 일방적으로 했다고 법원이 인정했다.
  -- none: 어느 쪽도 인정하지 않았다(일방적이라는 주장을 증거 부족으로 배척한 경우 포함).
  consent : Option Bool
  -- 신탁
  -- 신탁재산인 사실을 등기·등록하거나 주주명부 등에 적었다.
  trustDisclosed : Bool
  -- 비거주자가 법정대리인 또는 재산관리인의 이름으로 등기등을 했다.
  nonresidentAgent : Bool
  -- 부동산등기특별조치법 제7조 제2항에 따라 명의신탁 사실을 적은 서면을 내고 한 등기다.
  specialActTrust : Bool
  -- 재산의 유래(같은 명의신탁재산에서 나온 것인지)
  origin : Origin
  -- 바탕이 된 기존(최초) 명의신탁재산에 대해 명의신탁 증여의제 증여세가 신고·납부되었거나 부과되었다.
  priorTaxed : Bool
  -- 명의개서 해태형
  -- 실제소유자가 그 재산의 소유권을 취득한 날.
  acquiredDate : Option Date
  acquiredHow : Acquisition
  -- 판결문이 "그 날까지 실제소유자 이름으로 명의개서를 하지 않았다"고 적은 날.
  unregisteredUntil : Option Date
  -- 실명전환, 반환
  -- 1997. 1. 1. 전에 명의신탁한 주식을 명의신탁자(실제소유자) 본인 이름으로 되돌린 날. 하지 않았으면 none.
  convertedToTrustor : Option Date
  returnKind : ReturnKind
  -- 명의를 돌려놓은(옮긴) 날.
  returnDate : Option Date
  -- 돌려놓기 전에 과세표준과 세액의 결정(부과처분)을 받았다.
  -- `= false`는 돌려놓은 뒤에야 결정을 받았다는 것이 판결문 구절에서 드러날 때만 인정사실로 적는다.
  assessedBeforeReturn : Bool
  -- 그 명의 회복이 확정된 사해행위취소 판결에 따른 원상회복이다(`returnDate`가 회복된 날이다).
  restoredByRescission : Bool
  -- 등기의 목적: 채권자의 채권을 담보할 목적으로 채무자 소유 재산의 명의를 채권자(여럿이면 그 대표) 앞으로 옮긴 것이다.
  securityTransfer : Bool
  -- 과세관청이 명의신탁을 처분사유로 하여 상속세 및 증여세법이 아니라 구 국제조세조정에 관한 법률 제21조 제1항
  -- (국외 증여의 증여자 납세의무)에 따라 증여세를 부과했다(처분의 내용).
  intlLevyOnTrust : Bool
  -- 판결문이 "구 국제조세조정에 관한 법률(… 법률 제n호로 개정되기 전의 것)"이라고 적은 n. 표기가 없으면 none.
  intlLawBefore : Option Nat
  -- 소유권의 명의만 옮기고, 명의자는 그 재산을 처분할 수 없으며 언제든지 명의를 돌려주기로 약정했다.
  nameOnly : Bool
  -- 명의자가 취득 대금을 어떻게 냈는가.
  funding : Funding
  -- 명의자가 그 재산을 자기 채무의 담보로 제공하거나 팔아 그 돈을 자기 채무의 상환 등에 썼다.
  usedForOwnDebts : Bool
  -- 어떤 사정 때문에 명의자 이름으로 등기했는가.
  lentBecause : LentBecause
  -- 평가적 원시 술어
  -- [평가] 신탁법에 따른 신탁이라는 법원의 판단. 대장에는 이 필드가 아니라 `w.statutoryTrust`를 적는다.
  trustOverall : Prop
  -- [평가] 신탁업법·증권투자신탁업법·간접투자자산운용업법·자본시장과 금융투자업에 관한 법률에 따른 신탁재산이다.
  financialTrust : Prop
  -- [평가] 그 재산의 실제소유자가 명의자와 다르다(명의자는 이름만 빌려준 사람이다)는 법원의 판단.
  -- 대장에는 이 필드가 아니라 `w.ownerDiffers`를 적는다.
  ownerOverall : Prop
  -- [평가] 명의신탁을 한 이유, 줄어드는 조세에 관한 법원의 판단. 이 둘에서 조세회피 목적(`World.avoidance`)을 끌어낸다.
  reason : Reason
  saving : Saving
  -- [평가] 위 두 가지로 나누어 적지 않은 판결에서 조세(증여세에 한정하지 않는다)를 회피할 목적이 있다고 한 판단.
  -- 대장에는 이 필드가 아니라 `w.avoidance`를 적는다.
  purposeOverall : Prop
  -- [평가] 증여를 숨겨 증여세를 회피할 목적이 있었다는 판단(1990. 12. 31. 개정 전 구 상속세법 사건).
  -- 대장에는 이 필드가 아니라 `w.giftTaxAvoidance`를 적는다.
  giftTaxOverall : Prop
  -- [평가] 양도인의 거부나 법령상 제한과 비슷한 부득이한 사정 때문에 명의자 이름으로 등기했다.
  similarNecessity : Prop
  -- [평가] 바탕이 된 기존(최초) 명의신탁재산이 증여의제 대상이 되어 과세될 수 있다.
  priorDeemable : Prop
  -- [평가] 기존 명의신탁재산과 시기상·성질상 단절되어 별개의 새로운 명의신탁으로 인정되는 등의 특별한 사정이 있다.
  severed : Prop
  -- [평가] 그 밖의 재산(`Asset.other`, `Record.otherLedger`)에서 그 등기등이 권리의 이전·행사의
  -- 효력발생요건 또는 대항요건으로 법률상 요구된다.
  legallyRegistrable : Prop
  -- [평가] 명의자 앞으로 된 등기등이 강행법규 위반 등으로 원인무효다.
  registrationVoid : Prop
  -- [평가] 명의자가 그 무효를 주장하는 것이 신의성실의 원칙이나 금반언의 원칙에 어긋난다.
  voidClaimBarred : Prop

/-- 신탁법에 따른 신탁이다(단순한 명의신탁이 아니다).
* 신탁법상 신탁은 위탁자가 재산권을 수탁자에게 이전하고 수탁자로 하여금 그 재산권을 관리·처분하게 하는 법률관계다(신탁법 제1조 제2항).
* [법리 simple_trust_before_1982] 소유권의 명의만이 이전되는 명의신탁은 신탁법상의 신탁이 아니다(85누891, 85누226, 87누512, 78누396).
* 명의자가 스스로 대금을 내고 취득한 재산은 위탁자에게서 이전받은 것이 아니므로 그 조문의 신탁재산이 아니다.
* 신탁은 위탁자와 수탁자 사이의 계약이나 유언으로 설정한다(신탁법 제2조). 명의자의 승낙 없이 이름을 올린 것은 그런 계약이 아니다.
* 그런 사실이 없으면 법원의 판단(`trustOverall`)을 따른다. -/
@[simp] def World.statutoryTrust (w : World) : Prop :=
  w.nameOnly = false ∧ w.funding ≠ .nomineeOwn ∧ w.consent ≠ some false ∧ w.trustOverall

/-- 실제소유자가 명의자와 다르다.
* [법리 payer_is_owner] 주식은 실제로 인수하여 그 대금을 낸 사람이 실질상의 주주다(75다410, 84다카319, 2010다22552). 그래서 명의자가 스스로
  대금을 내고 취득했으면 실제소유자와 명의자가 다르지 않다(87누512).
* [법리 loan_buyer_is_owner] 명의자가 대금을 자기 빚으로 빌려 양수했고, 그 재산을 자기 채무의 담보로 내거나 팔아 그 돈을 자기 채무를 갚는 데
  썼으면 실제소유자는 명의자다(2017두31460). 돈을 빌려준 사람이 실제소유자인 것은 아니다.
* 그런 사실이 없으면 법원의 판단(`ownerOverall`)을 따른다. 실제소유자가 명의자와 다르다는 점은 과세관청이 증명한다(2017두31460). -/
@[simp] def World.ownerDiffers (w : World) : Prop :=
  match w.funding, w.usedForOwnDebts with
  | .nomineeOwn, _ => False
  | .nomineeLoan, true => False
  | .nomineeLoan, false | .unstated, _ => w.ownerOverall

/-- 증여를 숨겨 증여세를 회피할 목적이 있다(1990. 12. 31. 개정 전 구 상속세법 사건).
[법리 avoidance_burden_old] 그런 목적이 없었다는 점(부득이한 사정)은 명의자가 주장·증명한다(88누4997, 89누657, 90누5320). 증명이 없거나 부족하면
목적이 없다고 할 수 없다. 그 밖에는 법원의 판단(`giftTaxOverall`)을 따른다. -/
@[simp] def World.giftTaxAvoidance (w : World) : Prop :=
  match w.reason with
  | .notShown => True
  | .unstated | .other => w.giftTaxOverall

/-- 조세(증여세에 한정하지 않는다)를 회피할 목적이 있다(또는 없었다는 증명이 부족해 있는 것으로 다룬다).
* [법리 avoidance_incidental] 조세회피 목적이 아닌 다른 이유에서 이루어졌음이 인정되고 부수하여 사소한 조세경감이 생기는
  것에 불과하면 조세회피 목적이 있었다고 볼 수 없다(2004두7733, 2004두13936, 2010두24104, 2014두786).
* [법리 avoidance_mixed] 다른 주된 목적과 아울러 조세회피의 의도도 있었으면 목적이 없다고 할 수 없다
  (2007두19331, 2007두17175, 2011두181, 2013두9779). 이 조세는 증여세에 한정하지 않는다([법리 avoidance_any_tax]).
* [법리 avoidance_burden] 목적이 없었다는 점은 명의자가 증명한다. 뚜렷한 다른 목적이 있었다는 증명이 없거나 부족하면 목적이 없다고
  할 수 없다(2004두11220, 2010두24968, 2013두16982). 1997년부터는 법문의 추정이기도 하다(제43조 제2항, 제41조의2 제2항,
  제45조의2 제2항).
* 판결문이 이유와 조세경감을 나누어 말하지 않으면 법원의 전체 판단(`purposeOverall`)을 그대로 따른다. -/
@[simp] def World.avoidance (w : World) : Prop :=
  match w.reason, w.saving with
  | .notShown, _ => True
  | .other, .minor => False
  | .other, .alsoIntended | .unstated, .alsoIntended => True
  | .other, .unstated | .unstated, .minor | .unstated, .unstated => w.purposeOverall

/-! ## 조문 버전

판결문에 "법률 제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 "제n호로 개정된 것" 표기나
명의자로 등기등을 한 날(증여의제일)과 부칙의 일반 적용례("이 법 시행 후 최초로 증여하는 분부터")로 버전을 고른다.
선고일은 쓰지 않는다. 공포번호는 구 상속세법과 상속세 및 증여세법을 통틀어 커지는 순서다.

| 공포번호 | 시행일 | 내용 | 확인한 곳 |
|---|---|---|---|
| 제3474호 | 1982. 1. 1. | 단순 명의신탁에도 증여의제(제32조의2) | 판결문(87누512, 84누363) |
| 제4283호 | 1991. 1. 1. | 제32조의2 제1항 단서 신설 | 판결문(94누11729, 2004두7733). 시행일은 조문으로 확인하지 못함 |
| 제5193호 | 1997. 1. 1. | 제43조(증여추정), 토지·건물 제외, 실명전환 유예 | index.tsv, versions.md |
| 제5582호 | 1999. 1. 1. | 제41조의2(증여의제), 비거주자 예외 | versions.md |
| 제6780호 | 2003. 1. 1. | 명의개서 해태 의제 신설 | versions.md, 부칙 제5조·제9조 |
| 제7010호 | 2004. 1. 1. | 제45조의2, 주식등변동상황명세서로 명의개서 판정 | index.tsv, 부칙 제10조 |
| 제13557호 | 2016. 1. 1. | 유예기간 호 삭제, 상속 취득의 추정 배제 신설 | index.tsv, 부칙 제3조·제11조 |
-/

/-- 적용 법률이 개정 `n`(시행일 `eff`)을 포함한다. -/
def Has (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.lawBefore with
  | some b => n < b
  | none =>
    (match w.lawAs with
     | some a => n ≤ a
     | none => False) ∨
    (match w.regDate with
     | some d => eff ≤ d
     | none => False)

/-- 적용 법률이 개정 `n`(시행일 `eff`) 전의 것이다. -/
def Lacks (w : World) (n : Nat) (eff : Date) : Prop :=
  match w.lawBefore with
  | some b => b ≤ n
  | none =>
    match w.regDate with
    | some d => d < eff
    | none => False

/-- 판결문의 "개정되기 전의 것" 표기가 개정 `n`을 배제하지 않는다(표기가 없으면 날짜 조건만 본다). -/
def citeHas (w : World) (n : Nat) : Prop :=
  match w.lawBefore with
  | some b => n < b
  | none => True

/-! ## 본문 요건: 제45조의2 제1항 본문 (제41조의2 제1항, 제43조 제1항, 구 상속세법 제32조의2 제1항) -/

/-- 권리의 이전이나 그 행사에 등기등을 요하는 재산이다.
* 토지·건물은 제5193호(1997. 1. 1. 시행) 제43조 제1항부터 제외한다. 그 전 구 상속세법 제32조의2는 부동산을 포함한다.
* [법리 target_legal_registry] 등기등이 효력발생요건 또는 대항요건으로 법률상 요구되는 재산(부동산, 자동차, 선박, 중기, 주권, 사채권 등)만
  가리키고, 계약으로 장부에 적기로 한 채권은 포함하지 않는다(86누341, 87누118). [법리 golf_membership] 골프회원권(86누341)과
  [법리 presale_right] 아파트 분양권·당첨권(87누118, 88누2755)은 그런 재산이 아니다. 골프회원권의 회원명부 등재에 규정을 적용한
  86누486은 대상 재산인지를 따지지 않았다. 기명주식은 명의개서를 요하는
  재산이고, 주권이 발행되지 않았어도 같다([법리 uncertificated_share] 87누500, 2003두5723).
  기명식 전환사채도 명의개서를 요하는 재산이다([법리 bond_registrable] 2016두1165, 87누118). -/
def Target (w : World) : Prop :=
  match w.asset with
  | .share | .bond | .registeredGoods => True
  | .land | .building => Lacks w 5193 19970101
  | .golfMembership | .presaleRight | .contractualClaim | .deposit => False
  | .other => w.legallyRegistrable

/-- 제45조의2 제4항 전단(제7010호 신설 당시 제3항): 주주명부·사원명부가 작성되지 않은 경우에는 세무서에 낸
주식등변동상황명세서 등으로 명의개서 여부를 판정한다.
* 제7010호 부칙 제10조: 2004. 1. 1. 이후 그 서류를 제출하는 분부터 적용한다.
* [법리 statement_only_without_register] 주주명부가 작성되어 있으면 명세서 기재만으로는 과세할 수 없다(2011두11099).
* [법리] 이때 증여의제일은 명세서 제출일이다(2018두36172). -/
def StatementCounts (w : World) : Prop :=
  citeHas w 7010 ∧ w.registerExists = some false ∧
    (match w.statementFiled with
     | some d => 20040101 ≤ d
     | none => False)

/-- 명의자로 등기등을 했다.
* [법리 share_register] 주식은 주주명부(실질주주명부 포함)에 명의개서가 되어야 하고, 증권회사 고객계좌부·예탁자계좌부
  기재만으로는 명의개서가 아니다(91누3833, 2005두10200).
* 조문은 "그 명의자로 등기등을 한 날"에 증여한 것으로 본다. 명의를 빌려 매수했어도 명의자 앞으로 등기를 하지 않았으면
  적용할 수 없다(87누1052).
* [법리] 계약상 장부 기재는 등기등이 아니다(86누341, 88누2755).
* [법리 reuse_existing_register] 명의수탁자 앞으로 새로 명의개서를 하지 않았어도, 실제소유자가 명의자와 명의신탁 합의를 해 종전에 그
  명의자 앞으로 된 명의개서를 그대로 쓰기로 했으면 새로운 명의신탁관계가 성립한다(2020두53378).
  [법리 agreement_required] 합의가 인정되지 않으면 종전 명의가 남아 있다는 것만으로는 타인 명의 등기형이 아니다
  (2014두43653, 2020두53378). 합의가 있었다는 점은 과세관청이 증명한다(2017두31460). -/
def Recorded (w : World) : Prop :=
  match w.record with
  | .shareRegister | .bondRegister | .landRegistry | .goodsRegistry => True
  | .changeStatement => StatementCounts w
  | .otherLedger => w.legallyRegistrable
  | .stale => w.consent = some true
  | .brokerAccount | .contractualList | .none => False

/-- 타인의 명의로 등기등을 한 경우의 본문 요건(제45조의2 제1항 본문, 제41조의2 제1항 본문, 제43조 제1항 본문, 구 상속세법
제32조의2 제1항 본문에서 명의개서 해태 괄호를 뺀 부분).
대상 재산이고, 실제소유자와 명의자가 다르고, 그 명의자로 등기등을 했다.
[법리 simple_trust_after_1982] 구 상속세법 제32조의2가 단순한 명의신탁에도 적용된 것은 제3474호(1982. 1. 1. 시행)부터다
(84누363, 86누290, 87누193, 88누1033). -/
def NameLent (w : World) : Prop :=
  Has w 3474 19820101 ∧ Target w ∧ Recorded w ∧ w.ownerDiffers

/-- 명의개서 해태 기한(소유권취득일이 속하는 해의 다음 해 말일).
제6780호 부칙 제9조: 2003. 1. 1. 전에 취득하고 그날 현재 명의개서를 하지 않은 것은 2003. 1. 1.에 취득한 것으로 본다. -/
def NeglectDeadline (a : Date) : Date :=
  if a < 20030101 then 20041231 else (a / 10000 + 1) * 10000 + 1231

/-- 명의개서 해태 규정이 그 취득 원인에 적용된다.
[법리 neglect_inheritance] 이 규정은 명의개서를 할 특별한 의무가 명확하게 인정되는 경우에만 적용되고(2020두53378),
명의수탁자 앞으로 명의개서가 된 주식을 명의신탁자의 상속인이 상속으로 취득한 경우에는 적용되지 않는다
(2014두43653, 제7010호 개정 전 법 사건).
제13557호(2016. 1. 1. 시행)는 상속으로 취득한 경우의 추정 배제를 따로 두었으므로(제3항 단서 제2호) 그 뒤에는
조문 문언대로 둔다. 제13557호 부칙 제2조·제3조 제1항에 따라 2016. 1. 1. 이후 증여로 의제되는 것, 곧 취득일이
2014. 1. 1. 이후인 것부터 새 조문으로 본다. 이 경계를 말한 판결은 없다(조문에서 계산한 것이다). -/
def NeglectCovers (w : World) : Prop :=
  match w.acquiredHow with
  | .inheritance =>
    (match w.lawBefore with
     | some b => 13557 < b
     | none =>
       match w.acquiredDate with
       | some a => 20140101 ≤ a
       | none => False)
  | .purchase | .other => True

/-- 명의개서 해태형의 본문 요건(제1항 본문 괄호, 제6780호 신설).
명의개서를 요하는 재산을 취득하고 다음 해 말일까지 실제소유자 이름으로 명의개서를 하지 않았다.
제6780호 부칙 제5조·제9조에 따라 의제일은 가장 빨라도 2005. 1. 1.이다. -/
def Neglect (w : World) : Prop :=
  citeHas w 6780 ∧ (w.asset = .share ∨ w.asset = .bond) ∧ w.record = .stale ∧ w.ownerDiffers ∧
    NeglectCovers w ∧
    ∃ a u, w.acquiredDate = some a ∧ w.unregisteredUntil = some u ∧ NeglectDeadline a ≤ u

/-- 제3474호 개정 전 구 상속세법 제32조의2: 신탁법에 따른 신탁재산인 사실을 등기·등록하거나 주주명부 등에 적지
않으면 그 신탁재산을 수탁자에게 증여한 것으로 본다. [법리 simple_trust_before_1982] 단순한 명의신탁은 신탁법상 신탁이 아니어서
적용되지 않는다(87누512, 85누363이 인용한 조문과 해석). 신탁법상 신탁인지는 `World.statutoryTrust`가 정한다.
판결문이 인용한 문언에 "실질소유자와 명의자가 다른 경우"는 없으므로 `ownerDiffers`는 요건으로 두지 않는다. -/
def OldTrust (w : World) : Prop :=
  Lacks w 3474 19820101 ∧ w.statutoryTrust ∧ w.trustDisclosed = false

/-- 증여의제의 본문 요건을 갖췄다. 단서와 법리상 배제 사유는 여기에 넣지 않는다. -/
def Deemed (w : World) : Prop :=
  NameLent w ∨ Neglect w ∨ OldTrust w

/-! ## 단서: 제45조의2 제1항 각 호 -/

/-- 제1호: 조세회피 목적 없이 타인의 명의로 등기등을 했다(명의개서를 하지 않았다).
* 제4283호(1991. 1. 1. 시행) 단서부터 조문에 있다. [법리] 단서의 조세는 증여세에 한정하지 않는다
  (94누11729, 2004두7733, 2003두4300, 2007두17175). [법리 avoidance_no_decree] 구 상속세법 제32조의2 제1항 단서는 "대통령령이
  정하는 때"라고 했으나, 대통령령에 정함이 없어도 목적이 없으면 증여로 보지 않는다(94누11729는 부동산, 2004두7733은 주식).
* 제3474호~제4283호 전: 조문에 단서가 없다. [법리] 증여를 숨겨 증여세를 회피할 목적이 없으면 적용하지 않는다
  (2004두7733, 90누3942, 90누4143, 91누6429). 조세회피를 꾀할 목적이 아니었음이 증명되면 적용하지 않는다
  (88누4997, 89누8224).
* 추정과 증명책임: 목적이 없었다는 점은 명의자가 증명한다. 1997년부터는 법문의 추정(제43조 제2항, 제41조의2 제2항,
  제45조의2 제2항·제3항)이고, 그 전에는 판례의 증명책임이다(2004두7733, 2004두11220, 88누4997, 89누8224). 그래서 단서는
  목적 없음이 인정될 때만(`¬ avoidance`) 적용된다. 목적을 판단하는 기준은 `World.avoidance`와 `World.giftTaxAvoidance`에 있다. -/
def NoAvoidance (w : World) : Prop :=
  (Has w 4283 19910101 ∧ ¬ w.avoidance) ∨
  (Has w 3474 19820101 ∧ Lacks w 4283 19910101 ∧ (¬ w.giftTaxAvoidance ∨ ¬ w.avoidance))

/-- [법리 forced_circumstance] 제3474호~제4283호 전의 구 상속세법 사건: 실질소유자와 명의자가 달라진 것이 양도인이 실질소유자에게 등기이전을
거부하거나, 법령 때문에 실질소유자 이름으로 등기할 수 없거나, 이와 비슷한 부득이한 사정 때문이면 증여한 것으로 보지 않는다
(90누4143, 89누657, 90누5320, 90누2321, 91누6429. 88누5464도 같은 뜻이다). 목적이 없다는 판단을 따로 받지 않는다.
그 사정은 명의자가 증명한다(88누4997, 90누5320). 88누4997은 양도인의 거부가 있어도 그를 이용해 조세회피를 꾀한 것인지 더 심리하라고 했다.
그래서 법원이 "그 사정 때문에" 명의를 달리했다고 인정한 경우에만 쓴다. -/
def ForcedName (w : World) : Prop :=
  Has w 3474 19820101 ∧ Lacks w 4283 19910101 ∧
    (w.lentBecause = .transferorRefused ∨ w.lentBecause = .legalBar ∨ w.similarNecessity)

/-- 법령이 정한 단서에 해당한다(단서가 없던 때의 구 상속세법 사건에서는 판례가 인정한 예외를 함께 본다).
* 제1호: `NoAvoidance`. 구 상속세법 사건의 부득이한 사정은 `ForcedName`.
* 제3호(제43조 제4항, 제41조의2 제4항): 신탁업법·증권투자신탁업법(뒤에 간접투자자산운용업법, 자본시장과
  금융투자업에 관한 법률)에 따른 신탁재산인 사실의 등기등을 한 경우(제5193호부터). 그 법률에 따른 신탁재산인지는
  평가적 원시 술어(`World.financialTrust`)로 받는다.
* 제4호(제41조의2 제4항 후단): 비거주자가 법정대리인·재산관리인 명의로 등기등을 한 경우(제5582호부터).
* 구 상속세법 제32조의2 제1항 단서(제4283호~제5193호 전): 부동산등기특별조치법 제7조 제2항에 따른 명의신탁
  (94누11729가 인용한 조문).
유예기간 실명전환(구 제2호)은 단서의 단서를 조문으로 확인하지 못해 여기에 넣지 않고 `Converted`로 따로 둔다. -/
def Excepted (w : World) : Prop :=
  NoAvoidance w ∨
  (Has w 5193 19970101 ∧ w.financialTrust ∧ w.trustDisclosed = true) ∨
  (Has w 5582 19990101 ∧ w.nonresidentAgent = true) ∨
  (Has w 4283 19910101 ∧ Lacks w 5193 19970101 ∧ (w.asset = .land ∨ w.asset = .building) ∧
    w.specialActTrust = true) ∨
  ForcedName w

/-- 구 제2호 본문(제43조 제1항 제2호, 제41조의2 제1항 제2호, 제13557호로 삭제): 1997. 1. 1. 전에 타인 명의로
명의개서된 주식등을 1998. 12. 31.까지 실제소유자 명의로 전환했다.
[법리] 실제소유자 명의로 전환한다는 것은 명의신탁자 본인에게 명의를 돌려주는 것이고, 제3자에게 매도해 이전하는
것은 포함하지 않는다(2003두4300). 그래서 `convertedToTrustor`만 본다.
단서(주주의 특수관계인 명의로 전환하는 경우 등의 제외)는 옮기지 않았다. -/
def Converted (w : World) : Prop :=
  w.asset = .share ∧
    (match w.regDate with
     | some d => d < 19970101
     | none => False) ∧
    (match w.convertedToTrustor with
     | some c => 19970101 ≤ c ∧ c ≤ 19981231
     | none => False)

/-! ## 법리상 적용 배제 사유 -/

/-- [법리 unilateral] 명의자의 승낙이나 실제소유자와의 합의·의사소통 없이 실제소유자가 일방적으로 명의자 이름으로 등기등을 한
경우에는 적용하지 않는다(84누748, 87누512, 85누363, 86누82, 91누1943, 95누13531). [법리 unilateral_burden] 일방적으로 했다는 점은
이를 주장하는 명의자가 증명한다(86누290, 87누1052, 88누27, 90누5023, 2007두15780). 이 법리를 말한 판결은 모두 1982년 시행법에 관한 것이다. 그 전
구법에서는 승낙 없는 등재가 신탁법상 신탁이 아니어서 적용되지 않는다(`World.statutoryTrust`). 그래서 합의는 본문 요건에 넣지 않고 배제 사유로 둔다. -/
def Unilateral (w : World) : Prop :=
  w.consent = some false

/-- 바탕이 된 기존 명의신탁재산이 증여의제 대상이 되어 과세되었거나 과세될 수 있다. -/
def PriorCovered (w : World) : Prop :=
  w.priorTaxed = true ∨ w.priorDeemable

/-- [법리] 같은 명의신탁재산에서 나온 재산에 다시 증여의제 규정을 적용하지 않는다.
* [법리 bonus_issue] 자본준비금·재평가적립금 자본전입에 따른 무상주(2004두11220, 2006두20600, 2007두8652).
* [법리 bonus_issue_earnings] 이익잉여금 자본전입에 따른 무상주(2009두21352).
* [법리 reacquired_with_proceeds] 최초 명의신탁 주식의 매도대금으로 취득해 같은 사람 이름으로 명의개서한 주식(2011두10232, 2012두5848, 2014두2331).
* [법리 merger_exchange_conversion] 합병신주(2016두30644), 포괄적 교환으로 받은 신주(2012두27787), 전환사채를 전환한
  주식(2016두1165).
* 기존 주식 담보 대출금으로 취득했으나 명의개서 전에 기존 주식 매도대금으로 대출금을 갚은 경우(2018두37755).
* [법리 retained_not_again] 이미 증여의제 대상이 된 명의신탁 주식이 그대로 남아 있는 경우(2019두36971).
* [법리 neglect_scope] 명의신탁 증여의제로 과세되었거나 과세될 수 있는 주식에는 명의개서 해태 규정을 다시 적용하지 않는다
  (2020두53378). "명의신탁 합의가 존재하는 등 명의신탁 증여의제 규정의 과세요건이 충족"된 주식이 그것이므로(s21), 종전 명의가
  남은 같은 주식이 `NameLent`의 요건을 갖추면 된다.
무상주 밖의 경우는 최초 명의신탁재산이 증여의제 대상이 되어 과세되었거나 과세될 수 있어야 한다.
판결들이 "특별한 사정이 없는 한"이라고 유보한 유형(무상주, 매도대금 재취득, 합병신주, 교환 신주, 전환 주식, 대출금 변제)에는
그 사정(`World.severed`)이 없을 것을 넣었다. 그래서 이 유형의 증명은 `¬ w.severed → Repeated w`를 목표로 한다. -/
def Repeated (w : World) : Prop :=
  (match w.origin with
   | .bonusIssue => ¬ w.severed
   | .saleProceeds | .merger | .shareExchange | .bondConversion | .loanRepaidBeforeEntry =>
     PriorCovered w ∧ ¬ w.severed
   | .retained => PriorCovered w
   | .unspecified | .initial | .paidInIncrease | .boughtBeforeSale | .pledgedLoan => False) ∨
  (w.record = .stale ∧ (PriorCovered w ∨ NameLent w))

/-- [법리] 별개의 새로운 명의신탁이다.
* 처음의 명의신탁.
* [법리 new_trust] 유상증자로 명의자 이름으로 인수한 신주(2004두11220, 2010두24968, 2007두8652, 2011두181).
* [법리 separate_purchase] 기존 명의신탁 주식을 팔기 전에 다른 증권계좌를 통해 매수한 주식(2014두2331).
* [법리 pledged_loan_new_trust] 기존 명의신탁 주식을 담보로 빌린 돈으로 취득한 주식(2018두37755). 명의개서 전에 기존 주식의 매도대금으로
  그 대출금을 갚은 것은 `Repeated`에서 다룬다.
* 같은 재산에서 나왔더라도 시기상·성질상 단절된 특별한 사정이 있는 경우(2011두10232). -/
def NewTrust (w : World) : Prop :=
  w.origin = .initial ∨ w.origin = .paidInIncrease ∨ w.origin = .pledgedLoan ∨ w.severed ∨
    w.origin = .boughtBeforeSale

/-- 날짜에 석 달을 더한다(`YYYYMMDD`). -/
def plus3Months (d : Date) : Date :=
  if d / 100 % 100 ≤ 9 then d + 300 else d + 10000 - 900

/-- 상속세 및 증여세법 제31조 제4항(현행 제4조 제4항): 증여받은 재산(금전 제외)을 증여세 과세표준 신고기한 안에
반환하면 처음부터 증여가 없었던 것으로 본다.
[법리 return_within_period] 증여로 의제된 명의신탁재산의 명의신탁을 해지하고 반환하는 경우에도 적용되고, 명의신탁자의
지시로 제3자 명의로 옮기는 경우도 같다(2011두8765).
[법리 proceeds_not_return] 처분대금을 돌려주는 것은 증여받은 재산의 반환이 아니다(2005두10200).
기간은 증여의제일(명의자로 등기등을 한 날)부터 센다. 판결문에 명의신탁한 날만 있으면 그날부터 센다. 등기등은 명의신탁보다
앞설 수 없으므로 명의신탁한 날부터 석 달 안이면 증여의제일부터도 석 달 안이다.
신고기한 규정(제68조)의 개정 이력을 확인하지 못해, 어느 버전에서나 기한 안인 "증여의제일부터 석 달 안"만 옮겼다
(충분조건). 구 상속세법 제29조의2 제4항은 뜻이 달라(87누193) 제5193호부터만 적용한다.
반환하기 전에 과세표준과 세액의 결정을 받은 경우는 제외한다(제31조 제4항 단서, 현행 제4조 제4항 괄호). -/
def Returned (w : World) : Prop :=
  Has w 5193 19970101 ∧ (w.returnKind = .assetToTrustor ∨ w.returnKind = .assetToThirdParty) ∧
    w.assessedBeforeReturn = false ∧
    ∃ g r, (w.regDate = some g ∨ w.trustDate = some g) ∧ w.returnDate = some r ∧ g ≤ r ∧ r ≤ plus3Months g

/-- [법리 old_return_keeps] 구 상속세법 제29조의2 제4항("증여를 받은 자가 증여받은 재산(금전을 제외한다)을 1년이내에 증여자에게 반환 또는
다시 증여한 때에는 이를 증여로 보지 아니한다")은 그 반환에 거듭 증여세를 물리지 않는다는 뜻이고 당초의 증여세를 면제하는 뜻이 아니다
(86누133, 87누193, 87누607). 그래서 명의신탁한 재산의 명의를 1년 안에 돌려놓았어도 증여의제는 그대로다.
1993. 12. 31. 제4662호가 이 항을 신고기한 안의 반환에 관한 규정으로 바꿨다(97누1884). 판결들이 다룬 시기에 맞춰 제4283호 전의 사건에만 쓴다. -/
def OldReturnKeeps (w : World) : Prop :=
  Lacks w 4283 19910101 ∧ w.returnKind = .assetToTrustor ∧
    ∃ g r, w.regDate = some g ∧ w.returnDate = some r ∧ g ≤ r ∧ r ≤ g + 10000

/-- [법리 void_registration_old] 원인무효 등기의 배제: 실질소유자 아닌 제3자 명의로 된 등기가 원인무효이면 구 상속세법 제32조의2를 적용할 수
없다(85누313, 89누8224). 명의자의 무효 주장이 신의칙·금반언에 어긋나면 그렇지 않다(89누8224).
이 법리는 제4283호(1991. 1. 1. 시행)로 개정되기 전의 법에 관한 것이고, 그 뒤의 법에서는 등기등이 강행법규 위반 등으로
무효라는 이유만으로 본문의 적용이 배제되지 않는다(2007두17175 s14·s15). -/
def VoidExcluded (w : World) : Prop :=
  Lacks w 4283 19910101 ∧ w.registrationVoid ∧ ¬ w.voidClaimBarred

/-- [법리 security_transfer] 담보 목적 등기의 배제: 채권자들의 채권을 담보할 목적으로 채무자 소유 부동산의 소유명의가 채권자(대표) 앞으로
이전된 것이면 채권자들은 소유권이 아니라 담보권을 가질 뿐이어서 증여의제 규정이 적용되지 않는다(85누934 s13~s15, 이를 따른 86누517.
두 판결은 같은 건물에 관한 것이다).
부동산에 관한 판결이므로 토지·건물에만 쓴다. 담보 목적이 있었는지 다투어지면 사실인정이 먼저다(90누530). -/
def SecurityOnly (w : World) : Prop :=
  (w.asset = .land ∨ w.asset = .building) ∧ w.securityTransfer = true

/-- [법리 intl_act_scope] 구 국제조세조정에 관한 법률 제21조(국외 증여에 대한 증여세 과세특례)로는 명의신탁에 증여세를 부과할 수 없다.
같은 조 제3항이 준용하는 상속세 및 증여세법 조문(제2조, 제47조, 제53조, 제56조~제58조, 제68조, 제69조 제2항, 제70조~제72조,
제76조, 제78조, 제81조)에 명의신탁 증여의제 조문(제43조, 제41조의2, 제45조의2)이 없다(1996. 12. 30. 개정부터 2010. 1. 1. 법률
제9914호 개정 전까지의 조문. 그 전 구 상속세법 준용 목록에도 제32조의2가 없다). 2018두35025 s15~s17이 같은 뜻이다.
제9914호 이후의 조문은 여기서 다루지 않는다. -/
def IntlNotCovered (w : World) : Prop :=
  w.intlLevyOnTrust = true ∧ ∃ n, w.intlLawBefore = some n ∧ n ≤ 9914

/-- [법리 rescission_no_retroactivity] 사해행위취소 판결에 따른 명의 회복: 사해행위취소 판결에는 소급효가 없으므로(2012두8151, 2014두46485),
명의신탁에 따른 등기등이 이루어지고 그에 대한 증여세 부과처분이 있은 뒤 그 판결로 명의가 실제소유자 앞으로
원상회복되었다고 하여 증여의제의 적용이 배제되지 않는다(2012두8151 s10). -/
def RescissionKeeps (w : World) : Prop :=
  w.restoredByRescission = true ∧ w.assessedBeforeReturn = true

/-! ## 규칙에 관한 일반 정리 -/

/-- 제4283호 이후의 법이 적용되면 원인무효라는 이유로 배제되지 않는다(2007두17175). -/
theorem not_voidExcluded_of_new_law (w : World) (h : ¬ Lacks w 4283 19910101) : ¬ VoidExcluded w :=
  fun v => h v.1

/-- 부과처분이 명의 회복보다 앞섰으면 제31조 제4항의 반환이 아니다. -/
theorem not_returned_of_assessed (w : World) (h : w.assessedBeforeReturn = true) : ¬ Returned w := by
  intro r
  have := r.2.2.1
  simp [h] at this

/-- 처분대금을 돌려준 것은 제31조 제4항의 반환이 아니다(2005두10200). -/
theorem not_returned_of_proceeds (w : World) (h : w.returnKind = .proceeds) : ¬ Returned w := by
  intro r
  have := r.2.1
  simp [h] at this

/-- 타인 명의 등기형의 본문 요건을 갖추면 증여의제 본문에 해당한다. -/
theorem deemed_of_nameLent (w : World) (h : NameLent w) : Deemed w := Or.inl h

/-- 명의개서 해태형의 본문 요건을 갖추면 증여의제 본문에 해당한다. -/
theorem deemed_of_neglect (w : World) (h : Neglect w) : Deemed w := Or.inr (Or.inl h)

/-- 실제소유자와 명의자가 같고 1982년 전 법 사건이 아니면 어느 유형에도 해당하지 않는다. -/
theorem not_deemed_of_same_owner (w : World) (h : ¬ w.ownerDiffers) (ho : ¬ Lacks w 3474 19820101) :
    ¬ Deemed w := by
  intro d
  rcases d with d | d | d
  · exact h d.2.2.2
  · exact h d.2.2.2.1
  · exact ho d.1

/-- 신탁법에 따른 신탁이 아니면 1982년 전 구법의 증여의제에 해당하지 않는다(87누512, 85누363). -/
theorem not_oldTrust_of_not_statutory (w : World) (h : ¬ w.statutoryTrust) : ¬ OldTrust w :=
  fun d => h d.2.1

/-- 명의자로 등기등을 하지 않았고, 종전 명의가 남은 경우도 아니고, 1982년 전 법 사건도 아니면 해당하지 않는다. -/
theorem not_deemed_of_not_recorded (w : World) (hr : ¬ Recorded w) (hs : w.record ≠ .stale)
    (ho : ¬ Lacks w 3474 19820101) : ¬ Deemed w := by
  intro d
  rcases d with d | d | d
  · exact hr d.2.2.1
  · exact hs d.2.2.1
  · exact ho d.1

/-- 대상 재산이 아니고(주식·사채도 아니다) 1982년 전 법 사건도 아니면 해당하지 않는다. -/
theorem not_deemed_of_not_target (w : World) (ht : ¬ Target w) (ho : ¬ Lacks w 3474 19820101) :
    ¬ Deemed w := by
  intro d
  rcases d with d | d | d
  · exact ht d.2.1
  · apply ht
    rcases d.2.1 with h | h <;> simp [Target, h]
  · exact ho d.1

/-- 조세회피 목적이 없으면(제4283호 이후) 단서 제1호에 해당한다. -/
theorem excepted_of_no_avoidance (w : World) (hv : Has w 4283 19910101) (h : ¬ w.avoidance) :
    Excepted w := Or.inl (Or.inl ⟨hv, h⟩)

/-- 조세회피 목적이 있으면(제4283호 이후) 단서 제1호에 해당하지 않는다. -/
theorem not_noAvoidance_of_avoidance (w : World) (hv : ¬ Lacks w 4283 19910101) (h : w.avoidance) :
    ¬ NoAvoidance w := by
  intro n
  rcases n with n | n
  · exact n.2 h
  · exact hv n.2.1

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  lawAs := none
  regDate := none
  trustDate := none
  asset := .share
  record := .none
  registerExists := none
  statementFiled := none
  consent := none
  trustDisclosed := false
  nonresidentAgent := false
  specialActTrust := false
  origin := .unspecified
  priorTaxed := false
  acquiredDate := none
  acquiredHow := .other
  unregisteredUntil := none
  convertedToTrustor := none
  returnKind := .none
  returnDate := none
  assessedBeforeReturn := false
  restoredByRescission := false
  securityTransfer := false
  intlLevyOnTrust := false
  intlLawBefore := none
  registrationVoid := False
  voidClaimBarred := False
  nameOnly := false
  funding := .unstated
  usedForOwnDebts := false
  lentBecause := .unstated
  trustOverall := False
  financialTrust := False
  ownerOverall := False
  reason := .unstated
  saving := .unstated
  purposeOverall := False
  giftTaxOverall := False
  similarNecessity := False
  priorDeemable := False
  severed := False
  legallyRegistrable := False

end VJK.Gift.NomineeTrust
