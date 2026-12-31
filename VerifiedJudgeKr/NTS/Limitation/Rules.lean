import VerifiedJudgeKr.Basic

/-!
# 국세기본법 제26조의2, 시행령 제12조의2·제12조의3: 국세 부과제척기간 (명제 규칙)

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/국세기본법/` 아래 `index.tsv`와
`docs/nts26/rules.json`에 있다. 버전별 결정목록은 `docs/nts26/versions.md`다.
각 정의 옆에 조문 번호와 개정 법률 번호·부칙 적용례를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 세목, 신고기한, 처분일, 신고서를 냈는지, 결정·판결 확정일 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드, `docs/nts26/rules.json`의 `evaluative`):
   부정행위, 포탈, 조세수입 감소의 인식, 판결에 따른 처분인지. 판례 파일에서는 `Assessments`에만 쓸 수 있다.
3. **법령 규칙**(`def`·`inductive`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/nts26/rules.json`의 `doctrines`에 적는다.

판례 파일(`NTS/Limitation/Cases/`)은 `Findings w`와 `Assessments w`에서 `Expired w`(제1항 기간이 지난 뒤의 처분),
`Within w`(기간 안의 처분), `RulingSpecial w`(결정·판결 확정 후 1년 특례에 따른 처분) 등을 증명한다. 사람 검토 전이다.

## 이 파일이 담지 않은 것 (해당 사안에는 규칙이 없어 증명되지 않는다)

* 1985. 1. 1. 전에 부과할 수 있는 날이 개시된 국세(제26조의2 신설 전).
* 1995. 1. 1. 전 기산분 가운데 법률이 열거하지 않은 세목(2년, 부정행위 5년), 방위세·교육세·재평가세 등.
* 국제거래(2015~)·역외거래(2019~)의 15년·10년·7년, 부담부증여 양도소득세(2013~)의 10년·15년:
  `Plain`으로 그 사안을 일반 규칙에서 빼기만 했다.
* 이월결손금 공제 특례, 상속세·증여세 "안 날부터 1년" 특례, 제2항(현 제6항) 제1호 밖의 특례
  (연동 과세기간, 상호합의, 경정청구 2개월, 명의대여·실질귀속자 등).
* 원천징수의무자에게 부과하는 국세의 기간(기산일 규칙만 있다).
* 세법별 신고기한 계산(소득세 다음 연도 5. 31. 등): 신고기한은 사실 필드로 받는다. 본세와 따로 부과하는
  부가가치세 가산세만 과세기간에서 신고기한을 센다(`vatDueOn`).
-/

namespace VJK.NTS.Limitation

/-! ## 원자 사실의 어휘 -/

/-- 세목. 1995. 1. 1. 전 기산분은 법률이 세목을 열거했으므로 열거 세목만 따로 적는다. -/
inductive Tax
  /-- 소득세(종합소득세, 양도소득세 등). -/
  | income
  /-- 법인세. -/
  | corporate
  /-- 부가가치세. -/
  | vat
  /-- 상속세. -/
  | inheritance
  /-- 증여세. -/
  | gift
  /-- 증권거래세. -/
  | securities
  /-- 그 밖의 국세. -/
  | other
  deriving Repr, DecidableEq

/-- 부과된 것이 본세인지, 어떤 이름·근거 조문의 가산세인지(사실).
본세와 같은 기간이 적용되는지(`Main`), 본세와 무관한 별도의 가산세인지(`Separate`)는 규칙이 정한다. -/
inductive Levy
  /-- 본세. -/
  | principal
  /-- 무신고가산세, 과소신고(초과환급신고)가산세, 납부불성실(납부지연)·환급불성실가산세.
  영세율과세표준 과소신고가산세는 `zeroRateReport`다. -/
  | filingPenalty
  /-- 제1항 제1호의2(현 제2항 제3호) 각 목이 가리키는 조문의 가산세(세금계산서·계산서 미발급, 가공·위장 발급·수취 등). -/
  | listed
  /-- 명의위장등록가산세(타인 명의 사업자등록, 구 부가가치세법 제22조 제1항 제2호). -/
  | falseRegistration
  /-- 증명서류 수취 불성실 가산세(구 법인세법 제76조 제5항). -/
  | proofReceipt
  /-- 영세율과세표준 과소신고(무신고)가산세(구 국세기본법 제47조의3 제2항 제2호 등). -/
  | zeroRateReport
  /-- 그 밖의 가산세(세금계산서합계표 불성실가산세 등). 기간은 일반 규정(`Period.otherBase`)만 있다. -/
  | otherPenalty
  deriving Repr, DecidableEq

/-- 누구에게 부과하는가. -/
inductive Liable
  /-- 본래의 납세의무자. -/
  | taxpayer
  /-- 원천징수의무자·납세조합. -/
  | withholder
  /-- 제2차 납세의무자. -/
  | secondary
  deriving Repr, DecidableEq

/-- 일반 기간표가 그대로 적용되지 않는 사안의 종류. 판결문 전체에 언급이 없으면 `World.regime = none`. -/
inductive Regime
  /-- 국제거래·역외거래와 관련된 국세다(법률 제12848호, 제16097호). -/
  | crossBorder
  /-- 부담부증여에 따라 증여세와 함께 과세되는 양도소득세다(법률 제11604호 제1항 제4호의2). -/
  | burdenedGift
  deriving Repr, DecidableEq

