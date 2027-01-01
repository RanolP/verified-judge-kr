import VerifiedJudgeKr.Basic

/-!
# 양도소득 과세대상 자산 (소득세법 제94조, 구 소득세법 제23조): 명제 규칙

조문 원문은 싣지 않는다. 참조(경로·sha256·시행일)는 `data/statutes/소득세법/법률/제94조/index.tsv`,
`제23조/index.tsv`와 `docs/pit94/rules.json`, 버전 정리는 `docs/pit94/versions.md`에 있다.

1. **원자 사실**(`World`의 값 필드): 판결문의 문장이 직접 말하는 것.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 원자 사실로 풀지 못한 판단. `Assessments`에만 쓴다.
3. **규칙**(`def`): 조문을 옮긴 명제. 판결 법리에서 온 요건은 `[법리]`로 표시한다.

`LandItem`·`RightItem`·주식 갈래는 양도 대상이 열거된 자산의 갈래에 드는지의 분류다. `Taxable`은 그 가운데 하나에 들고
사업소득이 아니라는 것(`¬ BusinessExcluded`)까지 말한다. 비과세, 양도 해당 여부는 따로다. 사람 검토 전이다.
-/

namespace VJK.PIT.CapitalAsset

/-! ## 원자 사실의 어휘 -/

/-- 판결이 말하는 양도 대상(법적 분류 전의 것). -/
inductive Asset
  | land
  | building
  /-- 토지에 축조한 구축물. -/
  | structureOnLand
  /-- 잔금을 청산하기 전에 매수인이 그 토지를 다시 매도한 것. -/
  | unpaidPurchase
  /-- 재건축조합원이 조합에 제공한 기존 주택·대지. -/
  | reconstructionHome
  /-- 이축권. -/
  | relocationRight
  /-- 주식·출자지분. -/
  | shares
  /-- 신주인수권. -/
  | preemptiveRight
  /-- 주식예탁증서. -/
  | depositaryReceipt
  deriving Repr, DecidableEq

/-- 발행법인 주식의 상장 상태. -/
inductive Listing
  /-- 한국증권거래소(유가증권시장) 상장. -/
  | exchange
  /-- 협회등록(코스닥). -/
  | kosdaq
  /-- 비상장·비등록. -/
  | unlisted
  /-- 국외 시장 상장. -/
  | foreign
  deriving Repr, DecidableEq

structure World where
  -- 양도일. 판결이 적지 않으면 none.
  transferDate : Option Date := none
  -- "…법률 제N호로 개정되기 전의 것"의 N(소득세법).
  lawBefore : Option Nat := none
  -- "…대통령령 제N호로 개정되기 전의 것"의 N(소득세법 시행령).
  decreeBefore : Option Nat := none
  asset : Option Asset := none
  -- 재건축: 조합에 제공했다, 사업계획승인이 있었다.
  providedToReconstruction : Bool := false
  planApproved : Bool := false
  -- 양도한 고정자산에 건물 부속설비(건물에 부속된 시설물), 건설가계정(신축 중 건물)이 들어 있다.
  fixtureIncluded : Bool := false
  constructionInProgress : Bool := false
  -- 구축물을 토지와 함께 양도했다.
  soldWithLand : Bool := false
  -- 매수인이 자기 매도인에게 잔금까지 다 치렀다.
  vendorPaidInFull : Bool := false
  -- 양도인이 그 자산의 취득에 관한 등기를 자기 명의로 했는가.
  selfRegistered : Option Bool := none
  -- 미등기양도자산에서 빼는 자산(제104조③ 단서, 대통령령이 정하는 자산)이다. none은 판결이 말하지 않음.
  exemptUnregistered : Option Bool := none
  listing : Option Listing := none
  issuerDomestic : Option Bool := none
  -- 직전 사업연도 종료일 지분율, 그 후 취득으로 이른 지분율(천분율).
  priorPermille : Option Nat := none
  acquiredPermille : Option Nat := none
  -- 주주 1인·기타주주의 시가총액(원).
  marketCap : Option Won := none
  -- 발행법인의 2013. 7. 1.이 속하는 사업연도의 종료일.
  yearEnd2013 : Option Date := none
  offMarket : Option Bool := none
  -- 양도일이 정확히 없고 "d 전에 양도"/"d 이후에 양도"만 있을 때.
  transferredBefore : Option Date := none
  transferredFrom : Option Date := none
  -- 주식대차: 차주에게 이전된 기간.
  lentFrom : Option Date := none
  lentTo : Option Date := none
  -- 법인세: 양도인이 외국법인, 발행법인의 부동산 등 자산비율(천분율).
  transferorForeign : Bool := false
  realtyPermille : Option Nat := none
  -- 아래는 평가적 원시 술어.
  -- 신축 중 건물이 사회관념상 건물이라고 볼 수 있는 단계에 이르렀다.
  reachedBuildingStage : Prop := False
  -- 구축물이 토지와 일체화되어 독립한 권리의 객체성을 잃었다.
  integratedWithLand : Prop := False
  -- 매수인이 매매계약상 지위를 그대로 유지했다.
  keptBuyerPosition : Prop := False
  -- 그 권리가 부동산 자체의 취득을 목적으로 한다.
  aimsAtRealty : Prop := False
  -- 부동산매매업(사업)에 해당한다.
  realEstateBusiness : Prop := False
  -- 미정: 옮기지 않았거나 어느 것인지 모르는 대주주 기준을 채운다(`UnwrittenStandard`). 어느 쪽 결론도
  -- 내지 않으려고 둔 자리라 판결의 전제(`Findings`, `Assessments`)에 쓰지 않는다.
  majorByUnwrittenStandard : Prop := False
  -- 판결이 다툰 시행령 조항이 유효하다.
  decreeValid : Prop := False

