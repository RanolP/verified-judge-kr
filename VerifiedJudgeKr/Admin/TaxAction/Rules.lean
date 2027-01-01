import VerifiedJudgeKr.Basic

/-!
# 조세소송의 대상 (행정소송법 제2조 제1항 제1호, 제19조): 명제 규칙

조문 원문은 싣지 않는다. 참조는 `docs/adm19/rules.json`의 `statutes`, 설계 이유는 `docs/adm19/rules_notes.md`.

* `World`의 값 필드는 판결문의 인정사실 구절이 직접 말하는 것만 담는다(누가 무엇을 언제 했는가, 금액, 통지 여부).
  "처분이다", "흡수된다", "별개 처분이다"는 필드가 아니다.
* 평가적 원시 술어(`Prop` 필드)는 `ownDefect` 하나다.
* `Reviewable w`: 다투는 행위를 대상이 되게 하는 근거(본문). `Barred w`: 대상이 될 수 없게 하는 근거.
  "그런 근거가 없다"는 전제로 받지 않으므로 둘은 따로 둔다.
* 감액·증액이 섞여 청구의 일부만 문제되는 쟁점은 어느 부분인지를 말하는 별도 술어를 목표로 쓴다.
* `[법리]`는 판결이 일반 법리로 적은 것이다. 출처는 `rules.json`의 `doctrines`.

별도 namespace(`Ledger`)를 쓰는 것은 옛 `VerifiedJudgeKr/Admin/TaxAction.lean`의 `Act`·`Basis`와 겹치지 않기 위해서다.
-/

namespace VJK.Admin.TaxAction.Ledger

/-! ## 원자 사실의 어휘 -/

/-- 세액에 관한 두 결정 가운데 어느 것인가. `first`가 먼저 있은 신고·결정, `second`가 뒤의 경정·부과다. -/
inductive Which
  | first
  | second
  deriving Repr, DecidableEq

/-- 원고가 다투는 행위의 겉모습(문서·행위의 이름과 내용). -/
inductive Act
  /-- 세액을 정하거나 그 납부를 고지하는 결정(부과처분, 징수처분, 예정결정, 경정). -/
  | determination (which : Which)
  /-- 신청·청구를 받아들이지 않는다는 회신. -/
  | refusalReply
  /-- 국세환급금 결정·환급거부결정. -/
  | refundDecision
  /-- 원천징수의무자인 법인에 대한 소득금액변동통지. -/
  | incomeNotice
  /-- 세무조사결정. -/
  | auditDecision
  /-- 결손처분의 취소. -/
  | writeoffCancel
  /-- 공매통지. -/
  | auctionNotice
  /-- 가산금·중가산금의 납부독촉. -/
  | surchargeDemand
  /-- 덤핑방지관세의 물품·공급자·세율을 정한 부령. -/
  | dutyRateRule
  /-- 행정심판의 재결. -/
  | ruling
  deriving Repr, DecidableEq

/-- 원고가 낸 신청·청구의 종류(서면의 제목·수신처·내용). -/
inductive Request
  /-- 경정청구·감액수정신청. -/
  | correctionClaim
  /-- 환급을 구하는 과세표준수정신고. -/
  | refundAmendedReturn
  /-- 압류해제신청. -/
  | seizureRelease
  /-- 공매대금 배분신청. -/
  | distribution
  /-- 국세청장에 대한 심사청구. -/
  | examination
  deriving Repr, DecidableEq

/-- 경정청구가 근거로 내세운 것. -/
inductive ClaimBasis
  /-- 조리상의 경정청구권에 기초했다. -/
  | reasonOnly
  /-- 해당 세법이 그런 신청을 정하고 있지 않다. -/
  | notProvided
  deriving Repr, DecidableEq

/-- 다투는 세금의 세목(사실). -/
inductive Tax
  | vat
  | corporate
  | inheritance
  | transferIncome
  deriving Repr, DecidableEq

/-- 납세의무자의 신고로 세액이 확정되는 국세인가(구 국세기본법 시행령 제10조의2 제1호의 법인세·부가가치세 등). 상속세·양도소득세는
여기에 없다(양도소득세는 2000. 1. 1. 뒤 신고로 확정되지만, 그때의 규칙은 여기서 쓰지 않는다). -/
def Tax.byReturn : Tax → Bool
  | .vat | .corporate => true
  | .inheritance | .transferIncome => false