/-- 상속세·증여세 신고의 흠(사실). 시행령 제12조의2가 열거한 것인지는 `ListedFlaw`가 정한다. -/
inductive Flaw
  /-- 가공의 채무를 빼고 신고했다. -/
  | fictitiousDebt
  /-- 등기·등록·명의개서가 필요한 재산을 상속(증여)을 원인으로 상속인(수증자) 명의로 등기 등을 하지 않고
  신고에서 누락했다. -/
  | unregisteredOmitted
  /-- 예금·주식·채권·보험금 그 밖의 금융자산을 신고에서 누락했다. -/
  | financialOmitted
  /-- 재무부령이 정하는 가액 이상의 재산을 신고에서 누락했다(1991~1993년 시행령). -/
  | largeAssetOmitted
  /-- 그 밖의 흠(상속인이 아닌 자를 상속인에 넣어 신고 등). -/
  | other
  deriving Repr, DecidableEq

/-- 부가가치세 과세기간의 앞뒤(부가가치세법 제3조 제1항, 2013. 7. 1.부터 제5조 제1항). -/
inductive VatHalf
  /-- 제1기: 1. 1.~6. 30. -/
  | first
  /-- 제2기: 7. 1.~12. 31. -/
  | second
  deriving Repr, DecidableEq

/-- 한 쟁점(한 납세자, 한 세목·과세기간, 한 처분)의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만 말한다. -/
structure World where
  -- 무엇을 누구에게
  tax : Tax
  levy : Levy
  liable : Liable
  -- 기산일의 재료(시행령 제12조의3)
  -- 그 국세의 과세표준과 세액에 대한 신고기한(확정신고기한). 중간예납·예정신고·수정신고기한이 아니다.
  filingDue : Date
  -- 원천징수세액·납세조합징수세액의 법정 납부기한.
  withholdingDue : Date
  -- 제2차 납세의무가 성립한 날.
  secondaryArose : Date
  -- 시행령 제12조의3 제2항 제2호·제3호 사유가 있으면 그에 따른 날(연장된 기한의 다음 날, 공제세액 등을
  -- 징수할 수 있는 사유가 발생한 날). 판결문 전체에 그런 사유의 언급이 없으면 none.
  startShift : Option Date
  -- 토지거래허가구역 안 토지의 거래계약(허가를 잠탈하는 것이 아닌 계약)에서 대금이 먼저 청산되었고 그 뒤 지정 해제
  -- 등으로 계약이 확정적으로 유효가 된 해(양도소득세). 대금 청산이 유효가 된 때보다 늦으면 none이다.
  permitValidYear : Option Nat
  -- 그 소득세가 종업원 등의 주식매수선택권 행사이익에 대한 것이면 그 행사일.
  optionOn : Option Date
  -- (부가가치세 가산세) 그 가산세가 어느 해 제몇 기분인지. 폐업으로 일찍 끝난 과세기간, 간이과세자의 1년 과세기간,
  -- 외국법인은 여기에 적지 않는다(신고기한이 다르다). 적지 않으면 none이고 `filingDue`를 쓴다.
  vatPeriod : Option (Nat × VatHalf)
  -- 그날이 공휴일·토요일·근로자의 날 등이어서 신고기한이 다음 날로 넘어가는 날인지(국세기본법 제5조 제1항의 달력 사실).
  closed : Date → Bool
  -- 처분
  -- 부과처분(납세고지)일. 원천납세의무자의 소득세가 소멸했는지를 따지는 쟁점에서는 소득금액변동통지일.
  assessed : Date
  -- 기간의 길이를 정하는 사실
  -- 납세자가 법정신고기한까지 과세표준신고서를 제출했다.
  filedInTime : Bool
  -- 근로소득만 있는 거주자이고 원천징수의무자의 연말정산으로 소득세를 납부했다(소득세법 제73조).
  wageOnlySettled : Bool
  -- 그 과세기간에 소득처분에 따른 소득 말고 다른 종합소득이 없다.
  noOtherIncome : Bool
  -- 법인세법 제67조에 따라 처분된 금액(인정상여 등)에 대한 소득세·법인세이면 그 소득처분일.
  -- 판결문 전체에 소득처분의 언급이 없으면 none.
  disposedOn : Option Date
  -- 국제거래·역외거래, 부담부증여 양도소득세. 판결문 전체에 언급이 없으면 none.
  regime : Option Regime
  -- (부가가치세) 이 처분이 사실과 다른 세금계산서(허위·가공 세금계산서)로 매입세액을 공제·환급받은 것을
  -- 바로잡는 것이다.
  falseInvoiceCredit : Bool
  -- (levy = listed) 그 계산서·세금계산서를 발급하지 않았거나 발급한 날 또는 발급받은 날.
  invoiceOn : Date
  -- (상속세·증여세) 이 처분이 과세하는 부분에 관한 신고의 흠.
  flaws : List Flaw
  -- 쟁송 특례의 사실(제2항 제1호, 현 제6항 제1호)
  -- 이의신청·심사청구·심판청구·감사원 심사청구·행정소송의 결정·판결이 확정된 날.
  -- 판결문 전체에 그런 결정·판결의 언급이 없으면 none.
  rulingFinal : Option Date
  -- 그 결정·판결이 청구를 인용한 것(처분을 취소·변경하거나 경정을 명한 것)이다. 청구기각·각하이면 false.
  rulingGranted : Bool
  -- 이 처분의 상대방이 그 결정·판결을 받은 쟁송의 당사자이거나 그 당사자의 납세의무를 승계한 자다.
  rulingParty : Bool
  -- 이 처분이 그 쟁송의 대상이었던 처분과 같은 세목·같은 과세기간에 관한 것이다.
  rulingSamePeriod : Bool
  -- 평가적 원시 술어
  -- [평가] 납세자(대리인·사용인 등 포함)가 사기 기타 부정한 행위를 했다
  -- (조세의 부과와 징수를 불가능하게 하거나 현저히 곤란하게 하는 위계 기타 부정한 적극적 행위).
  fraudAct : Prop
  -- [평가] 그 부정행위로 그 국세를 포탈하거나 환급·공제받았다(본세액 기준).
  evaded : Prop
  -- [평가] 사실과 다른 세금계산서로 매입세액을 공제·환급받는 것이 결과적으로 국가의 조세수입 감소를
  -- 가져오게 될 것이라는 납세자의 인식이 있었다.
  awareRevenueLoss : Prop
  -- [평가] 소득처분의 원인이 된 법인세를 그 법인이 부정행위로 포탈하거나 환급·공제받았다.
  corpFraud : Prop
  -- [평가] 이 처분이 그 결정·판결에 따른 경정결정이나 그 밖에 필요한 처분이다
  -- (그 결정·판결에 따르지 않는 새로운 결정이나 증액경정이 아니다).
  followsRuling : Prop
  -- [평가] 그 소득이 을종에 속하는 근로소득이다(구 소득세법 제20조 제1항 제2호).
  classBWage : Prop

