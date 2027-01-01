import VerifiedJudgeKr.Basic

/-!
# 부가가치세 영세율 (구 부가가치세법 제11조, 구 시행령 제24조·제26조)

조문 원문은 싣지 않는다. 버전표는 `docs/vat21/versions.md`, 설계 이유는 `docs/vat21/rules_notes.md`.

`World`는 한 공급(결론이 같은 공급 묶음)이다. 값 필드는 원자 사실만 담는다.
같은 폴더 이름의 옛 모듈 `VerifiedJudgeKr.VAT.ZeroRate`와는 다른 정의를 쓴다.
-/

namespace VJK.VAT.ZeroRate

/-- 공급자가 재화를 어디로 보냈는가. -/
inductive Outbound
  | sale        -- 외국의 거래처에 판매
  | processing  -- 임가공을 맡기려고 원자재를 국외로 내보냄
  | domestic    -- 국외로 내보내지 않고 국내의 사업자에게 판매
  deriving DecidableEq, Repr

/-- 내국신용장·구매승인서(구매확인서)와 공급의 관계. -/
inductive LocalCredit
  | byDocument       -- 내국신용장·구매승인서에 의하여 공급
  | openedAfter      -- 개설을 전제로 먼저 공급하고 뒤에 개설
  | absent           -- 내국신용장·구매확인서가 없음
  deriving DecidableEq, Repr

/-- 공급받는 자. -/
inductive Recipient
  | foreign           -- 국외의 비거주자 또는 외국법인
  | foreignGov        -- 국내 주재 외국정부기관·국제기구·국제연합군·미국군
  | domesticDealer    -- 산 물건을 되파는 국내 사업자(도매업체)
  deriving DecidableEq, Repr

/-- 임가공을 맡긴 도급인(사실). -/
inductive Contractor
  | directExporter   -- 그 재화를 자기가 외국으로 직접 반출하는 수출업자
  | suppliesOther    -- 수출업자로 등록되어 있으나 그 재화는 다른 수출업체에 국내에서 공급하는 자
  deriving DecidableEq, Repr

/-- 공급자가 대금을 받은 방법. -/
inductive Payment
  | fxBank        -- 외국환은행에서(외국환은행을 통하여) 원화나 외환증서로 받음
  | agentFxBank   -- 상대방과 계약한 대행사가 외국환은행을 통해 원화로 받음
  | cash          -- 외국환은행을 거치지 않고 직접 받음
  | offset        -- 상대방에게 지급할 금액에서 빼는 방법(상계)
  deriving DecidableEq, Repr

/-- 부가가치세의 세율. -/
inductive Rate
  | general  -- 일반세율(10퍼센트)
  | zero     -- 영세율
  deriving DecidableEq, Repr

/-- 농업·축산업용으로 공급한 물건. -/
inductive FarmSupply
  | compoundFeed  -- 배합사료(여러 원료를 배합해 제조한 사료. 면세되는 미가공 식료품이 아니다)
  | other
  deriving DecidableEq, Repr