def World.base : World := {}

/-! ## 적용 법령의 시기 -/

/-- 개정법률 제`n`호(시행일 `d`)가 넣은 내용이 적용된다: 양도일이 `d` 이후이거나,
적용 법령이 `n`보다 뒤의 개정 전 법령이다. -/
def Since (w : World) (d : Date) (n : Nat) : Prop :=
  (∃ t, w.transferDate = some t ∧ d ≤ t) ∨ (∃ m, w.lawBefore = some m ∧ n < m)

/-- 적용 법령이 제`n`호 개정 전의 것이다. -/
def OldArticle (w : World) (n : Nat) : Prop :=
  ∃ m, w.lawBefore = some m ∧ m ≤ n

/-! ## 토지·건물 (구 제23조① 1호, 제94조① 1호) -/

/-- 1975. 1. 1.(법률 제2705호)부터. 구축물 갈래는 [법리 structure_in_land](2011두23016), 잔금 청산 전 전매 갈래는
[법리 buyer_position](2013두10519). -/
def LandItem (w : World) : Prop :=
  Since w 19750101 2705 ∧
    (w.asset = some .land ∨ w.asset = some .building ∨
     (w.asset = some .structureOnLand ∧ w.soldWithLand = true ∧ w.integratedWithLand) ∨
     (w.asset = some .unpaidPurchase ∧ w.keptBuyerPosition))

/-- 건물 부속설비와 건설가계정이 모두 토지·건물 자산가액에 든다. 부속설비: 건물에는 부속 시설물·구축물이
포함된다(1979년 이후: 대통령령 제14467호 전 시행령 제44조③, 그 뒤 제157조②, 2001년부터 법 제94조① 1호).
건설가계정 갈래는 [법리 under_construction](98두20018). 98두20018의 쟁점 모양대로 둘을 함께 요구한다. -/
def AccessoriesTaxable (w : World) : Prop :=
  Since w 19790101 3098 ∧
    w.fixtureIncluded = true ∧
    (w.constructionInProgress = true ∧ ¬ w.reachedBuildingStage)

/-! ## 부동산에 관한 권리 (구 제23조① 2호, 제94조① 2호) -/

/-- 1979. 1. 1.(법률 제3098호)부터 부동산을 취득할 수 있는 권리. 재건축 갈래는 [법리 reconstruction_right]
(2005두5369. 입주자로 선정된 지위는 새 주택의 소유권을 취득할 때까지 이 권리이고, 사업계획승인 때 취득하며, 기존 주택이 철거되기
전이어도 같다). 이축권 갈래의 "부동산 자체의 취득 목적" 요건은 [법리 acquisition_purpose](98두205). -/
def RightItem (w : World) : Prop :=
  Since w 19790101 3098 ∧
    ((w.asset = some .reconstructionHome ∧ w.providedToReconstruction = true ∧ w.planApproved = true) ∨
     (w.asset = some .relocationRight ∧ w.aimsAtRealty))

/-- 부동산을 취득할 수 있는 권리의 양도가액은 실지거래가액이다. 구 소득세법 제96조 제1항 단서 제2호: 2001. 1. 1.(법률 제6292호)부터
법률 제7006호 개정(2004. 1. 1.) 전까지의 조문만 확인했다. -/
def RightAtActualPrice (w : World) : Prop :=
  RightItem w ∧ Since w 20010101 6292 ∧ OldArticle w 7006