/-- 뒤의 결정의 형식. -/
inductive Form
  /-- 경정결정(세액을 고쳐 정하는 결정). -/
  | correction
  /-- 감액한 세액을 적은 납세고지서의 재발급. -/
  | reissue
  deriving Repr, DecidableEq

/-- 세액에 관한 결정 하나. -/
structure Det where
  date : Option Nat := none
  /-- 그 결정이 적은 세액. -/
  amount : Option Nat := none
  /-- 납세고지서 등으로 납세자에게 통지했는가. -/
  noticed : Option Bool := none
  /-- 과세대상의 식별번호(양도 물건, 지분 부분 등). -/
  objects : List Nat := []
  /-- 귀속 과세연도. -/
  year : Option Nat := none
  deriving Repr, DecidableEq

structure World where
  act : Option Act := none
  -- 다투는 세금의 세목.
  tax : Option Tax := none
  first : Det := {}
  second : Det := {}
  -- 먼저 결정이 예정결정이다.
  firstProvisional : Option Bool := none
  -- 뒤의 결정이 먼저 결정의 세액을 늘렸다("증액결정", "증액경정").
  secondRaises : Option Bool := none
  -- 뒤의 결정이 세액을 줄였다.
  secondLowers : Option Bool := none
  secondForm : Option Form := none
  -- 뒤의 납세고지서가 추가분으로 적은 세액.
  secondAddition : Option Nat := none
  -- 두 결정 사이의 내부 결정이 납세고지서로 통지되었는가.
  middleNoticed : Option Bool := none
  -- 원천징수분 징수처분들이다.
  withholdingCollection : Option Bool := none
  -- 납세자가 불복절차에서 먼저 결정을 다투는 중이었다.
  disputePending : Option Bool := none
  -- 감액이 납세자의 불복 주장을 받아들인 것이다.
  acceptsClaim : Option Bool := none
  -- 과세관청이 직권으로 취소한 세액.
  cancelledByOffice : Option Nat := none
  -- 원고의 청구가 그 직권취소된 세액 부분을 포함한다.
  claimsCancelled : Option Bool := none
  -- 뒤의 결정 안에서 함께 이루어진 증액분과 감액분.
  itemIncrease : Option Nat := none
  itemDecrease : Option Nat := none
  -- 원고가 취소를 구하는 금액.
  claimed : Option Nat := none
  -- 앞선 증액경정에 대해 불복기간 안에 전심절차를 거치지 않았다.
  priorUnappealed : Option Bool := none
  -- 감액경정결정 가운데 일부 증액된 부분만 떼어 다툰다.
  onlyRaisedItem : Option Bool := none
  -- 납세고지서에 적힌 총세액과, 납세의무자별 세액 명세서가 붙었는지.
  noticeTotal : Option Nat := none
  shareSchedule : Option Bool := none
  -- 그 명세서에 적힌 원고 한 사람의 세액.
  noticeShare : Option Nat := none
  request : Option Request := none
  claimBasis : Option ClaimBasis := none
  -- 서면에 감액경정을 청구한다는 취지가 적혀 있는가.
  asksReduction : Option Bool := none
  -- 그 신청·청구를 받아들이지 않았다.
  refused : Option Bool := none
  -- 앞서 거절당한 뒤 낸 새 신청이거나 첫 신청이다.
  newApplication : Option Bool := none
  -- 신청인이 압류재산의 소유권(합유 포함)을 주장한다.
  claimsOwnership : Option Bool := none
  -- 신청인이 압류재산의 담보권자다.
  securedCreditor : Option Bool := none
  -- 수정신고기간 안의 신고다.
  withinAmendPeriod : Option Bool := none
  -- 취소된 결손처분들의 처분일.
  writeoffDates : List Nat := []
  -- 원고가 덤핑물품의 수출자(수입 화주가 아님)다.
  plaintiffExporter : Option Bool := none
  -- [평가] 재결 자체에 고유한 위법이 있다.
  ownDefect : Prop := False
  -- [평가] 다투는 법령이 덤핑물품의 수출·수입행위를 규제하거나 수출자와 수입자 사이의 법률관계를 규율한다.
  regulatesTrade : Prop := False

def World.base : World := {}

/-! ## 증액·감액의 관계 -/

