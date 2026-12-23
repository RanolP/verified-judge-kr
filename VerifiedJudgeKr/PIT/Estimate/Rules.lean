import VerifiedJudgeKr.Basic

/-!
# 추계과세의 요건과 방법 (명제 규칙)

소득세법 제80조 제3항, 시행령 제143조·제144조, 법인세법 제66조 제3항, 시행령 제104조·제105조.
구법: 구 소득세법 제118조~제120조·제127조, 구 시행령 제169조, 구 법인세법 제32조 제3항, 구 시행령 제93조.

조문 원문은 싣지 않는다. 참조(경로·조문·sha256·시행일)는 `data/statutes/…/index.tsv`와 `docs/pit80/rules.json`,
버전 표는 `docs/pit80/versions.md`에 있다. 각 정의 옆에 조문 번호와 개정 공포번호·부칙 적용례를 적는다.

이 파일은 세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 과세기간, 장부를 비치·기장했는지,
   과세관청이 수입금액·필요경비를 무엇으로 산정했는지, 수입금액 등.
2. **평가적 원시 술어**(`World`의 `Prop` 필드와 `docs/pit80/rules.json`의 `evaluative` 목록):
   "중요한 부분이 미비 또는 허위", "허위임이 명백", "계산할 수 있다", "합리적이고 타당하다"처럼 원자 사실로 풀지 못한 판단.
   판례 파일에서는 `Assessments`(법원의 판단을 전제로 받음)에만 쓸 수 있다.
3. **법령 규칙**(이 파일의 `def`): 조문을 옮긴 명제. 판례 법리에서 온 요건은 `[법리]`로 표시하고
   출처 판결을 `docs/pit80/rules.json`의 `doctrines`에 적는다.

결론 술어
* 추계로 한 처분이 적법하다: `EstimateOk w` (단서의 사유 + 계산 불능 + 시행령의 방법 + [법리] 합리성).
* 추계로 한 처분이 위법하다: `¬ EstimateOk w`, 또는 [법리]의 위법 사유 `Mixed w`·`ProcedureSkipped w`·`WrittenBar w`.
* 실지조사로 한 처분이 적법하다(추계로 했어야 한다는 주장을 배척): `ActualOk w` (본문: 장부·증빙을 근거로 했다).

`ProcedureSkipped`의 예외(`ProcedureExcused`)는 본문 요건과 따로 둔다. 예외가 없다는 것은 판결문에 문장이 없는 한
전제할 수 없기 때문이다. 사람 검토 전이다.
-/

namespace VJK.PIT.Estimate

/-! ## 원자 사실의 어휘 -/

/-- 세목. -/
inductive Tax
  /-- 소득세(소득세법 제80조, 구 소득세법 제118조~제120조). -/
  | income
  /-- 법인세(법인세법 제66조, 구 법인세법 제32조). -/
  | corporate
  deriving Repr, DecidableEq