/-- 미등기양도자산(구 소득세법 제104조 제3항: 제94조 제1항 제1호·제2호의 자산을 취득한 자가 그 취득에 관한 등기를 하지 않고 양도한 것,
대통령령이 정하는 자산은 제외)이라 제104조 제1항 제3호의 중과세율을 적용한다. 2001. 1. 1.(법률 제6292호)부터 법률 제7006호 개정
전까지의 조문만 확인했다. [법리 unregistered_possible] 매수인이 잔금을 완납해 그 취득에 관한 등기가 가능했어야 한다(2013두10519,
2011두7557). -/
def UnregisteredAsset (w : World) : Prop :=
  Since w 20010101 6292 ∧ OldArticle w 7006 ∧ (LandItem w ∨ RightItem w) ∧
    w.vendorPaidInFull = true ∧ w.selfRegistered = some false ∧ w.exemptUnregistered ≠ some true

/-- 제94조① 4호 마목(법률 제16834호, 2020. 1. 1.): 토지·건물과 함께 양도하는 이축권. -/
def RelocationCharge (w : World) : Prop :=
  w.asset = some .relocationRight ∧ w.soldWithLand = true ∧ Since w 20200101 16834 ∧
    ¬ OldArticle w 16834

/-! ## 주식 -/

/-- 상장주식 조항의 '주식 등'에 드는 것. 소득세법은 열거주의라 규정하지 않은 것은 과세대상이 아니다([법리 enumeration] 2007두4490,
86누331). 신주인수권은 2000. 1. 1.부터 시행령 제157조④(대통령령 제16664호), 2001. 1. 1.부터 법 제94조① 3호(법률 제6292호)가
명시한다. 그 전의 시행령 제157조④는 '주식 또는 출자지분'만 적고 ⑤(비상장주식)만 '신주인수권을 포함한다'고 적었으므로, 상장주식
조항의 '주식 등'에 신주인수권이 들지 않는다([법리 preemptive_not_share] 2007두4490). -/
def ShareItem (w : World) : Prop :=
  w.asset = some .shares ∨
    (w.asset = some .preemptiveRight ∧
      ((((∃ t, w.transferDate = some t ∧ 20000101 ≤ t) ∨ (∃ n, w.decreeBefore = some n ∧ 16664 < n)) ∧
          ¬ ∃ n, w.decreeBefore = some n ∧ n ≤ 16664) ∨
       (Since w 20010101 6292 ∧ ¬ OldArticle w 6292)))

/-- 적용 법률이 제6292호(2001. 1. 1. 시행) 뒤의 개정 전 법령이고 제10408호 개정 전까지의 것이다.
"…전 양도", "…이후 양도"만 있는 양도일의 다른 쪽 경계로 쓴다. -/
def LawOf2001To2010 (w : World) : Prop :=
  ∃ m, w.lawBefore = some m ∧ 6292 < m ∧ m ≤ 10408

/-- 지분 2%·4%, 시가총액 50억·40억 원(코스피·코스닥)이 적용되는 것이 분명한 양도일.
대통령령 제24356호(2013. 2. 15.) 부칙 제1조: "제157조제4항제1호 및 제2호(대주주 범위를 확대하는 부분으로
한정한다)의 개정규정은 2013년 7월 1일부터 시행하며". 부칙 제22조②: "제157조제4항제1호 및 제2호의
개정규정(주식양도차익 과세대상인 대주주 범위를 확대하는 부분만 해당한다)은 2013년 7월 1일이 속하는
사업연도 종료일 후 양도하는 분부터 적용한다." 그 사업연도는 늦어도 2014. 6. 30.에 끝난다(사업연도는
1년을 넘지 못한다).
끝: 대통령령 제26982호(2016. 2. 17.)가 기준을 다시 낮췄다. 부칙 제1조 단서로 상장법인 부분은
2016. 4. 1. 시행이고, 부칙 제23조는 "이 영 시행 전에 주식등을 양도한 경우" 종전 규정이다. -/
def NewMajorPeriod (w : World) : Prop :=
  ∃ d, w.transferDate = some d ∧ d < 20160401 ∧
    (20140701 ≤ d ∨ ∃ e, w.yearEnd2013 = some e ∧ 20130701 ≤ e ∧ e < d)