/-- 뒤의 결정이 먼저 결정을 포함해 세액을 늘린 증액경정이다. -/
inductive Raises (w : World) : Prop where
  /-- 세액을 늘려 다시 결정했다. -/
  | stated (h : w.secondRaises = some true)
  /-- [법리 whole_year] 예정결정의 과세대상을 포함한 같은 과세연도 전체에 대한 부과는 증액경정이다(86누617, 2000두10083). -/
  | wholeYear (y : Nat) (hp : w.firstProvisional = some true)
      (h1 : w.first.year = some y) (h2 : w.second.year = some y) (hn : w.first.objects ≠ [])
      (hc : ∀ o ∈ w.first.objects, o ∈ w.second.objects)
  /-- [법리 addition_slip] 차액만 고지해도 증액경정이다(2010두4599, 97누16329). [법리 slip_meaning] 고지는 고지서의 객관적
  의미대로 효력이 난다(98두5811). 통지되지 않은 중간 결정과의 차액을 적은 고지를 먼저 결정에 대한 추가로 읽은 것은 97누16329다. [법리 unnotified] 통지되지 않은 중간 결정은 처분이 아니므로 고지한 추가분은 먼저 결정에
  더해진다. -/
  | additionOnSlip (n : Nat) (ha : w.secondAddition = some n) (hn : 0 < n)
      (hm : w.middleNoticed = some false)

/-- 뒤의 결정이 세액을 줄였다. 세액 두 개를 비교하거나, 감액했다는 인정으로 안다. -/
inductive Lowers (w : World) : Prop where
  | stated (h : w.secondLowers = some true)
  | amounts (a b : Nat) (ha : w.first.amount = some a) (hb : w.second.amount = some b) (h : b < a)

/-- [법리 separate_units] (2011두7311) 원천징수분 징수처분의 과세대상이 겹치지 않으면 납세의무의 단위가 다른 별개 처분이어서
당초 처분과 증액경정처분에 관한 법리(흡수)가 적용되지 않는다. -/
def SeparateUnits (w : World) : Prop :=
  w.withholdingCollection = some true ∧ w.first.objects ≠ [] ∧ w.second.objects ≠ [] ∧
    ∀ o ∈ w.first.objects, o ∉ w.second.objects

/-! ## 그 자체로는 권리의무를 바꾸지 않는가 -/

/-- 그 행위만으로는 원고의 권리의무가 바뀌지 않는다. -/
inductive NoDirectEffect (w : World) : Prop where
  /-- [법리 2019두48905] 다른 집행행위 없이 그 자체로 권리의무를 바꾸지 않는 법령(2005두15168)을 덤핑방지관세율
  부령에 맞춘 것이다. 관세는 수입물품에 부과하고(관세법 제14조) 납세의무자는 수입한 화주이며(제19조 제1항) 신고 또는
  부과고지로 확정되므로(제38조·제39조), 물품·공급자·세율을 정한 부령(제51조)은 수출자에게 납세의무를 지우지 않는다.
  그 부령이 수출·수입행위나 수출자와 수입자 사이의 법률관계를 따로 규율하지 않아야 한다. -/
  | tariffRateRule (ha : w.act = some .dutyRateRule) (hp : w.plaintiffExporter = some true)
      (hr : ¬ w.regulatesTrade)

/-! ## 대상이 될 수 없는 근거 -/