/-- 과세관청이 금액(수입금액, 필요경비·소득금액)의 한 부분을 산정한 근거(사실).
어느 것이 실지조사이고 어느 것이 시행령이 둔 추계방법인지는 `Source.actual`, `IncomeListed`, `RevenueListed`가 정한다. -/
inductive Source
  /-- 납세자가 비치·기장한 장부. -/
  | books
  /-- 계약서·영수증·세금계산서 등 증빙서류. -/
  | vouchers
  /-- 납세자가 확인서·명세서로 확인해 준 금액. -/
  | confirmation
  /-- 금융기관 계좌의 입금액·출금액을 조사한 금액. -/
  | deposits
  /-- 납세자가 신고한 금액을 그대로 둔 부분. -/
  | reported
  /-- 판결문이 "실지조사하여"라고만 적고 근거 자료의 종류를 적지 않은 부분.
  실지조사인지 추계인지가 다투어진 쟁점에는 쓰지 않는다. -/
  | actualSurvey
  /-- 수입금액에 소득표준율(표준소득률)을 곱했다(구 소득세법 시행령 제169조 제2항, 소득세법 시행령 제143조 제3항 제1호
  [제17032호 개정 전], 구 법인세법 시행령 제93조 제2항 제1호, 법인세법 시행령 제104조 제2항 제1호 [제17457호 개정 전]). -/
  | standardRate
  /-- 기준경비율 방법(소득세법 시행령 제143조 제3항 제1호, 법인세법 시행령 제104조 제2항 제1호).
  증빙으로 확인되는 매입비용·임차료·인건비를 빼는 것은 이 방법의 산식 안에 있으므로 따로 `vouchers`로 적지 않는다. -/
  | baseRate
  /-- 단순경비율 방법(소득세법 시행령 제143조 제3항 제1호의2). -/
  | simpleRate
  /-- 동일업종의 다른 사업자(법인)의 소득금액을 참작했다(동업자권형. 소득세법 시행령 제143조 제3항 제2호,
  법인세법 시행령 제104조 제2항 제2호, 구 소득세법 시행령 제169조 제2항, 구 법인세법 시행령 제93조 제2항 제2호). -/
  | peer
  /-- 그 밖에 국세청장이 합리적이라고 인정한 방법(소득세법 시행령 제143조 제3항 제3호). -/
  | ntsOther
  /-- 수입금액: 동일업황의 다른 사업자의 수입금액을 참작했다(소득세법 시행령 제144조 제1항 제1호,
  법인세법 시행령 제105조 제1항 제1호). -/
  | peerRevenue
  /-- 수입금액: 국세청장이 정한 영업효율(1998년까지 사업효율)을 적용했다(같은 항 제2호). -/
  | efficiency
  /-- 수입금액: 국세청장이 조사한 생산수율을 적용했다(같은 항 제3호). -/
  | yield
  /-- 수입금액: 국세청장이 정한 원단위투입량·비용관계비율·상품회전율·매매총이익률·부가가치율을 적용했다(같은 항 제4호). -/
  | ntsRatio
  /-- 수입금액: 그 사업자 자신의 자료로 산정한 제2~4호의 비율을 적용했다(같은 항 제5호). -/
  | ownRatio
  /-- 수입금액: 국세청장이 정한 입회조사기준으로 계산했다(같은 항 제6호). -/
  | onSite
  /-- 위 어느 것도 아닌 간접 자료로 미루어 산정했다(다른 기관에 낸 회비에서 역산, 출처가 밝혀지지 않은 전산자료 등). -/
  | inference
  deriving Repr, DecidableEq

/-- 실지조사의 근거다.
* 법 제80조 제3항 본문(법인세법 제66조 제3항 본문): 장부나 그 밖의 증명서류.
* [법리] 납세자가 확인서로 확인해 준 금액을 근거로 한 과세는 실지조사다(98두1581).
* [법리] 금융기관 계좌 입금액을 조사해 총수입금액을 정하는 것은 적법한 실지조사방법이다(2002두12786, 2003두14284).
* 신고한 금액을 그대로 둔 부분, "실지조사하여"라고만 적힌 부분은 추계가 아닌 부분으로 다룬다. -/
def Source.actual : Source → Bool
  | .books | .vouchers | .confirmation | .deposits | .reported | .actualSurvey => true
  | _ => false

/-- 국세청장이 업종별로 정한 율·비율을 쓰는 방법이다(그 사업의 업종에 정해진 율인지가 문제된다). -/
def Source.usesOfficialRate : Source → Bool
  | .standardRate | .baseRate | .simpleRate | .efficiency | .yield | .ntsRatio => true
  | _ => false

/-- 소득세법 시행령 제143조 제4항 제2호 가·나·다목의 업종 구분. 어느 목인지는 그 과세기간의 조문 문언에 따른다
(한국표준산업분류 개정으로 여러 번 바뀌었다. `docs/pit80/versions.md` §3-4). -/
inductive Industry
  | ga
  | na
  | da
  deriving Repr, DecidableEq