/-- 규칙이 어느 기준인지 정하지 않는 양도: 2016. 4. 1. 이후(그 뒤의 개정은 옮기지 않았다), 사업연도를
모르는 2013. 7. 1.~2014. 6. 30., 양도일을 몰라 2013. 7. 1. 전인지 알 수 없는 경우. -/
def UnwrittenStandard (w : World) : Prop :=
  (∃ d, w.transferDate = some d ∧
    (20160401 ≤ d ∨ (20130701 ≤ d ∧ d < 20140701 ∧ w.yearEnd2013 = none))) ∨
  (w.transferDate = none ∧ ¬ LawOf2001To2010 w ∧
    ¬ ∃ d, w.transferredBefore = some d ∧ d ≤ 20130701)

/-- 대주주 판정의 지분율 기준(천분율). 시행령 제157조④ 1호: 2000. 1. 1.(대통령령 제16664호)부터 3%,
2005. 8. 5.(제18988호, 부칙 ②: 시행 후 양도분)부터 코스닥·벤처기업은 5%. 2013. 7. 1.이 속하는 사업연도
뒤 양도분의 2%·4%는 여기가 아니라 `MajorShareholder`에 있다(`NewMajorPeriod`). [법리 2012두7400] 부칙 적용례.
2000년 전(1999년 5% 소유·1% 양도)과 벤처기업 갈래는 옮기지 않았다. -/
def Threshold (w : World) (t : Nat) : Prop :=
  (t = 30 ∧ LawOf2001To2010 w ∧ ∃ d, w.transferredBefore = some d ∧ d ≤ 20050805) ∨
  (t = 30 ∧ ∃ d, w.transferDate = some d ∧ 20000101 ≤ d ∧ d < 20050805) ∨
  (t = 30 ∧ w.listing = some .exchange ∧ ∃ d, w.transferDate = some d ∧ 20050805 ≤ d ∧ d ≤ 20130630) ∨
  (t = 50 ∧ w.listing = some .kosdaq ∧ ∃ d, w.transferDate = some d ∧ 20050805 ≤ d ∧ d ≤ 20130630) ∨
  (t = 50 ∧ w.listing = some .kosdaq ∧ LawOf2001To2010 w ∧
     ∃ d, w.transferredFrom = some d ∧ 20050805 ≤ d)

/-- 대주주: 직전 사업연도 말 지분율, 또는 그 뒤 취득으로 이른 지분율이 기준 이상([법리 2012두7400]:
한번 이르면 그 사업연도 말까지), 또는 시가총액이 기준 이상(시행령 제157조④ 2호, 2000. 1. 1.부터 100억 원,
`NewMajorPeriod`에는 50억·40억 원).
옛 기준(3%·5%, 100억 원)은 새 기준보다 높으므로 2013. 7. 1.~2016. 3. 31.에는 사업연도와 관계없이
대주주인 충분조건이다. `UnwrittenStandard`인 양도는 `¬ MajorShareholder`가 서지 않는다.
2005. 8. 5.~2013년의 코스닥 50억 원(제18988호)과 벤처기업 갈래는 옮기지 않았다. -/
def MajorShareholder (w : World) : Prop :=
  (∃ t p, Threshold w t ∧ (w.priorPermille = some p ∨ w.acquiredPermille = some p) ∧ t ≤ p) ∨
  (∃ c, w.marketCap = some c ∧ 10000000000 ≤ c ∧
    ((∃ d, w.transferDate = some d ∧ 20000101 ≤ d ∧ d < 20160401) ∨ LawOf2001To2010 w)) ∨
  (∃ p, NewMajorPeriod w ∧ (w.priorPermille = some p ∨ w.acquiredPermille = some p) ∧
    ((w.listing = some .exchange ∧ 20 ≤ p) ∨ (w.listing = some .kosdaq ∧ 40 ≤ p))) ∨
  (∃ c, w.marketCap = some c ∧ NewMajorPeriod w ∧
    ((w.listing = some .exchange ∧ 5000000000 ≤ c) ∨ (w.listing = some .kosdaq ∧ 4000000000 ≤ c))) ∨
  (∃ d p, w.transferDate = some d ∧ 20130701 ≤ d ∧ d < 20160401 ∧
    (w.priorPermille = some p ∨ w.acquiredPermille = some p) ∧
    ((w.listing = some .exchange ∧ 30 ≤ p) ∨ (w.listing = some .kosdaq ∧ 50 ≤ p))) ∨
  (UnwrittenStandard w ∧ w.majorByUnwrittenStandard)