/-- 다투는 행위(청구 전부)가 항고소송의 대상이 될 수 없다. -/
inductive Barred (w : World) : Prop where
  /-- [법리 absorb] 당초 처분은 증액경정처분에 흡수되어 소멸한다(86누617, 91누9596). [법리 absorb_after_22_2] 국세기본법
  제22조의2(법률 6782호, 2002. 12. 18.) 시행 뒤에도 같다(2012두12822, 2006두17390). 뒤의 증액처분이 제척기간을 넘긴 무효의
  처분이면 흡수하지 않는다(2003두1752). 그런 사정은 이 규칙이 보지 않는다. -/
  | absorbed (ha : w.act = some (.determination .first)) (hr : Raises w)
  /-- [법리 decrease_not_target] 감액경정결정은 당초 처분의 변경일 뿐 독립한 대상이 아니다(93누9989, 95누8904). -/
  | decreaseItself (ha : w.act = some (.determination .second)) (hf : w.secondForm = some .correction)
      (hl : Lowers w)
  /-- [법리 raised_item] 신고로 확정되는 세금에서 증액과 감액을 함께 해 전체 세액이 줄었으면 그 감액경정을, 따라서 그 가운데
  증액된 부분만 떼어서도 다툴 소의 이익이 없다(95누8904). 2022두65160은 "특별한 사정이 없는 한"을 붙였으나 95누8904에는 없고,
  어떤 사정인지 말한 판결을 찾지 못했다. 95누8904는 당초 신고한 내용대로 세액이 확정된 뒤의 직권 경정을 말한다. 규칙은 그 조건을 보지 않는다. -/
  | raisedItemOfDecrease (t : Tax) (ht : w.tax = some t) (hb : t.byReturn = true)
      (ha : w.act = some (.determination .second)) (hf : w.secondForm = some .correction)
      (hl : Lowers w) (ho : w.onlyRaisedItem = some true)
  /-- 통지되지 않은 결정은 처분으로 존재하지 않는다(송달해야 효력이 생긴다: 국세기본법 제12조 제1항, 납세고지:
  국세징수법 제9조. [법리 unnotified] 80누527·2016두60898·84누134). -/
  | unnotified (which : Which) (ha : w.act = some (.determination which))
      (hn : (match which with | .first => w.first.noticed | .second => w.second.noticed) = some false)
  /-- [법리 no_reason_claim] 세법에 명문이 없으면 조리상 경정청구권은 없고, 그런 청구의 거절은 거부처분이 아니다
  (85누565, 98두9608). -/
  | noClaimRight (b : ClaimBasis) (ha : w.act = some .refusalReply) (hq : w.request = some .correctionClaim)
      (hb : w.claimBasis = some b)
  /-- 거부처분은 처분신청에 대한 거절이다([법리 refusal_needs_application] 96누15251). 감액경정을 청구한다는 취지가 없는 국세청장에 대한
  심사청구는 관할 세무서장에 대한 경정청구(국세기본법 제45조의2 제1항)가 아니다. -/
  | noApplication (ha : w.act = some .refusalReply) (hq : w.request = some .examination)
      (hr : w.asksReduction = some false)
  /-- [법리 refund_internal] (2001두8780) 환급금 결정·환급거부결정은 확정된 환급청구권에 관한 내부적 사무처리다. -/
  | refundDecision (ha : w.act = some .refundDecision)
  /-- [법리 writeoff_after] 개정 국세징수법(법률 6053호, 2000. 1. 1. 시행) 아래의 결손처분 취소는 체납처분을
  다시 시작하는 행정절차일 뿐이다(2003두12363, 2018다272407). -/
  | writeoffCancelAfter2000 (ha : w.act = some .writeoffCancel) (hn : w.writeoffDates ≠ [])
      (hd : ∀ d ∈ w.writeoffDates, 20000101 ≤ d)
  /-- [법리 auction_notice] 공매통지는 상대방의 법적 지위나 권리·의무에 직접 영향을 주지 않아 그 자체는 처분이 아니다(2006두8464).
  2007두18154 전합은 공매통지가 공매의 절차적 요건이라고 바꾸었으나, 절차적 요건인데도 처분이 아니라는 것은 2010두25527이 말한다.
  그 판결의 "다른 특별한 사정이 없는 한"은 어떤 사정인지 말하지 않아 옮기지 않았다. -/
  | auctionNotice (ha : w.act = some .auctionNotice)
  /-- [법리 rate_rule] (2005두15168) 다른 집행행위 없이 그 자체로 원고의 권리의무를 바꾸지 않는 일반적·추상적 법령은
  대상이 아니다. 어떤 법령이 그런지는 `NoDirectEffect`가 따로 말한다. -/
  | noDirectEffect (h : NoDirectEffect w)

/-! ## 행위가 의무를 지우는가 -/