/-- 한 쟁점(한 납세자의 한 처분)의 세계. 값 필드는 원자 사실, `Prop` 필드는 평가적 원시 술어다.
판례 파일의 `Findings`는 값 필드만, `Assessments`는 `Prop` 필드와 이 파일의 규칙 술어를 말한다. -/
structure World where
  -- 조문 버전을 정하는 사실
  /-- 판결문이 "구 소득세법(… 법률 제n호로 개정되기 전의 것)"(법인세 쟁점이면 구 법인세법)이라고 적은 n. 없으면 `none`. -/
  lawBefore : Option Nat
  /-- 판결문이 "구 소득세법 시행령(… 대통령령 제n호로 개정되기 전의 것)"(법인세 쟁점이면 구 법인세법 시행령)이라고 적은 n.
  부가가치세법 등 다른 법령의 표기는 옮기지 않는다. -/
  decreeBefore : Option Nat
  tax : Tax
  /-- 쟁점 과세기간(사업연도)의 개시일. 과세기간이 여럿이면 가장 이른 것. -/
  periodStart : Option Date
  /-- 쟁점 과세기간(사업연도)의 종료일. 과세기간이 여럿이면 가장 늦은 것. -/
  periodEnd : Option Date
  -- 처분의 산정 근거
  /-- 과세관청이 수입금액(총수입금액, 사업수입금액)을 산정한 근거. 부분마다 근거가 다르면 모두 적는다. -/
  revenueSources : List Source
  /-- 과세관청이 필요경비·손금(또는 수입금액에서 바로 소득금액)을 산정한 근거. 부분마다 근거가 다르면 모두 적는다.
  수입금액 전체에 소득률·경비율을 곱했으면 그 율 하나만 적는다. -/
  expenseSources : List Source
  -- 장부
  /-- 납세자가 그 과세기간의 과세표준 계산에 필요한 장부를 비치·기장했다. -/
  booksKept : Bool
  /-- 장부·증빙서류가 멸실되었다. -/
  booksLost : Bool
  -- 방법의 전제
  /-- 그 업종의 소득표준율(표준소득률, 기준경비율·단순경비율)이 결정되어 있지 않다. -/
  rateUndetermined : Bool
  /-- 단순경비율: 업종 구분. -/
  industry : Option Industry
  /-- 단순경비율: 그 과세기간에 새로 사업을 시작했다(제143조 제4항 제1호). -/
  newBusiness : Bool
  /-- 단순경비율: 직전 과세기간 수입금액(원). -/
  prevRevenue : Option Nat
  /-- 단순경비율: 그 과세기간 수입금액(원). -/
  curRevenue : Option Nat
  /-- 단순경비율: 제143조 제7항 각 호의 사업자다(제147조의2의 전문직 사업자, 현금영수증 미가맹 사업자 등). -/
  listedInPara7 : Bool
  -- 절차
  /-- 과세관청이 추계에 앞서 납세자가 낸 장부·증빙의 부당성을 지적하고 새 자료를 제출받아 실지조사를 해 보았다. -/
  supplementTried : Bool
  /-- 세무사 등이 확인한 조정계산서를 붙여 신고한 서면조사결정 대상 신고다(구 소득세법 제119조 제1항). -/
  writtenReturn : Bool
  -- 평가적 원시 술어
  /-- [평가] 장부·증빙서류의 중요한 부분이 미비 또는 허위다(제1호 후단). -/
  materiallyDeficient : Prop
  /-- [평가] 기장 내용이 시설규모·종업원수·원자재·상품·제품의 시가·각종 요금 등에 비추어 허위임이 명백하다(제2호). -/
  falseByScale : Prop
  /-- [평가] 기장 내용이 원자재사용량·전력사용량 그 밖의 조업상황에 비추어 허위임이 명백하다(제3호). -/
  falseByOperation : Prop
  /-- [평가] 장부나 그 밖의 증빙서류로 (추계한 금액의) 실액을 계산할 수 있다(법 제80조 제3항 단서, 시행령 제144조 제1항·제4항). -/
  computable : Prop
  /-- [평가] 장부·증빙의 멸실이 천재·지변 그 밖의 불가항력에 의한 것이다(동업자권형의 전제). -/
  forceMajeure : Prop
  /-- [평가] 참작한 다른 사업자가 기장이 가장 정확하다고 인정되는 동일업종 사업자다(소득금액 동업자권형). -/
  peerAccurate : Prop
  /-- [평가] 참작한 다른 사업자가 기장이 정당하다고 인정되어 기장으로 조사결정한 동일업황 사업자다(수입금액 추계 제1호). -/
  peerSimilar : Prop
  /-- [평가] 적용한 율(소득표준율·표준소득률·경비율, 국세청장이 정한 영업효율·생산수율·비율)이 그 사업의 업종에 정해진 율이다. -/
  rateFits : Prop
  /-- [평가] 그 방법의 산식을 법령이 정한 대로 적용했다. 산식에 있는 공제를 빠뜨리거나 산식에 없는 가산을 하지 않았다. -/
  formulaKept : Prop
  /-- [평가][법리] 추계의 방법과 내용이 실액을 반영할 수 있도록 합리적이고 타당하다. -/
  reasonable : Prop
  /-- [평가][법리] 부당성을 지적하고 새 자료를 받아 실지조사를 하더라도 과세표준과 세액을 결정할 수 없음이 명백하다. -/
  clearlyFutile : Prop
  /-- [평가][법리] 조정계산서가 근거 없이 허위·가공으로 작성되었음이 명백하거나, 수입금액이 처음부터 탈루되었음이 명백하거나,
  신고내용 자체로 탈루·오류가 객관적으로 명백하다. -/
  obviousOmission : Prop