/-! ## 날짜 계산 -/

/-- `y`년 `m`월의 날수(그레고리력). -/
def daysIn (y m : Nat) : Nat :=
  if m = 2 then (if (y % 4 = 0 ∧ y % 100 ≠ 0) ∨ y % 400 = 0 then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30
  else 31

/-- `YYYYMMDD` 날짜의 다음 날. 예: `nextDay 20030531 = 20030601`. -/
def nextDay (d : Date) : Date :=
  if d % 100 < daysIn (d / 10000) (d / 100 % 100) then d + 1
  else if d / 100 % 100 < 12 then (d / 10000) * 10000 + (d / 100 % 100 + 1) * 100 + 1
  else (d / 10000 + 1) * 10000 + 101

/-! ## 기산일: 국세를 부과할 수 있는 날

시행령 제12조의3(1985~1990년은 제12조의2, 대통령령 제11577호 신설·제13192호로 조 이동).
이 파일이 쓰는 규칙(신고기한 다음 날, 원천징수 납부기한 다음 날, 연장·추징)은 1985년 신설 때부터 현행까지 있다
(`docs/nts26/versions.md`의 시행령 표). -/

/-- 과세표준과 세액을 신고하는 국세다(시행령 제12조의3 제1항 제1호). 이 파일은 아래 세목만 그렇다고 본다. -/
def ReturnTax (w : World) : Prop := w.tax ≠ .other

/-- 본세이거나 본세의 확정을 전제로 하는 가산세다.
[법리] 본세의 세액이 유효하게 확정되어 있을 것을 전제로 하는 무신고·과소신고·납부불성실가산세는
제1항 제1호의 '국세'에 포함되어 본세와 같은 기간이 적용된다(2024두54935, 2023두41314, 2026두30772).
기산일도 본세와 같이 본다(제47조 제2항: 가산세는 해당 국세의 세목으로 한다). -/
def Main (w : World) : Prop := w.levy = .principal ∨ w.levy = .filingPenalty

/-- [법리] 본세 납세의무와 무관하게 부과되는 별도의 가산세로서 제1호의2 각 목에 들어 있지 않다:
명의위장등록가산세(2016두62726), 증명서류 수취 불성실 가산세(2017두75415),
영세율과세표준 과소신고가산세(2024두57262). -/
def Separate (w : World) : Prop :=
  w.levy = .falseRegistration ∨ w.levy = .proofReceipt ∨ w.levy = .zeroRateReport

/-- 부가가치세 확정신고기한(공휴일 연장 전): 과세기간이 끝난 뒤 25일
(부가가치세법 제19조 제1항, 2013. 7. 1.부터 제49조 제1항. 과세기간은 `VatHalf`). -/
def vatDue (y : Nat) : VatHalf → Date
  | .first => y * 10000 + 725
  | .second => (y + 1) * 10000 + 125

/-- 기한이 쉬는 날이면 그 다음 날로 넘어간다(국세기본법 제5조 제1항). `k`일까지만 넘긴다. -/
def openDay (closed : Date → Bool) : Nat → Date → Date
  | 0, d => d
  | k + 1, d => if closed d = true then openDay closed k (nextDay d) else d

/-- 부가가치세 확정신고기한. 쉬는 날이 14일 넘게 이어지는 일은 없다고 본다. -/
def vatDueOn (w : World) (y : Nat) (h : VatHalf) : Date := openDay w.closed 14 (vatDue y h)

/-- `d`가 그 국세를 부과할 수 있는 날이다. -/
inductive StartsOn (w : World) : Date → Prop
  /-- 시행령 제12조의3 제1항 제1호: 신고하는 국세는 과세표준신고기한의 다음 날.
  제2항 사유(`startShift`)가 없어야 한다("제1항에도 불구하고").
  토지거래허가 사안의 양도소득세는 `permit`만 쓴다. -/
  | filing : w.liable = .taxpayer → Main w → ReturnTax w → w.startShift = none →
      (w.tax = .income → w.permitValidYear = none) → StartsOn w (nextDay w.filingDue)
  /-- 제2항 제1호: 원천징수의무자·납세조합에 부과하는 국세는 법정 납부기한의 다음 날. -/
  | withholding : w.liable = .withholder → w.startShift = none → StartsOn w (nextDay w.withholdingDue)
  /-- 제2항 제2호·제3호: 연장된 기한의 다음 날, 공제세액 등을 징수할 수 있는 사유가 발생한 날. 제2차 납세의무는 `secondary`만 쓴다. -/
  | shifted (d : Date) : w.startShift = some d → w.liable ≠ .secondary → StartsOn w d
  /-- [법리] 제2차 납세의무는 주된 납세의무와 별도로 그 성립일부터 기간이 진행한다(2006두11750, 2010두13234). -/
  | secondary : w.liable = .secondary → StartsOn w w.secondaryArose
  /-- [법리] 토지거래허가구역 안의 거래계약은 허가를 받지 않아 무효인 동안에는 양도소득이 없고, 지정 해제 등으로
  확정적으로 유효가 된 다음 해 5. 1.~5. 31.이 확정신고기간이다. 기간은 그 다음 날(6. 1.)부터다(2001두9776). -/
  | permit (y : Nat) : w.liable = .taxpayer → Main w → w.tax = .income → w.startShift = none →
      w.permitValidYear = some y → StartsOn w ((y + 1) * 10000 + 601)
  /-- 제1항 제1호, 국세기본법 제47조 제2항(가산세는 해당 의무가 규정된 세법의 해당 국세의 세목으로 한다):
  본세와 따로 부과하는 가산세(`¬ Main w`)도 신고하는 국세의 세목이므로 그 국세의 신고기한 다음 날부터다
  (2016두62726 s17·s21이 명의위장등록가산세에, 2024두57262의 원심이 영세율과세표준 과소신고가산세에 이렇게 셌다). -/
  | penalty : w.liable = .taxpayer → ¬ Main w → ReturnTax w → w.startShift = none →
      (w.tax = .income → w.permitValidYear = none) → w.vatPeriod = none → StartsOn w (nextDay w.filingDue)
  /-- 위와 같고, 부가가치세이며 과세기간이 정해져 있으면 신고기한을 법으로 센다(`vatDueOn`). -/
  | penaltyVat (y : Nat) (h : VatHalf) : w.liable = .taxpayer → ¬ Main w → w.tax = .vat →
      w.startShift = none → w.vatPeriod = some (y, h) → StartsOn w (nextDay (vatDueOn w y h))

/-! ## 기간의 길이를 정하는 요건 -/

/-- 상속세·증여세다. -/
def IG (w : World) : Prop := w.tax = .inheritance ∨ w.tax = .gift

/-- 1995. 1. 1. 전 기산분에서 법률이 5년으로 열거한 세목이다(법률 제3746호 제1항 제1호, 제4672호 제1항 제2호).
증권거래세는 법률 제4672호(1993. 12. 31. 시행)부터 열거됐다. -/
def Enumerated (w : World) (d : Date) : Prop :=
  w.tax = .income ∨ w.tax = .corporate ∨ w.tax = .vat ∨ (w.tax = .securities ∧ 19931231 ≤ d)

/-- 일반 기간표를 그대로 쓸 수 있는 사안이다.
* 국제거래·역외거래: 부정행위 15년은 2015. 1. 1. 이후 기산분(법률 제12848호 부칙 제4조),
  무신고 10년·그 밖 7년은 2019. 1. 1. 이후 납세의무 성립분(법률 제16097호 부칙 제10조)부터다.
  기산일이 `cut` 전이면 그 개정이 적용되지 않는다(부정행위는 `cut = 20150101`, 그 밖은 `20190101`).
* 부담부증여 양도소득세: 2013. 1. 1. 이후 기산분부터 증여세 기간(법률 제11604호 부칙 제4조 제2항). -/
def Plain (w : World) (d cut : Date) : Prop :=
  match w.regime with
  | none => True
  | some .crossBorder => d < cut
  | some .burdenedGift => d < 20130101

/-- 신고의무가 없거나 유예되어, 신고서를 내지 않았어도 무신고로 보지 않는다.
* [법리] 근로소득만 있는 거주자가 연말정산으로 소득세를 납부했다(2013두5555).
* [법리] 소득처분에 따른 소득 말고 그 과세기간에 다른 종합소득이 없다(2013두22109).
* [법리] 주식매수선택권 행사이익은 소득세 신고기간 안에 신고해야 하고, 신고하지 않으면 무신고 7년이다
  (2007두1415). 그 판결이 다룬 을종근로소득에 한정해 위 두 사유에서 뺀다: 을종근로소득이 있으면 근로소득만
  있어도 확정신고를 생략할 수 없다(구 소득세법 제73조 제3항. 납세조합의 원천징수로 납부한 경우는 제외되는데,
  그런 사실은 이 술어가 묻지 않는다). -/
def FilingExcused (w : World) : Prop :=
  w.tax = .income ∧ (w.classBWage → w.optionOn = none) ∧
    (w.wageOnlySettled = true ∨ ((∃ t, w.disposedOn = some t) ∧ w.noOtherIncome = true))

/-- 납세자가 법정신고기한까지 과세표준신고서를 제출하지 않았다
(법률 제4810호 제1항 제2호, 현 제2항 제1호 전단). [법리] 신고의무가 있는데도 신고하지 않은 경우에만 해당한다. -/
def NonFiling (w : World) : Prop := w.filedInTime = false ∧ ¬ FilingExcused w

/-- 납세자가 사기 기타 부정한 행위로 국세를 포탈하거나 환급·공제받았다(법률 제4810호 제1항 제1호, 현 제2항 제2호 전단).
* [법리] 포탈·부정환급·부정공제가 있었는지는 가산세를 뺀 본세액을 기준으로 본다(2007두16974, 2024두57262).
  부정행위가 있어도 포탈이 없으면 해당하지 않는다.
* [법리] 사실과 다른 세금계산서로 부가가치세 매입세액을 공제·환급받은 경우에는 국가의 조세수입 감소를
  가져온다는 인식이 있어야 한다(2013두19516, 2014두42001, 2019두31730, 2021두33371). -/
def FraudEvasion (w : World) : Prop :=
  w.fraudAct ∧ w.evaded ∧ (w.tax = .vat → w.falseInvoiceCredit = true → w.awareRevenueLoss)

/-- 제1항 제1호 후단(현 제2항 제2호 후단): 부정행위로 포탈한 국세가 법인세이면 그와 관련해 법인세법 제67조에 따라
처분된 금액에 대한 소득세·법인세도 같다. 법률 제11124호 부칙 제2조 제1항: 2012. 1. 1. 이후 처분하는 금액부터. -/
def DisposedLong (w : World) : Prop :=
  ∃ t, w.disposedOn = some t ∧ 20120101 ≤ t ∧ w.corpFraud ∧ (w.tax = .income ∨ w.tax = .corporate)

/-- 부정행위에 따른 장기 기간(10년)의 요건. -/
def Long (w : World) : Prop := FraudEvasion w ∨ DisposedLong w

/-- 현 제2항 제1호 후단(법률 제22143호, 2027. 1. 1. 시행, 부칙 제3조: 시행 이후 소득처분하는 경우부터)이
적용될 수 없다. 소득처분은 그에 따른 부과·통지보다 늦을 수 없으므로 처분일이 시행 전이면 충분하다. -/
def LateDisposalOff (w : World) : Prop := w.assessed < 20270101 ∨ w.disposedOn = none

/-- 시행령 제12조의2가 열거한 허위신고·누락신고가 있다(상속세·증여세).
1991~1993년 시행령(대통령령 제13192호)은 재무부령이 정하는 가액 이상의 재산 누락도 열거했고,
1995년부터(대통령령 제14473호)는 가공채무, 미등기 재산 누락, 금융자산 누락 셋이다.
[법리] 상속개시 전에 다른 원인으로 이미 상속인 명의로 등기된 재산을 누락한 것도 `unregisteredOmitted`에 든다(2002두12137).
[법리] 열거되지 않은 흠은 기간을 늘리지 않는다(2005두1688). -/
def ListedFlaw (w : World) (d : Date) : Prop :=
  .fictitiousDebt ∈ w.flaws ∨ .unregisteredOmitted ∈ w.flaws ∨ .financialOmitted ∈ w.flaws ∨
    (.largeAssetOmitted ∈ w.flaws ∧ d < 19931231)

/-! ## 기간: 국세기본법 제26조의2 제1항 (현 제1항·제2항·제4항)

제1항 개정 부칙은 "이 법 시행 후 (최초로) 국세를 부과할 수 있는 날이 개시되는 분부터"이므로 기산일 `d`로 버전을 고른다
(법률 제3746호 부칙 제4조, 제4277호 부칙 제2조, 제4672호 부칙 제2조, 제4810호 부칙 제3조). -/

/-- 기산일이 `d`일 때 그 국세의 부과제척기간이 `n`년이다. -/
inductive Period (w : World) (d : Date) : Nat → Prop
  /-- 법률 제3746호~제4743호 제1항: 열거 세목 5년(부정행위·무신고 구분 없음). -/
  | enumerated : w.liable = .taxpayer → Main w → Enumerated w d → 19850101 ≤ d → d < 19950101 →
      Period w d 5
  /-- 법률 제4810호 제1항 제1호(현 제2항 제2호): 부정행위로 포탈·환급·공제 10년. -/
  | fraud : w.liable = .taxpayer → Main w → ¬ IG w → 19950101 ≤ d → Plain w d 20150101 → Long w →
      Period w d 10
  /-- 같은 항 제2호(현 제2항 제1호): 무신고 7년. 부정행위 요건을 함께 갖추면 10년으로 본다. -/
  | nonFiling : w.liable = .taxpayer → Main w → ¬ IG w → 19950101 ≤ d → Plain w d 20190101 →
      ¬ Long w → NonFiling w → Period w d 7
  /-- 같은 항 제3호(현 제1항 본문): 제1호·제2호에 해당하지 않으면 5년. -/
  | base : w.liable = .taxpayer → Main w → ¬ IG w → 19950101 ≤ d → Plain w d 20190101 →
      ¬ Long w → ¬ NonFiling w → LateDisposalOff w → Period w d 5
  /-- 법률 제10405호 제1항 제1호의2(현 제2항 제3호): 부정행위로 각 목의 가산세 부과대상이 되면 그 가산세는 10년.
  부칙 제2조: 2011. 1. 1. 이후 발급하지 않았거나 발급한 분·발급받은 분부터.
  [법리] 본세의 포탈이나 그에 대한 인식은 요건이 아니다(2023두41314, 2026두30772).
  제2차 납세의무는 `secondary`만 쓴다. -/
  | listedPenalty : w.levy = .listed → w.liable ≠ .secondary → 20110101 ≤ w.invoiceOn → w.fraudAct → Period w d 10
  /-- [법리] 본세 납세의무와 무관한 별도의 가산세로서 제1호의2 각 목에 없으면 5년이다
  (2016두62726, 2017두75415, 2024두57262). -/
  | separatePenalty : Separate w → 19950101 ≤ d → Period w d 5
  /-- 제3호(현 제1항 본문): 국세의 세목으로 하는 가산세(제47조 제2항)로서 위 어디에도 들지 않는 것은
  제1호(부정행위로 포탈·환급·공제)와 제2호(무신고)에 해당하지 않으면 5년이다.
  부정행위가 있어도 포탈이 없으면 제1호가 아니다(2007두16974, 2024두57262).
  제1호·제2호에 해당할 때의 기간은 이 가산세에 대해 말한 판결을 확인하지 못해 두지 않았다. -/
  | otherBase : w.levy = .otherPenalty → w.liable = .taxpayer → ¬ IG w → 19950101 ≤ d → Plain w d 20190101 →
      ¬ Long w → ¬ NonFiling w → LateDisposalOff w → Period w d 5
  /-- 법률 제3746호 제1항 제1호: 상속세·증여세 5년. -/
  | ig1985 : w.liable = .taxpayer → Main w → IG w → 19850101 ≤ d → d < 19910101 → Period w d 5
  /-- 법률 제4277호 제1항 제1호 단서: 신고서를 내지 않았거나 대통령령이 정하는 허위신고·신고누락을 했으면 10년. -/
  | ig1991long : w.liable = .taxpayer → Main w → IG w → 19910101 ≤ d → d < 19931231 →
      (w.filedInTime = false ∨ ListedFlaw w d) → Period w d 10
  /-- 같은 호 본문: 그 밖에는 5년. -/
  | ig1991base : w.liable = .taxpayer → Main w → IG w → 19910101 ≤ d → d < 19931231 →
      w.filedInTime = true → ¬ ListedFlaw w d → Period w d 5
  /-- 법률 제4672호 제1항 제1호: 상속세·증여세 10년. -/
  | ig1993 : w.liable = .taxpayer → Main w → IG w → 19931231 ≤ d → d < 19950101 → Period w d 10
  /-- 법률 제4810호 제1항 제4호 각 목(현 제4항 각 호): 부정행위, 신고서 미제출, 허위신고·누락신고는 15년. -/
  | ig1995long : w.liable = .taxpayer → Main w → IG w → 19950101 ≤ d →
      (FraudEvasion w ∨ w.filedInTime = false ∨ ListedFlaw w d) → Period w d 15
  /-- 같은 호 본문: 그 밖에는 10년. -/
  | ig1995base : w.liable = .taxpayer → Main w → IG w → 19950101 ≤ d →
      ¬ FraudEvasion w → w.filedInTime = true → ¬ ListedFlaw w d → Period w d 10
  /-- [법리] 제2차 납세의무의 부과제척기간은 그 성립일부터 5년이다(2006두11750, 2010두13234). -/
  | secondary : w.liable = .secondary → Period w d 5

/-! ## 결론

기간은 기산일 0시부터 진행하므로 기산일부터 `n`년이 되는 날의 전날에 끝난다.
`YYYYMMDD` 표기에서 `d + 10000 * n`은 기산일의 `n`년 뒤 같은 날이다. -/

/-- 제1항 기간이 지난 뒤에 한 처분이다(부과할 수 없다).
제2항 특례가 없다는 것까지 말하지는 않는다. 그것은 `¬ RulingSpecial w`로 따로 적는다. -/
def Expired (w : World) : Prop :=
  ∃ d n, StartsOn w d ∧ Period w d n ∧ d + 10000 * n ≤ w.assessed

/-- 제1항 기간 안에 한 처분이다. -/
def Within (w : World) : Prop :=
  ∃ d n, StartsOn w d ∧ Period w d n ∧ w.assessed < d + 10000 * n

/-- 제2항 제1호(현 제6항 제1호): 결정·판결이 확정된 날부터 1년이 지나기 전에 그 결정·판결에 따라 한 처분이다.
확정일은 기간에 넣지 않으므로(국세기본법 제4조, 민법 제157조) 1년 뒤 같은 날까지다.
* [법리] 청구를 기각하거나 소를 각하한 판결은 여기의 판결이 아니다(2004두11459).
* [법리] 납세의무가 승계되는 등의 사정이 없는 한 그 쟁송의 당사자가 아닌 납세자에게는 할 수 없다
  (2007두16493, 2005두1688, 2003두1752, 2003두9473). 2008. 1. 1. 신설된 명의대여 특례(현 제7항)는 이 술어에 없다.
* [법리] 쟁송 대상과 다른 과세기간·세목에 관한 처분은 할 수 없다(2012두6636, 2002두11011).
  2017. 1. 1. 신설된 제1호의2(연동된 다른 과세기간)는 이 술어에 없다.
* [법리] 결정·판결에 따르지 않는 새로운 결정이나 증액경정은 할 수 없다(2004두11459, 2007두16493): `followsRuling`. -/
def RulingSpecial (w : World) : Prop :=
  ∃ r, w.rulingFinal = some r ∧ w.assessed ≤ r + 10000 ∧ w.rulingGranted = true ∧
    w.rulingParty = true ∧ w.rulingSamePeriod = true ∧ w.followsRuling

/-! ## 규칙에 관한 일반 정리 -/

/-- 신고기한이 `due`이고 그 다음 날이 `d`이면 기산일은 `d`다. `hn`은 `by decide`로 보인다. -/
theorem startsOn_filing (w : World) (due d : Date) (hl : w.liable = .taxpayer) (hm : Main w)
    (hr : ReturnTax w) (hs : w.startShift = none) (hp : w.tax = .income → w.permitValidYear = none)
    (hd : w.filingDue = due) (hn : nextDay due = d) :
    StartsOn w d := by
  have h : StartsOn w (nextDay w.filingDue) := .filing hl hm hr hs hp
  rw [hd, hn] at h
  exact h

/-- `d`의 `j`일 뒤. -/
def addDays : Nat → Date → Date
  | 0, d => d
  | j + 1, d => addDays j (nextDay d)

/-- 쉬는 날로 넘어간 기한은 원래 기한에서 `k`일 안에 있다. -/
theorem openDay_eq_addDays (c : Date → Bool) : ∀ (k : Nat) (d : Date), ∃ j : Fin (k + 1), openDay c k d = addDays j.1 d
  | 0, _ => ⟨⟨0, by omega⟩, rfl⟩
  | k + 1, d => by
    unfold openDay
    split
    · obtain ⟨j, hj⟩ := openDay_eq_addDays c k (nextDay d)
      exact ⟨⟨j.1 + 1, by omega⟩, hj⟩
    · exact ⟨⟨0, by omega⟩, rfl⟩

/-- 달력(쉬는 날)이 어떻든 부가가치세 가산세의 기산일은 `lo`와 `hi` 사이다. `hj`는 `by decide`로 보인다. -/
theorem vatStart_between (w : World) (y : Nat) (h : VatHalf) (lo hi : Date)
    (hj : ∀ j : Fin 15, lo ≤ nextDay (addDays j.1 (vatDue y h)) ∧ nextDay (addDays j.1 (vatDue y h)) ≤ hi) :
    lo ≤ nextDay (vatDueOn w y h) ∧ nextDay (vatDueOn w y h) ≤ hi := by
  obtain ⟨j, e⟩ := openDay_eq_addDays w.closed 14 (vatDue y h)
  unfold vatDueOn
  rw [e]
  exact hj j

/-- 원래 기한이 쉬는 날이 아니면 그날이 기한이다. -/
theorem vatDueOn_open (w : World) (y : Nat) (h : VatHalf) (hc : w.closed (vatDue y h) = false) :
    vatDueOn w y h = vatDue y h := by
  simp [vatDueOn, openDay, hc]

/-- 부정행위가 없으면 포탈 요건을 갖추지 못한다. -/
theorem not_fraudEvasion_of_no_act (w : World) (h : ¬ w.fraudAct) : ¬ FraudEvasion w :=
  fun f => h f.1

/-- 포탈·환급·공제가 없으면 요건을 갖추지 못한다. -/
theorem not_fraudEvasion_of_not_evaded (w : World) (h : ¬ w.evaded) : ¬ FraudEvasion w :=
  fun f => h f.2.1

/-- 사실과 다른 세금계산서 사안에서 조세수입 감소의 인식이 없으면 요건을 갖추지 못한다. -/
theorem not_fraudEvasion_of_unaware (w : World) (hv : w.tax = .vat) (hc : w.falseInvoiceCredit = true)
    (h : ¬ w.awareRevenueLoss) : ¬ FraudEvasion w :=
  fun f => h (f.2.2 hv hc)

/-- 소득처분 금액이 아니면 제1호 후단은 문제되지 않는다. -/
theorem not_disposedLong_of_none (w : World) (h : w.disposedOn = none) : ¬ DisposedLong w := by
  intro ⟨t, ht, _⟩
  rw [h] at ht
  cases ht

/-- 2012. 1. 1. 전에 소득처분한 금액에는 제1호 후단이 적용되지 않는다. -/
theorem not_disposedLong_of_before (w : World) (t : Date) (h : w.disposedOn = some t)
    (hb : t < 20120101) : ¬ DisposedLong w := by
  intro ⟨t', ht', h12, _⟩
  rw [h] at ht'
  cases ht'
  exact Nat.not_le.mpr hb h12

/-- 기한 안에 신고서를 냈으면 무신고가 아니다. -/
theorem not_nonFiling_of_filed (w : World) (h : w.filedInTime = true) : ¬ NonFiling w := by
  intro ⟨hf, _⟩
  rw [h] at hf
  cases hf

/-- 신고의무가 없거나 유예된 자는 무신고가 아니다. -/
theorem not_nonFiling_of_excused (w : World) (h : FilingExcused w) : ¬ NonFiling w :=
  fun n => n.2 h

/-- 부정행위 기준(2015년)으로 일반 기간표를 쓸 수 있으면 그 밖의 기준(2019년)으로도 쓸 수 있다. -/
theorem plain_mono (w : World) (d : Date) (h : Plain w d 20150101) : Plain w d 20190101 := by
  unfold Plain at *
  cases hr : w.regime with
  | none => trivial
  | some r =>
    rw [hr] at h
    cases r with
    | crossBorder => exact Nat.lt_trans h (by decide)
    | burdenedGift => exact h

/-- 상속세·증여세가 아닌 국세(본세와 그에 딸린 가산세)는 1995. 1. 1. 이후 기산분이면 어느 호에 해당하든
기간이 5년 이상이다. 그래서 기산일부터 5년 안의 처분은 부정행위·무신고 여부를 몰라도 기간 안이다. -/
theorem within_of_five (w : World) (d : Date) (hs : StartsOn w d) (hl : w.liable = .taxpayer)
    (hm : Main w) (hg : ¬ IG w) (h95 : 19950101 ≤ d) (hp : Plain w d 20150101)
    (hd : LateDisposalOff w) (ha : w.assessed < d + 50000) : Within w := by
  cases Classical.em (Long w) with
  | inl hlong => exact ⟨d, 10, hs, .fraud hl hm hg h95 hp hlong,
      Nat.lt_of_lt_of_le ha (Nat.add_le_add_left (by decide) d)⟩
  | inr hnl =>
    cases Classical.em (NonFiling w) with
    | inl hnf => exact ⟨d, 7, hs, .nonFiling hl hm hg h95 (plain_mono w d hp) hnl hnf,
        Nat.lt_of_lt_of_le ha (Nat.add_le_add_left (by decide) d)⟩
    | inr hnn => exact ⟨d, 5, hs, .base hl hm hg h95 (plain_mono w d hp) hnl hnn hd,
        Nat.lt_of_lt_of_le ha (Nat.add_le_add_left (by decide) d)⟩

/-- 1995. 1. 1. 이후 기산분에서 무신고이면 기간이 7년 이상이다(부정행위 요건까지 갖추면 10년).
그래서 무신고 사안에서 기산일부터 7년 안의 처분은 부정행위 여부를 몰라도 기간 안이다. -/
theorem within_of_seven (w : World) (d : Date) (hs : StartsOn w d) (hl : w.liable = .taxpayer)
    (hm : Main w) (hg : ¬ IG w) (h95 : 19950101 ≤ d) (hp : Plain w d 20150101)
    (hn : NonFiling w) (ha : w.assessed < d + 70000) : Within w := by
  cases Classical.em (Long w) with
  | inl hlong => exact ⟨d, 10, hs, .fraud hl hm hg h95 hp hlong,
      Nat.lt_of_lt_of_le ha (Nat.add_le_add_left (by decide) d)⟩
  | inr hnl => exact ⟨d, 7, hs, .nonFiling hl hm hg h95 (plain_mono w d hp) hnl hn, ha⟩

/-- 확정된 결정·판결이 없으면 쟁송 특례가 없다. -/
theorem not_rulingSpecial_of_none (w : World) (h : w.rulingFinal = none) : ¬ RulingSpecial w := by
  intro ⟨r, hr, _⟩
  rw [h] at hr
  cases hr

/-- 청구기각 판결로는 쟁송 특례가 없다. -/
theorem not_rulingSpecial_of_dismissed (w : World) (h : w.rulingGranted = false) : ¬ RulingSpecial w := by
  intro ⟨_, _, _, hg, _⟩
  rw [h] at hg
  cases hg

/-- 쟁송의 당사자가 아닌 자에게는 쟁송 특례가 없다. -/
theorem not_rulingSpecial_of_not_party (w : World) (h : w.rulingParty = false) : ¬ RulingSpecial w := by
  intro ⟨_, _, _, _, hp, _⟩
  rw [h] at hp
  cases hp

/-- 다른 과세기간·세목에 관한 처분에는 쟁송 특례가 없다. -/
theorem not_rulingSpecial_of_other_period (w : World) (h : w.rulingSamePeriod = false) :
    ¬ RulingSpecial w := by
  intro ⟨_, _, _, _, _, hp, _⟩
  rw [h] at hp
  cases hp

/-- 결정·판결에 따른 처분이 아니면 쟁송 특례가 없다. -/
theorem not_rulingSpecial_of_not_following (w : World) (h : ¬ w.followsRuling) : ¬ RulingSpecial w :=
  fun ⟨_, _, _, _, _, _, hf⟩ => h hf

/-- 확정일부터 1년이 지난 뒤의 처분에는 쟁송 특례가 없다. -/
theorem not_rulingSpecial_of_late (w : World) (r : Date) (h : w.rulingFinal = some r)
    (hl : r + 10000 < w.assessed) : ¬ RulingSpecial w := by
  intro ⟨r', hr', ha, _⟩
  rw [h] at hr'
  cases hr'
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hl ha)