/-- 그 행위 자체로 상대방에게 법률상 의무가 생기거나, 그 권리와 의무에 직접 영향이 미친다. -/
inductive ImposesDuty (w : World) : Prop where
  /-- [법리 income_notice] (2002두1878 전합, 2011두12917) 원천징수의무자인 법인은 소득금액변동통지를 받은 날 소득을 지급한 것으로 의제되어
  원천징수의무가 성립·확정된다(소득세법 시행령 제192조 제2항). 종전 판례는 이를 부정했다. -/
  | incomeNotice (ha : w.act = some .incomeNotice)
  /-- [법리 audit_duty] (2009두23617) 세무조사결정이 있으면 질문에 답하고 검사를 수인할 법적 의무를 진다
  (소득세법 제170조, 법인세법 제122조, 부가가치세법 제35조의 질문·조사). -/
  | auditDecision (ha : w.act = some .auditDecision)
  /-- [법리 writeoff_before] 국세기본법 법률 5189호(1996. 12. 30. 시행) 뒤, 국세징수법 법률 6053호(2000. 1. 1. 시행) 전에 한
  결손처분은 납세의무를 소멸시키지 않지만, 취소 사유가 제한되어 있어 그 취소는 여전히 국민의 권리와 의무에 영향을 미치는
  처분이다(2003두12363). 2010두25527 s17은 취소가 "소멸된 납세의무를 부활"시킨다고 적는다. -/
  | writeoffCancelBefore2000 (ha : w.act = some .writeoffCancel) (hn : w.writeoffDates ≠ [])
      (hd : ∀ d ∈ w.writeoffDates, 19961230 ≤ d ∧ d < 20000101)

/-! ## 대상이 되는 근거 -/

/-- 다투는 행위가 항고소송의 대상이 된다. -/
inductive Reviewable (w : World) : Prop where
  /-- [법리 absorb] 증액경정처분이 쟁송의 대상이다(86누617). [법리 absorb_after_22_2] 국세기본법 제22조의2 뒤에도 같다(2012두12822). -/
  | increase (ha : w.act = some (.determination .second)) (hr : Raises w)
  /-- [법리 unnotified_decrease] (83누438) 감액경정을 통지하지 않았으면 당초 처분이 대상이다. -/
  | originalUnnotifiedDecrease (ha : w.act = some (.determination .first)) (hl : Lowers w)
      (hn : w.second.noticed = some false)
  /-- [법리 separate_units] (2011두7311) 납세의무 단위가 다른 앞의 징수처분은 뒤의 처분과 따로 대상이 된다. -/
  | separateCollection (ha : w.act = some (.determination .first)) (hn : w.first.noticed = some true)
      (hs : SeparateUnits w)
  /-- 국세징수법 제50조·제53조 제1항 제2호의 압류해제신청을 거절한 것. [법리 release_refusal] 소유자로서 압류해제를 신청할 수 있고
  그 거부는 행정처분이다(89누4024, 2000두5333). [법리 refusal_again] 같은 내용의 새 신청을 다시 거절하면 새 거부처분이다(96누15251). -/
  | seizureRelease (ha : w.act = some .refusalReply) (hq : w.request = some .seizureRelease)
      (ho : w.claimsOwnership = some true) (hn : w.newApplication = some true) (hr : w.refused = some true)
  /-- 국세징수법 제81조 제1항 제3호, 시행령 제79조: 담보권자에게 배분할 공법상 의무. [법리 distribution_duty] (92누7580) -/
  | distribution (ha : w.act = some .refusalReply) (hq : w.request = some .distribution)
      (hs : w.securedCreditor = some true) (hr : w.refused = some true)
  /-- 구 국세기본법 제45조 제1항·제2항(법률 3199호와 3471호의 문언이 같다): 환급세액을 늘리는 수정신고는 조사해
  60일 안에 통지해야 한다. [법리 amended_return] 그 거부는 소로 다툴 수 있다(87누479, 83누112). 신고로 확정되는 국세(영 제25조 제2항,
  제10조의2 제1호)에만 이런 통지·경정 의무가 있어, 다른 세금의 수정신고를 거부한 것은 처분이 아니다(87누276, 97누20106). -/
  | refundAmendedReturn (t : Tax) (ht : w.tax = some t) (hb : t.byReturn = true) (ha : w.act = some .refusalReply) (hq : w.request = some .refundAmendedReturn)
      (hp : w.withinAmendPeriod = some true) (hr : w.refused = some true)
  /-- [법리 direct_effect] 상대방의 권리의무에 직접 영향을 미치는 행위는 처분이다(2008두167 전합, 2009두23617).
  어떤 행위가 그런지는 `ImposesDuty`가 따로 말한다. -/
  | imposesDuty (h : ImposesDuty w)
  /-- [법리 demand] (86누147, 90누1168) 가산금 납부독촉(징수처분)은 취소소송으로 다툴 수 있다. -/
  | surchargeDemand (ha : w.act = some .surchargeDemand)
  /-- 행정소송법 제19조 단서: 재결 자체에 고유한 위법이 있음을 이유로 하는 경우. -/
  | ruling (ha : w.act = some .ruling) (hd : w.ownDefect)