/-! ## 조문 버전

판결문에 "제n호로 개정되기 전의 것" 표기가 있으면 그 공포번호로, 없으면 과세기간(사업연도)과 부칙 적용례로 버전을 고른다.
선고일은 쓰지 않는다. 날짜가 판결문에 없으면(`none`) 날짜 조건은 성립하지 않는 것으로 둔다(전제 없이 끌어내지 않는다). -/

/-- 날짜가 알려져 있고 `x` 이전(당일 포함)이다. -/
def onOrBefore (d : Option Date) (x : Date) : Prop :=
  match d with
  | some e => e ≤ x
  | none => False

/-- 날짜가 알려져 있고 `x` 이후(당일 포함)다. -/
def onOrAfter (d : Option Date) (x : Date) : Prop :=
  match d with
  | some s => x ≤ s
  | none => False

/-- 판결문 표기상 시행령이 개정 `amend`(대통령령 공포번호) 전의 것이다. -/
def decreeLacks (w : World) (amend : Nat) : Prop :=
  match w.decreeBefore with
  | some n => n ≤ amend
  | none => False

/-- 구 소득세법(법률 제4803호 전부개정 전) 체계: 실지조사결정(제118조)·서면조사결정(제119조)·추계조사결정(제120조).
부칙 제5조: 새 법 제80조는 1996. 1. 1. 이후 신고기한이 도래하는 분(1995년 귀속분)부터. -/
def OldIncomeLaw (w : World) : Prop :=
  w.tax = .income ∧
    ((match w.lawBefore with
      | some n => n ≤ 4803
      | none => False) ∨ onOrBefore w.periodEnd 19941231)

/-- 소득표준율(표준소득률) 방법이 시행령에 있다.
* 소득세: 2001년 귀속까지. 시행령 제17032호 부칙 제1조·제16조(제143조 개정은 2002. 1. 1. 시행, 그 뒤 발생 소득부터).
* 법인세: 2002. 1. 1. 전에 개시한 사업연도까지. 시행령 제17457호 부칙 제1조·제2조.
  개시일을 따로 받지 않으므로 종료일이 2001. 12. 31. 이전이면 충분한 것으로 둔다(2002년 중에 끝나는 사업연도는 표기로만 가른다). -/
def StdRateOn (w : World) : Prop :=
  match w.tax with
  | .income => decreeLacks w 17032 ∨ onOrBefore w.periodEnd 20011231
  | .corporate => decreeLacks w 17457 ∨ onOrBefore w.periodEnd 20011231

/-- 기준경비율 방법이 시행령에 있다. 소득세는 2002년 귀속부터(제17032호), 법인세는 2002. 1. 1. 이후 개시 사업연도부터(제17457호). -/
def BaseRateOn (w : World) : Prop := onOrAfter w.periodStart 20020101