/-- [법리 2007두11092] 기준일(1999. 12. 31.)에 주식대차로 차주에게 이전되어 있던 주식은 대주의 소유
주식에 넣지 않는다. 이 술어는 "넣는다"이다. -/
def LentSharesCounted (w : World) : Prop :=
  ¬ ∃ f t, w.lentFrom = some f ∧ w.lentTo = some t ∧ f ≤ 19991231 ∧ 19991231 ≤ t

/-- 상장주식. 1999~2000 유가증권시장 상장법인 대주주(제94조 3호, 법률 제5580호). 2001. 1. 1.부터
상장·코스닥의 대주주 양도분 또는 시장 밖 양도분(제94조① 3호 가·나, 법률 제6292호). -/
def ListedShareCharge (w : World) : Prop :=
  ShareItem w ∧
    ((w.listing = some .exchange ∧ Since w 19990101 5580 ∧ MajorShareholder w) ∨
     ((w.listing = some .exchange ∨ w.listing = some .kosdaq) ∧ Since w 20010101 6292 ∧
        (MajorShareholder w ∨ w.offMarket = some true)))

/-- 2000년 이전 코스닥 주식: 비상장주식으로서 대주주 양도분 또는 협회중개시장 밖 양도분
(구 제94조 4호, 시행령 제157조⑤). 시행령의 다른 제외 사유는 옮기지 않았다. -/
def OldKosdaqCharge (w : World) : Prop :=
  w.asset = some .shares ∧ w.listing = some .kosdaq ∧ Since w 19910101 4281 ∧ OldArticle w 6292 ∧
    (MajorShareholder w ∨ w.offMarket = some true)

/-- 비상장주식: 1991. 1. 1.(법률 제4281호)부터. 신주인수권은 2001. 1. 1.부터 법률이 명시한다.
(그 전 시행령의 신주인수권 포함은 옮기지 않았다.) -/
def UnlistedShareCharge (w : World) : Prop :=
  w.listing = some .unlisted ∧
    ((w.asset = some .shares ∧ Since w 19910101 4281) ∨
     (w.asset = some .preemptiveRight ∧ Since w 20010101 6292 ∧ ¬ OldArticle w 6292))

/-! ## 결론 술어 -/

/-- 사업소득이면 양도소득이 아니다. [법리 97누17674] 수익 목적과 계속성·반복성을 사회통념으로 판단한다. -/
def BusinessExcluded (w : World) : Prop := w.realEstateBusiness

/-- 열거된 과세대상 자산의 양도이고 사업소득이 아니다. `realEstateBusiness`를 적지 않은 것은 사업이 아니라는
뜻이 아니므로, 긍정하려면 사업이 아니라는 판단이 필요하다. -/
def Taxable (w : World) : Prop :=
  (LandItem w ∨ RightItem w ∨ RelocationCharge w ∨ ListedShareCharge w ∨ OldKosdaqCharge w ∨
    UnlistedShareCharge w) ∧ ¬ BusinessExcluded w

/-- 국외자산 주식의 양도(제118조의2 3호, 시행령 제178조의2②): 외국법인 발행(국내 시장 상장·등록 제외)이거나
국외 시장 상장. 주식예탁증서가 여기에 드는지는 옮기지 않았으므로 `¬ ForeignShareCharge`는 결론으로 쓰지
않는다(`rules.json`의 goals에 없다). -/
def ForeignShareCharge (w : World) : Prop :=
  w.asset = some .shares ∧
    ((w.issuerDomestic = some false ∧ w.listing ≠ some .exchange ∧ w.listing ≠ some .kosdaq) ∨
      w.listing = some .foreign)

/-- 외국법인의 국내원천 기타자산 주식(구 법인세법 제93조 7호, 시행령 제132조⑩): 비상장 법인의
부동산 등 자산비율 50% 이상. 2001. 1. 1.(대통령령 제17033호, 부칙 제12조①: 시행 후 양도분)부터. [법리 2010두20164] 그 시행령 조항은 유효하다(유효 판단을 요건으로 둔다). -/
def ForeignCorpCharge (w : World) : Prop :=
  (∃ t, w.transferDate = some t ∧ 20010101 ≤ t) ∧ w.transferorForeign = true ∧ w.asset = some .shares ∧ w.listing = some .unlisted ∧ w.decreeValid ∧
    ∃ r, w.realtyPermille = some r ∧ 500 ≤ r

end VJK.PIT.CapitalAsset