structure World where
  supplyYear : Option Nat       -- 공급시기(과세기간)의 연도. 여러 해면 가장 이른 해
  decreeBefore : Option Nat     -- 적용 시행령이 '대통령령 제N호로 개정되기 전의 것'이면 N
  outbound : Option Outbound
  documentsSubmitted : Option Bool  -- 영세율 첨부서류를 제출했는가
  localCredit : Option LocalCredit
  recipient : Option Recipient
  hasPE : Option Bool           -- 상대방에게 국내사업장이 있는가
  directNotViaPE : Option Bool  -- 상대방과 직접 계약하고 그 국내사업장을 거치지 않고 공급했는가
  payment : Option Payment
  listed : Option Bool          -- 시행령이 열거한 재화·업종인가
  creditWithinAmendDeadline : Option Bool -- 뒤에 개설된 내국신용장·구매승인서가 국세기본법 수정신고기한 안에 개설되었는가
  suppliedFrom20090326 : Option Bool -- 2009년 공급이면, 공급시기가 2009. 3. 26. 이후인가
  serviceAbroad : Option Bool   -- 용역을 국외에서 제공했는가
  contractor : Option Contractor -- 임가공 도급의 상대방(도급인)
  processingByCredit : Option Bool -- 임가공용역을 내국신용장에 의하여 공급했는가
  invoiceIssueYear : Option Nat -- 그 공급의 세금계산서를 교부한 연도. 공급 연도로 짐작해 채우지 않는다
  farmSupply : Option FarmSupply -- 농업·축산업용으로 공급한 물건
  buyerLivestock : Option Bool  -- 그 물건을 공급받은 사람이 축산업에 종사하는 사람인가
  invoiceRate : Option Rate     -- 공급자가 처음 발급한 세금계산서에 적용한 세율
  goods : Option Bool           -- 재화의 공급인가(용역의 공급이면 false)
  exportProven : Option Bool    -- 법정 첨부서류가 아닌 송품장 등의 증거로 그 재화를 국외로 수출한 사실이 인정되었는가
  harmProven : Option Bool      -- 공급자가 구매자와 공모했거나 구매승인서 발급의 하자·국내 판매 사정을 알았다(알 수 있었다)는 사실이 증거로 인정되었는가
  otherHarm : Option Bool       -- 그 밖에 징수질서를 해하는 특별한 사정이 인정되었는가
  principalUnknown : Option Bool -- 대행사와 거래한 상대방이 위탁자(공급자)를 알 수 없는 때인가
  -- 평가적 원시 술어(법원의 판단으로만 정해진다)
  coreAbroad : Prop             -- 용역의 중요하고 본질적인 부분이 국외에서 이루어졌다
  quasiAgent : Prop             -- 대금을 받은 대행사가 공급자의 준위탁매매인이다
  longNonTax : Prop             -- 장기간 과세하지 않은 객관적 사실이 인정된다
  intentShown : Prop            -- 과세관청이 과세하지 않는다는 의사를 대외에 표시했다
  generallyAccepted : Prop      -- 그 해석·관행이 일반 납세자에게 이의 없이 받아들여졌다

def World.base : World :=
  { supplyYear := none, decreeBefore := none, outbound := none, documentsSubmitted := none, localCredit := none,
    recipient := none, hasPE := none, directNotViaPE := none, payment := none, listed := none, creditWithinAmendDeadline := none, suppliedFrom20090326 := none, serviceAbroad := none,
    contractor := none, processingByCredit := none, invoiceIssueYear := none,
    farmSupply := none, buyerLivestock := none, invoiceRate := none, goods := none, exportProven := none,
    harmProven := none, otherHarm := none, principalUnknown := none, coreAbroad := False, quasiAgent := False,
    longNonTax := False, intentShown := False, generallyAccepted := False }

/-- 뒤 개정 때문이거나 규칙에 옮기지 않은 조문이어서 이 규칙이 결론을 모르는 부분. 값이 감춰져 있어 긍정도 부정도
증명되지 않는다(공리가 아니다). `amendment`는 그 개정의 공포번호나 옮기지 않은 조문이다. 사건의 가정으로 받지 않는다. -/
opaque Undetermined (amendment : String) (w : World) : Prop

/-! ## 영세율 사유 -/

/-- 구 시행령 제24조 제1항에 원료의 무상 반출을 넣은 개정(대통령령 제23595호, 2012. 2. 2.) 전의 공급이다. -/
def BeforeProcessingRule (w : World) : Prop :=
  (∃ n, w.decreeBefore = some n ∧ n ≤ 23595) ∨ ∃ y, w.supplyYear = some y ∧ y < 2012