/-- 단순경비율 적용대상자의 직전 과세기간 수입금액 기준(원). `d`는 과세기간 종료일.
2002~2003년 1억5천만·9천만·6천만, 2004~2005년 9천만·6천만·4천8백만(시행령 제17032호 부칙 제21조),
2006~2007년 7천2백만·4천8백만·3천6백만(제17032호 본문), 2008년부터 6천만·3천6백만·2천4백만(제19890호 부칙 제15조). -/
def prevLimit (d : Date) : Industry → Nat
  | .ga => if d ≤ 20031231 then 150000000 else if d ≤ 20051231 then 90000000
           else if d ≤ 20071231 then 72000000 else 60000000
  | .na => if d ≤ 20031231 then 90000000 else if d ≤ 20051231 then 60000000
           else if d ≤ 20071231 then 48000000 else 36000000
  | .da => if d ≤ 20031231 then 60000000 else if d ≤ 20051231 then 48000000
           else if d ≤ 20071231 then 36000000 else 24000000

/-- 그 과세기간 수입금액의 상한(시행령 제208조 제5항 제2호 각 목). -/
def curLimit : Industry → Nat
  | .ga => 300000000
  | .na => 150000000
  | .da => 75000000

/-- 단순경비율 적용대상자다(소득세법 시행령 제143조 제4항·제7항).
* 제4항 제1호 신규 사업자, 또는 제2호 직전 과세기간 수입금액이 업종별 기준에 미달.
  과세기간이 여럿이면 가장 늦은 종료일의 기준(가장 낮은 금액)으로 본다.
* 제4항 각 호 외의 부분: 2019. 1. 1. 이후 개시 과세기간부터 그 과세기간 수입금액이 제208조 제5항 제2호 금액에 미달해야 한다
  (제28637호 부칙 제1조 제3호·제13조).
* 제7항: 2008. 1. 1. 이후 개시 과세기간부터 각 호의 사업자는 제외한다(제19890호 부칙 제15조). -/
def SimpleEligible (w : World) : Prop :=
  (w.newBusiness = true ∨
    (match w.industry, w.prevRevenue, w.periodEnd with
     | some i, some r, some e => r < prevLimit e i
     | _, _, _ => False)) ∧
  (onOrBefore w.periodEnd 20181231 ∨
    (match w.industry, w.curRevenue with
     | some i, some c => c < curLimit i
     | _, _ => False)) ∧
  (w.listedInPara7 = false ∨ onOrBefore w.periodEnd 20071231)

/-! ## 추계 사유: 법 제80조 제3항 단서, 시행령 제143조 제1항 (법인세법 제66조 제3항 단서, 시행령 제104조 제1항)

구 소득세법 시행령 제169조 제1항, 구 법인세법 시행령 제93조 제1항도 같은 세 호다(`docs/pit80/versions.md` §3-2). -/

/-- 제1호: 필요한 장부와 증빙서류가 없거나 중요한 부분이 미비 또는 허위다.
[법리] 장부를 비치·기장하지 않았으면 증빙서류가 일부 있어도 이 호가 문제되고, 그 증빙서류로 실액을 계산할 수 있는지는
단서의 "계산할 수 없는 경우"(`computable`)에서 본다(90누4655, 84누49, 2006두16137).
[법리] 장부가 멸실되었으면 그 경위가 납세자 책임이 아니어도 이 호에 해당한다(95누2777). -/
def Item1 (w : World) : Prop :=
  w.booksKept = false ∨ w.booksLost = true ∨ w.materiallyDeficient

/-- 시행령이 정한 추계 사유(제1호~제3호)의 어느 하나가 있다. -/
def Ground (w : World) : Prop :=
  Item1 w ∨ w.falseByScale ∨ w.falseByOperation

/-- 법 제80조 제3항 단서(법인세법 제66조 제3항 단서)의 요건: 시행령이 정한 사유로 장부나 그 밖의 증빙서류에 의하여
소득금액을 계산할 수 없다.
[법리] 구법에서도 추계는 장부·증빙이 없거나 중요 부분이 미비·허위이고 달리 실액을 밝힐 방법이 없을 때에만 허용된다
(84누49, 90누4655). -/
def MayEstimate (w : World) : Prop :=
  Ground w ∧ ¬ w.computable