/-! ## 결정의 일부에 관한 쟁점 -/

/-- [법리 contest_first] (86누617, 85누599, 2012두12822) 증액경정이 있으면 납세자는 증액경정처분 소송에서 당초 신고·결정분의 위법도 다툴 수 있다.
다툴 수 있는 범위를 넘어 취소받을 수 있는 금액(2010두9808)은 이 술어가 말하지 않는다. -/
def CanContestFirst (w : World) : Prop := w.act = some (.determination .second) ∧ Raises w

/-- [법리 reduction_pending] (2000두6657) 불복절차 중 납세자의 주장을 받아들인 감액경정은 (제척기간이 지나도) 할 수 있고,
감액된 부분의 취소청구는 소의 이익이 없다. -/
def ReducedPartBarred (w : World) : Prop :=
  w.disputePending = some true ∧ w.acceptsClaim = some true ∧
    ∃ a b, w.first.amount = some a ∧ w.second.amount = some b ∧ b < a

/-- [법리 decrease_not_target] 대상은 당초 처분 가운데 감액되고 남은 부분이다(93누9989, 95누8904). 불복절차 중에 한 감액이므로 그 감액이
[법리 reduction_pending]으로 유효해야 한다(2000두6657). -/
def RemainderReviewable (w : World) : Prop :=
  w.act = some (.determination .first) ∧ w.first.noticed = some true ∧
    w.disputePending = some true ∧ w.acceptsClaim = some true ∧ Lowers w ∧
    ∃ b, w.second.amount = some b ∧ 0 < b

/-- [법리 cancelled_gone] (2009두16879, 2018두62928) 직권취소된 부분은 소멸해 다툴 소의 이익이 없다. -/
def CancelledPartBarred (w : World) : Prop :=
  w.claimsCancelled = some true ∧ ∃ n, w.cancelledByOffice = some n ∧ 0 < n

/-- [법리 total_on_slip] (93누10316 전합, 96누68) 연대납세의무자별 명세서를 붙인 납세고지서의 총세액은 징수세액의 표시일 뿐이고,
부과처분은 명세서에 적힌 각자의 세액뿐이다. 총세액의 취소를 구하는 청구 가운데 그 세액을 넘는 부분은 존재하지 않는 처분을 다툰다.
명세서에 적힌 세액 부분의 청구가 부적법하다는 뜻은 아니다. -/
def ExcessOverShareBarred (w : World) : Prop :=
  w.act = some (.determination .first) ∧ w.shareSchedule = some true ∧
    ∃ t s, w.noticeTotal = some t ∧ w.claimed = some t ∧ w.noticeShare = some s ∧ s < t

/-- [법리 excess_over_net] (2012두12822, 2011두4855, 2008두22280) 국세기본법 제22조의2 제1항(2002. 12. 18. 뒤 최초 경정분부터): 확정된 당초 세액은 다툴 수 없고
증액경정으로 늘어난 세액 한도에서만 취소를 구할 수 있다. 그 한도를 넘는 청구 부분은 부적법하다. -/
def ExcessOverNetBarred (w : World) : Prop :=
  w.priorUnappealed = some true ∧
    ∃ d i c, w.second.date = some d ∧ 20021218 ≤ d ∧ w.itemIncrease = some i ∧
      ∃ r, w.itemDecrease = some r ∧ r < i ∧ w.claimed = some c ∧ i - r < c

/-- 같은 법리([법리 excess_over_net])의 반대쪽: 실제로 늘어난 세액 부분은 취소를 구할 수 있다. -/
def NetIncreaseReviewable (w : World) : Prop :=
  w.act = some (.determination .second) ∧ w.second.noticed = some true ∧
    ∃ i r, w.itemIncrease = some i ∧ w.itemDecrease = some r ∧ r < i

end VJK.Admin.TaxAction.Ledger