/-- 구법 제11조 제1항 제1호, 구 시행령 제24조 제1항: 수출.
[법리 processing_export] 99두9247: 임가공을 맡기려고 원자재를 내보내는 것은 사용·소비 권한이 넘어가지 않아 영세율 대상 공급이 아니다.
2012. 2. 2. 시행 대통령령 제23595호부터는 원료를 대가 없이 국외의 수탁가공 사업자에게 반출하여 가공한 재화를 양도하는 경우
그 원료의 반출이 수출에 들어가므로(현행 제31조 제1항 제5호), 그 뒤의 반출은 정하지 않는다.
[법리 docs_not_required] 2004두8224: 첨부서류를 내지 않아도 영세율 대상임이 확인되면 적용한다. 확인은 다른 증거로 수출 사실이
인정된 것(`exportProven`)으로 본다. -/
def ExportSupply (w : World) : Prop :=
  (w.outbound = some .sale ∧ (w.documentsSubmitted = some true ∨ w.exportProven = some true)) ∨
    (w.outbound = some .processing ∧ ¬ BeforeProcessingRule w ∧ Undetermined "23595" w)

/-- [법리 order_harm] 재화의 공급자가 구매자와 공모해 허위의 구매승인서를 받았거나 발급의 하자, 국내 판매 사정을 알면서 공급한 경우 등
부가가치세의 징수질서를 해하는 특별한 사정이 있으면 영세율을 적용하지 않는다(2003두3642, 2007두10082, 2007두13456).
[법리 harm_burden] 그 사정은 납세기간·납세대상별로 개별적으로 증명되어야 한다(2007두18093). 그래서 증명된 때만 사정이 있다고 보고,
구매승인서 발급에 하자가 있다는 것만으로는 막지 않는다. -/
def OrderHarm (w : World) : Prop := w.harmProven = some true ∨ w.otherHarm = some true

/-- 구 시행령 제24조 제2항: 내국신용장·구매승인서에 의한 공급.
[법리 lc_after] 84누148: 개설을 전제로 먼저 공급하고 뒤에 개설된 것도 포함한다(1986년 과세기간 내 개설 요건이 생기기 전).
1983. 1. 1.(대통령령 제10981호)부터 1985년까지는 시행령 제24조 제2항 후단에 따라 수정신고기한 안에 개설되어야 한다.
징수질서를 해하는 특별한 사정이 있으면 적용하지 않는다(`OrderHarm`). -/
def LocalCreditSupply (w : World) : Prop :=
  (w.localCredit = some .byDocument ∨
      (w.localCredit = some .openedAfter ∧ ∃ y, w.supplyYear = some y ∧
        (y < 1983 ∨ (y < 1986 ∧ w.creditWithinAmendDeadline = some true) ∨
          (2001 ≤ y ∧ Undetermined "193" w)))) ∧
    ¬ OrderHarm w

/-- 구법 제11조 제1항 제2호(현행 제22조): 국외에서 제공하는 용역. 재화의 공급이면 아니다.
[법리 overseas_core] 2004두7528: 단일한 용역의 중요하고 본질적인 부분이 국외에서 이루어지면 국외 제공이다. -/
def OverseasService (w : World) : Prop := w.goods ≠ some true ∧ (w.serviceAbroad = some true ∨ w.coreAbroad)

/-- 구 시행령 제26조 제1항 제1호·제1호의2의 상대방. [법리 pe_direct] 84누571: 국내사업장이 있어도 직접 계약으로 그 사업장을
거치지 않고 공급하면 같다(1984년부터는 제1호의2가 명문). -/
def RecipientQualifies (w : World) : Prop :=
  w.recipient = some .foreign ∧ (w.hasPE = some false ∨ w.directNotViaPE = some true)