/-! ## 추계 방법: 시행령 제143조 제3항·제144조 제1항 (법인세법 시행령 제104조 제2항·제105조 제1항) -/

/-- 처분이 추계에 의한 것이다(산정 근거 가운데 실지조사의 근거가 아닌 것이 있다). -/
def Estimated (w : World) : Prop :=
  (w.revenueSources ++ w.expenseSources).any (fun s => !s.actual) = true

/-- 소득금액(필요경비)의 추계방법으로 시행령이 그 과세기간에 두고 있고, 그 방법의 전제가 갖추어졌다.
* 동업자권형: 율이 결정되지 않았거나 불가항력으로 장부·증빙이 멸실된 때에만 쓴다.
* 제3호(국세청장이 합리적이라고 인정하는 방법): 소득세 1995년 귀속부터(시행령 제14467호). 법인세에는 없다.
* 법인세의 폐업 소기업 단순경비율(법인세법 시행령 제104조 제2항 제3호)은 옮기지 않았다. -/
def IncomeListed (w : World) : Source → Prop
  | .standardRate => StdRateOn w
  | .baseRate => BaseRateOn w
  | .simpleRate => w.tax = .income ∧ BaseRateOn w ∧ SimpleEligible w
  | .peer => (w.rateUndetermined = true ∨ (w.booksLost = true ∧ w.forceMajeure)) ∧ w.peerAccurate
  | .ntsOther => w.tax = .income ∧ onOrAfter w.periodStart 19950101
  | _ => False

/-- 수입금액 추계 조문이 저장소에 추출되어 있는 과세기간이다. 소득세 1995년 귀속부터(시행령 제14467호 제144조),
법인세 1999. 1. 1. 이후 개시 사업연도부터(시행령 제15970호 제105조). 그 전의 수입금액 추계 조문은 확인하지 못했다. -/
def RevenueDecreeOn (w : World) : Prop :=
  match w.tax with
  | .income => onOrAfter w.periodStart 19950101
  | .corporate => onOrAfter w.periodStart 19990101

/-- 수입금액의 추계방법으로 시행령이 그 과세기간에 두고 있다(소득세법 시행령 제144조 제1항, 법인세법 시행령 제105조 제1항).
제5호·제6호는 소득세법 시행령 제15969호(1999. 1. 1. 시행)로 더해졌다. -/
def RevenueListed (w : World) : Source → Prop
  | .peerRevenue => RevenueDecreeOn w ∧ w.peerSimilar
  | .efficiency | .yield | .ntsRatio => RevenueDecreeOn w
  | .ownRatio | .onSite => onOrAfter w.periodStart 19990101
  | _ => False

/-- 업종별 율을 쓰는 방법이면 그 사업의 업종에 정해진 율을 썼다. 율을 쓰지 않는 방법만 썼으면 따질 것이 없다.
[법리] 표준소득률의 적용 범위는 문언대로 엄격하게 해석한다(2003두14284). -/
def RateOk (w : World) : Prop :=
  (w.revenueSources ++ w.expenseSources).all (fun s => !s.usesOfficialRate) = true ∨ w.rateFits

/-- 추계한 부분이 모두 시행령이 정한 방법이고("대통령령으로 정하는 바에 따라"), 그 내용대로 적용했다. -/
def MethodOk (w : World) : Prop :=
  Estimated w ∧
  (∀ s, s ∈ w.revenueSources → s.actual = true ∨ RevenueListed w s) ∧
  (∀ s, s ∈ w.expenseSources → s.actual = true ∨ IncomeListed w s) ∧
  RateOk w ∧ w.formulaKept

/-- 추계로 한 처분이 조사방법 면에서 적법하다.
* 법 제80조 제3항 단서(법인세법 제66조 제3항 단서): 사유가 있고 계산할 수 없으며(`MayEstimate`), 시행령의 방법에 따랐다(`MethodOk`).
* [법리] 추계 요건을 갖춘 것만으로는 부족하고 방법과 내용이 합리적이고 타당해야 한다(2008두7687, 2006두11576, 82누39, 83누71).