/-- 기산일은 하나다. -/
theorem startsOn_unique (w : World) (a b : Date) (ha : StartsOn w a) (hb : StartsOn w b) : a = b := by
  cases ha <;> cases hb <;> simp_all

/-- 한 기산일에 대한 기간은 하나다. -/
theorem period_unique (w : World) (d : Nat) (m n : Nat) (hm : Period w d m) (hn : Period w d n) : m = n := by
  cases hm <;> cases hn
  all_goals (try rfl)
  all_goals exfalso
  all_goals (try simp only [Date] at *)
  all_goals (try omega)
  all_goals (try (simp only [Main, Separate, IG, Enumerated] at *))
  all_goals (try (simp_all; done))
  all_goals (try (simp_all; omega))
  all_goals (try (rename_i h1 _ _ _ _; rcases h1 with h | h <;> simp_all; done))
  all_goals (try (simp_all [Main, Separate, IG, Enumerated, Long, NonFiling] <;> omega; done))
  all_goals (try (cases h : w.levy <;> cases h' : w.tax <;> simp_all [Main, Separate, IG, Enumerated] <;> omega; done))

/-- 같은 처분이 기간 안이면서 기간 뒤일 수는 없다. -/
theorem not_expired_and_within (w : World) : ¬ (Expired w ∧ Within w) := by
  intro ⟨⟨d, n, hs, hp, hle⟩, ⟨d', n', hs', hp', hlt⟩⟩
  cases startsOn_unique w d d' hs hs'
  cases period_unique w d n n' hp hp'
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt hle)

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  vatPeriod := none
  closed := fun _ => false
  permitValidYear := none
  optionOn := none
  classBWage := False
  tax := .income
  levy := .principal
  liable := .taxpayer
  filingDue := 20000531
  withholdingDue := 20000110
  secondaryArose := 20000101
  startShift := none
  assessed := 20000601
  filedInTime := true
  wageOnlySettled := false
  noOtherIncome := false
  disposedOn := none
  regime := none
  falseInvoiceCredit := false
  invoiceOn := 20000101
  flaws := []
  rulingFinal := none
  rulingGranted := false
  rulingParty := false
  rulingSamePeriod := false
  fraudAct := False
  evaded := False
  awareRevenueLoss := False
  corpFraud := False
  followsRuling := False

end VJK.NTS.Limitation