/-- 대금 수령 방법(구 시행령 제26조 제1항 제1호). [법리 strict_payment] 83누409·2005두12718: 훈시규정이 아니라 엄격히 해석한다.
[법리 offset_not_receipt] 2005두12718: 상대방에게 지급할 금액에서 빼는 방법(상계)은 외국환은행에서 받은 것이 아니다. 상계는
2009. 3. 26.(기획재정부령 제62호 시행규칙 제9조의3 제2호)부터 국내사업장이 없는 상대방에게 공급한 경우에 인정한다.
외화를 직접 송금받아 외국환은행에 매각하는 방법(같은 조 제1호)은 규칙에 없다.
[법리 quasi_agent] 2004두12117·2006두9337: 위탁자를 알 수 없는 때를 빼고는(구법 제6조 제5항) 준위탁매매인이 받은 것은
위탁자가 받은 것이다. -/
def ReceiptByBank (w : World) : Prop :=
  w.payment = some .fxBank ∨ (w.payment = some .agentFxBank ∧ w.quasiAgent ∧ w.principalUnknown ≠ some true) ∨
    (w.payment = some .offset ∧ w.hasPE = some false ∧
      ((∃ y, w.supplyYear = some y ∧ 2010 ≤ y) ∨ (w.supplyYear = some 2009 ∧ w.suppliedFrom20090326 = some true)))

/-- 2002. 1. 1.(대통령령 제17460호)부터 열거한 재화·업종만이다. -/
def ListedOk (w : World) : Prop :=
  (w.listed = some true ∧ (∀ y, w.supplyYear = some y → 2016 ≤ y → Undetermined "26983" w)) ∨
    (∃ y, w.supplyYear = some y ∧ y < 2002) ∨ (∃ n, w.decreeBefore = some n ∧ n ≤ 17460)

/-- 구 시행령 제26조 제1항 제1호·제1호의2: 국내에서 비거주자·외국법인에게 공급. -/
def ForeignEarning (w : World) : Prop := RecipientQualifies w ∧ ReceiptByBank w ∧ ListedOk w

/-- 구 시행령 제26조 제1항 제4호: 외국정부기관 등에 공급. 대통령령 제10981호(1983. 1. 1.) 개정 전에는 대금을
외국환은행에서 받아야 한다([법리 strict_payment] 83누409: 훈시규정이 아니다). -/
def GovSupply (w : World) : Prop :=
  w.recipient = some .foreignGov ∧
    (w.payment = some .fxBank ∨ (w.decreeBefore = none ∧ ∃ y, w.supplyYear = some y ∧ 1983 ≤ y))

/-- 구 시행령 제26조 제1항 제2호의 직접 도급. [법리 exporter_direct] 88누2182: 여기의 수출업자는 수출업자로 등록된 자 모두가 아니라
그 재화를 외국으로 직접 반출하는 수출업자다.
2001. 1. 1. 이후 교부하는 세금계산서부터는 세액을 별도로 적은 세금계산서를 낸 경우가 빠진다(대통령령 제17041호
부칙 제4조 제7항). 그 기재 여부를 말할 필드가 없어, 교부 연도가 2000년 이전이라고 알려진 경우만 결론을 낸다. -/
def DirectProcessing (w : World) : Prop :=
  w.contractor = some .directExporter ∧ ((∃ y, w.invoiceIssueYear = some y ∧ y < 2001) ∨ Undetermined "17041" w)

/-- 구 시행령 제26조 제1항 제2호: 수출재화임가공용역. 재화의 공급이면 아니다. -/
def ProcessingService (w : World) : Prop :=
  w.goods ≠ some true ∧ (DirectProcessing w ∨ w.processingByCredit = some true)

/-- 규칙에 옮기지 않은 부가가치세법의 영세율 사유(외국항행용역, 시행령 제24조 제2항·제26조 제1항의 나머지 호). 있다고도 없다고도 하지 않는다.
다만 [법리 domestic_needs_lc] 2016두49679: 국내의 공급에는 법령이 정한 경우에만 예외적·제한적으로 영세율을 적용하므로, 국내업체에 재화를
공급하면서 내국신용장이나 구매확인서에 의하지 않았으면 영세율 대상이 아니다. 나머지 호 가운데 선박·관광객·외교관 등에게 직접 공급하는 재화가
있으므로, 되팔 물건을 산 국내 도매업체에 재화를 공급한 경우로 좁혔다. -/
def OtherGround (w : World) : Prop :=
  ¬ (w.goods = some true ∧ w.recipient = some .domesticDealer) ∧ Undetermined "제24조 제2항·제26조 제1항의 나머지 호" w