[법리]의 위법 사유(`Mixed`, `ProcedureSkipped`, `WrittenBar`)가 없다는 것은 여기에 넣지 않는다.
판결문에 문장이 없는 한 전제할 수 없기 때문이다. -/
def EstimateOk (w : World) : Prop :=
  MayEstimate w ∧ MethodOk w ∧ w.reasonable

/-! ## [법리] 추계 처분의 그 밖의 위법 사유 -/

/-- 한 목록 안에 실지조사 근거와 추계 근거가 섞여 있다. -/
def MixedIn (l : List Source) : Prop :=
  l.any (fun s => s.actual) = true ∧ l.any (fun s => !s.actual) = true

/-- [법리] 단일한 과세목적물에 실지조사와 추계조사를 혼합해 과세표준을 정했다(2005두14561, 84누216, 92누1353).
수입금액의 일부는 실지조사, 일부는 추계로 산정해 합산한 경우다.
[법리] 누락수입에 대응하는 필요경비·손금만을 따로 추계할 수도 없다(2002두2673, 85누1004, 2002두12786, 96누14418).
수입금액을 실지조사하고 그 전체에 소득률을 곱한 것, 수입금액을 추계하고 필요경비를 실지조사한 것(시행령 제144조 제4항,
2008두7687)은 혼합이 아니다. -/
def Mixed (w : World) : Prop :=
  MixedIn w.revenueSources ∨ MixedIn w.expenseSources

/-- [법리] 과세관청은 납세자가 낸 장부·증빙이 불성실해 보이면 부당성을 지적하고 새 자료를 받아 실지조사를 하고, 그래도
결정할 수 없을 때 비로소 추계해야 한다. 이 절차 없이 한 추계는 위법하다(79누408, 84누788, 86누721, 2004두8293). -/
def ProcedureSkipped (w : World) : Prop :=
  Estimated w ∧ w.supplementTried = false

/-- [법리] 위 절차를 거치더라도 결정할 수 없음이 명백하면 절차 없이 한 추계도 위법하지 않다(2004두8293, 97누10192).
`ProcedureSkipped`의 예외다. 예외가 없다는 것은 전제할 수 없으므로 따로 둔다. -/
def ProcedureExcused (w : World) : Prop :=
  w.clearlyFutile

/-- [법리] 구 소득세법 제119조의 서면조사결정 대상 신고는, 조정계산서가 허위·가공임이 명백하거나 탈루·오류가 객관적으로 명백한
경우가 아니면 신고내용을 부인하고 실지조사·추계조사로 결정하거나 경정할 수 없다(98두10615, 99두1861, 2001두4399).
구 소득세법 제119조와 구 시행령 제168조의2·제182조의2의 문언은 저장소에 없어 판결문의 인용으로만 확인했다.
2001두4399는 1995년 귀속분에도 이 법리를 적용했으나, 여기서는 판결문 표기나 1994년 귀속까지로 가른다. -/
def WrittenBar (w : World) : Prop :=
  OldIncomeLaw w ∧ w.writtenReturn = true ∧ ¬ w.obviousOmission

/-! ## 실지조사 처분: 법 제80조 제3항 본문 (법인세법 제66조 제3항 본문) -/

/-- 수입금액을 모두 실지조사의 근거로 산정했다. -/
def RevenueActual (w : World) : Prop :=
  w.revenueSources ≠ [] ∧ w.revenueSources.all (fun s => s.actual) = true

/-- 필요경비·손금을 모두 실지조사의 근거로 산정했다. -/
def ExpenseActual (w : World) : Prop :=
  w.expenseSources ≠ [] ∧ w.expenseSources.all (fun s => s.actual) = true

/-- 실지조사로 한 처분이 조사방법 면에서 적법하다: 결정·경정이 장부나 그 밖의 증빙서류를 근거로 했다(본문).
[법리] 실지조사로 누락수입과 대응 경비를 인정한 것이면 실지조사결정이 불가능하다고 할 수 없어 추계할 수 없고,
인정되지 않은 필요경비는 납세자가 증명해야 하며 그 공제를 위해 추계할 수는 없다(2002두12786, 96누14418, 2001두4399,
2006두9535). 그래서 납세자가 주장하는 추가 경비의 증빙이 없다는 사정은 이 정의에 나오지 않는다. -/
def ActualOk (w : World) : Prop :=
  RevenueActual w ∧ ExpenseActual w

/-! ## 규칙에 관한 일반 정리 -/

/-- 다른 증빙으로 실액을 계산할 수 있으면 추계는 적법하지 않다. -/
theorem not_ok_of_computable (w : World) (h : w.computable) : ¬ EstimateOk w :=
  fun e => e.1.2 h

/-- 추계 사유가 없으면 추계는 적법하지 않다. -/
theorem not_ok_of_no_ground (w : World) (h : ¬ Ground w) : ¬ EstimateOk w :=
  fun e => h e.1.1

/-- 단서의 요건을 갖추지 못했으면 추계는 적법하지 않다. -/
theorem not_ok_of_not_may (w : World) (h : ¬ MayEstimate w) : ¬ EstimateOk w :=
  fun e => h e.1

/-- 산식을 법령이 정한 대로 적용하지 않았으면 추계는 적법하지 않다. -/
theorem not_ok_of_formula (w : World) (h : ¬ w.formulaKept) : ¬ EstimateOk w :=
  fun e => h e.2.1.2.2.2.2

/-- 그 업종에 정해진 율이 아닌 율을 썼으면 추계는 적법하지 않다. -/
theorem not_ok_of_rate (w : World) (h : ¬ RateOk w) : ¬ EstimateOk w :=
  fun e => h e.2.1.2.2.2.1

/-- 시행령이 정한 방법이 아니면 추계는 적법하지 않다. -/
theorem not_ok_of_not_method (w : World) (h : ¬ MethodOk w) : ¬ EstimateOk w :=
  fun e => h e.2.1

/-- 방법이 합리적이고 타당하지 않으면 추계는 적법하지 않다. -/
theorem not_ok_of_unreasonable (w : World) (h : ¬ w.reasonable) : ¬ EstimateOk w :=
  fun e => h e.2.2

/-- 소득금액을 추계한 근거 가운데 시행령에 없는 것이 있으면 방법 요건을 갖추지 못한다. -/
theorem not_method_of_expense (w : World) (s : Source) (hs : s ∈ w.expenseSources)
    (ha : s.actual = false) (hl : ¬ IncomeListed w s) : ¬ MethodOk w :=
  fun m => (m.2.2.1 s hs).elim (fun h => by simp [ha] at h) hl

/-- 수입금액을 추계한 근거 가운데 시행령에 없는 것이 있으면 방법 요건을 갖추지 못한다. -/
theorem not_method_of_revenue (w : World) (s : Source) (hs : s ∈ w.revenueSources)
    (ha : s.actual = false) (hl : ¬ RevenueListed w s) : ¬ MethodOk w :=
  fun m => (m.2.1 s hs).elim (fun h => by simp [ha] at h) hl

/-- 요건을 모두 갖추면 추계는 적법하다. -/
theorem ok_intro (w : World) (hg : Ground w) (hc : ¬ w.computable) (hm : MethodOk w) (hr : w.reasonable) :
    EstimateOk w :=
  ⟨⟨hg, hc⟩, hm, hr⟩

/-- 모델을 적을 때 쓰는 기본값. 필요한 필드만 `{ World.base with … }`로 바꾼다. -/
def World.base : World where
  lawBefore := none
  decreeBefore := none
  tax := .income
  periodStart := none
  periodEnd := none
  revenueSources := []
  expenseSources := []
  booksKept := true
  booksLost := false
  rateUndetermined := false
  industry := none
  newBusiness := false
  prevRevenue := none
  curRevenue := none
  listedInPara7 := false
  supplementTried := true
  writtenReturn := false
  materiallyDeficient := False
  falseByScale := False
  falseByOperation := False
  computable := False
  forceMajeure := False
  peerAccurate := False
  peerSimilar := False
  rateFits := False
  formulaKept := False
  reasonable := False
  clearlyFutile := False
  obviousOmission := False

end VJK.PIT.Estimate