/-- 부가가치세법의 영세율을 적용한다(조세특례제한법의 영세율은 `SpecialZeroRated`). -/
def ZeroRated (w : World) : Prop :=
  ExportSupply w ∨ LocalCreditSupply w ∨ OverseasService w ∨ ForeignEarning w ∨ GovSupply w ∨ ProcessingService w ∨
    OtherGround w

/-- 부가가치세법이 아니라 조세특례제한법 제105조 제5호 마목(법률 제5584호, 1999. 1. 1.부터)과 그 앞의
구 조세감면규제법 제99조 제4호 마목(1995년 제2기~1997년 과세기간에 적용된 문언은 수원지방법원 99구4884의 관계 법령에서 확인)의 영세율: 농민에게 공급하는
(농협·축협 등을 통하여 공급하는 것을 포함하므로 통로는 묻지 않는다) 사료관리법에 의한 사료. 부가가치세가 면제되는 사료는 빠지므로
배합사료에만 쓴다. 2000. 12. 31.까지 공급한 분만 다룬다(뒤의 연장은 확인하지 않았다).
농민이 법인인 때의 추가 요건은 규칙에 없다. -/
def SpecialZeroRated (w : World) : Prop :=
  w.farmSupply = some .compoundFeed ∧ w.buyerLivestock = some true ∧
    ∃ y, w.supplyYear = some y ∧ 1995 ≤ y ∧ y ≤ 2000

/-- 세율을 잘못 적용하여 발급한 세금계산서(부가가치세법 시행령 제70조 제1항 제9호 본문): 영세율이 적용되는
공급에 일반세율을 적용했다. 영세율은 법이 "적용한다"고 정한 것이고(부가가치세법 제22조 등), [법리 rate_by_statute] 조세채무는
법률의 규정과 달리 당사자가 그 내용을 임의로 정할 수 없으므로(2017다242409, 2005다11848), 당사자가 일반세율로
약정했는지는 요건에 없고 `World`에도 두지 않았다. 같은 호 괄호의 제외 사유(경정할 것을 미리 알고 있는 경우)는 담지 않는다. -/
def WrongRateInvoice (w : World) : Prop := ZeroRated w ∧ w.invoiceRate = some .general

/-- 국세기본법 제18조 제3항의 비과세관행. [법리 practice] 90누10384·2005두2858. 영세율 사유가 아니어도 과세할 수 없다. -/
def PracticeProtected (w : World) : Prop := w.longNonTax ∧ w.intentShown ∧ w.generallyAccepted

/-! ## 반례 -/

section Tests

/-- 임가공 목적의 반출: 2012년 개정 전이면 수출이 아니고, 때를 모르면 어느 쪽도 증명되지 않게 두었다(가려진 값에 달린다). -/
example : ¬ ExportSupply { World.base with outbound := some .processing, supplyYear := some 2011 } := by
  simp [ExportSupply, BeforeProcessingRule]
example (h : Undetermined "23595" { World.base with outbound := some .processing, supplyYear := some 2012 }) :
    ExportSupply { World.base with outbound := some .processing, supplyYear := some 2012 } :=
  Or.inr ⟨rfl, by simp [BeforeProcessingRule, World.base], h⟩
/-- 국내 도매업체에 재화를 팔았어도 구매확인서에 의했고 특별한 사정이 없으면 영세율이다. -/
example : ZeroRated { World.base with goods := some true, recipient := some .domesticDealer, outbound := some .domestic,
                                      localCredit := some .byDocument } := by
  simp [ZeroRated, LocalCreditSupply, OrderHarm, World.base]
/-- 공급자가 하자를 알았다는 사실이 증명되면 구매승인서에 의한 공급이라도 이 사유가 서지 않는다. -/
example : ¬ LocalCreditSupply { World.base with localCredit := some .byDocument, harmProven := some true } := by
  simp [LocalCreditSupply, OrderHarm]

end Tests

end VJK.VAT.ZeroRate
