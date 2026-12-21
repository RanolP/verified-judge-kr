import VerifiedJudgeKr.Basic

/-!
# 추계과세의 요건과 방법 (소득세법 제80조 제3항·시행령 제143조·제144조, 법인세법 제66조 제3항·시행령 제104조·제105조)

조문 원문은 `data/statutes/소득세법/법률/제80조/`, `소득세법/시행령/제143조/`·`제144조/`, `법인세법/법률/제66조/`,
`법인세법/시행령/제104조/`·`제105조/`, 구법은 `소득세법/법률/제118조~제120조/`·`제127조/`, `소득세법/시행령/제169조/`,
`법인세법/법률/제32조/`, `법인세법/시행령/제93조/`. 버전표와 무시할 파일 목록은 `docs/pit80/versions.md`.

질문: 소득세·법인세 과세표준을 추계로 결정·경정한 처분이 조사방법(추계 사유·절차·방법) 면에서 적법한가.
처분이 실지조사인 경우에는 '추계로 했어야 한다'는 주장의 당부를 본다.

- 본문(근거과세): 결정·경정은 장부나 그 밖의 증명서류를 근거로 한다.
- 단서(추계): 시행령이 정한 사유(1. 장부·증빙이 없거나 중요한 부분이 미비·허위, 2. 시설규모 등에 비추어 기장이 허위임이 명백,
  3. 조업상황에 비추어 기장이 허위임이 명백)로 소득금액을 계산할 수 없으면 시행령이 정한 방법으로 추계할 수 있다.
- 방법: 소득세는 2001년 귀속까지 표준소득률, 2002년 귀속부터 기준경비율·단순경비율(시행령 제17032호 부칙 제1조·제16조),
  법인세는 2002. 1. 1. 이후 개시 사업연도부터 기준경비율(시행령 제17457호 부칙 제2조). 단순경비율 적용대상자는 수입금액 기준으로 계산한다.

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
기준일 `date`는 과세기간(사업연도) 종료일이고, 판결문에서 알 수 없으면 `none`(날짜 조건을 따지지 않는다).
-/

namespace VJK.PIT.Estimate

inductive Tax | income | corporate
  deriving Repr, DecidableEq

/-- 추계방법. `revenueStatutory`는 수입금액 추계 중 국세청장이 정한 비율·동일업황 사업자 참작(소득세법 시행령 제144조 제1항
제1~4호, 법인세법 시행령 제105조 제1항 제1~4호), `revenueOwnRatio`는 당해 사업자 자신의 자료로 산정한 비율(제5호),
`onSite`는 입회조사기준(제6호), `ntsOther`는 기타 국세청장이 합리적이라고 인정하는 방법(소득세법 시행령 제143조 제3항 제3호). -/
inductive Method
  | standardRate | baseExpenseRate | simpleExpenseRate | peer
  | revenueStatutory | revenueOwnRatio | onSite | ntsOther | nonStatutory
  deriving Repr, DecidableEq

/-- 소득세법 시행령 제143조 제4항 제2호 가·나·다목의 업종 구분. -/
inductive Industry | ga | na | da
  deriving Repr, DecidableEq

structure Facts where
  /-- 과세기간(사업연도) 종료일 YYYYMMDD. 여러 과세기간이면 가장 이른 것. -/
  date : Option Nat := none
  tax : Option Tax := none
  /-- 처분을 추계로 산정했는가. `none`이면 추계로 본다. -/
  byEstimate : Option Bool := none
  /-- 추계 사유 제1호: 장부·증빙이 없거나 중요한 부분이 미비·허위. -/
  booksMissing : Option Bool := none
  /-- 추계 사유 제2호. -/
  falseByScale : Option Bool := none
  /-- 추계 사유 제3호. -/
  falseByUsage : Option Bool := none
  /-- 다른 증빙·자료로 소득 실액을 계산할 수 있는가. -/
  otherEvidence : Option Bool := none
  /-- 추계 전에 부당성을 지적하고 새 자료를 받아 실지조사를 시도했는가. -/
  supplementTried : Option Bool := none
  /-- 그런 절차를 거쳐도 결정할 수 없음이 명백한가. -/
  clearlyFutile : Option Bool := none
  /-- 서면조사결정 대상 신고인가(구 소득세법 제119조). -/
  writtenReview : Option Bool := none
  /-- 조정계산서의 허위·가공, 수입금액 탈루, 신고내용 자체의 탈루·오류가 명백한가. -/
  obviousError : Option Bool := none
  /-- 같은 과세표준의 일부는 실지조사, 일부는 추계로 산정해 합산했는가. -/
  mixed : Option Bool := none
  /-- (실지조사 처분) 추계 요구의 범위가 누락수입에 대응하는 필요경비·손금뿐인가. -/
  expenseOnly : Option Bool := none
  method : Option Method := none
  /-- 동업자권형의 전제: 소득률(경비율)이 결정되지 않았거나 불가항력으로 장부가 멸실되었는가. -/
  peerCondition : Option Bool := none
  /-- 법령이 정한 내용대로(해당 업종의 율, 공제·가산 항목) 적용했는가. -/
  perStatute : Option Bool := none
  /-- 판결이 추계방법의 합리성·타당성을 인정했는가. -/
  reasonable : Option Bool := none
  industry : Option Industry := none
  newBusiness : Option Bool := none
  /-- 직전 과세기간 수입금액(원). -/
  prevRevenue : Option Nat := none
  /-- 해당 과세기간 수입금액(원). -/
  curRevenue : Option Nat := none
  /-- 단순경비율 적용 배제 사업자(시행령 제143조 제7항)인가. -/
  excluded : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def isT (x : Option Bool) : Bool := x == some true
def isF (x : Option Bool) : Bool := x == some false

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- 추계 사유(소득세법 시행령 제143조 제1항, 법인세법 시행령 제104조 제1항, 구 소득세법 시행령 제169조 제1항,
구 법인세법 시행령 제93조 제1항 각 호). 세 호 가운데 하나라도 인정되면 충족, 판결이 어느 호도 판단하지 않았으면 다툼 없음,
인정된 호 없이 부정된 호만 있으면 불충족. -/
def groundMet (f : Facts) : Bool :=
  isT f.booksMissing || isT f.falseByScale || isT f.falseByUsage
    || (!isF f.booksMissing && !isF f.falseByScale && !isF f.falseByUsage)

/-- 단순경비율 적용대상자의 직전 과세기간 수입금액 기준(원). 과세기간 종료일 `d` 기준.
2002~2003년 1억5천만·9천만·6천만, 2004~2005년 9천만·6천만·4천8백만(시행령 제17032호 부칙 제21조),
2006~2007년 7천2백만·4천8백만·3천6백만(제17032호 본문), 2008년부터 6천만·3천6백만·2천4백만(제19890호 부칙 제15조). -/
def prevLimit (d : Nat) : Industry → Nat
  | .ga => if d ≤ 20031231 then 150000000 else if d ≤ 20051231 then 90000000 else if d ≤ 20071231 then 72000000 else 60000000
  | .na => if d ≤ 20031231 then 90000000 else if d ≤ 20051231 then 60000000 else if d ≤ 20071231 then 48000000 else 36000000
  | .da => if d ≤ 20031231 then 60000000 else if d ≤ 20051231 then 48000000 else if d ≤ 20071231 then 36000000 else 24000000

/-- 해당 과세기간 수입금액 상한(시행령 제208조 제5항 제2호 각 목: 3억·1억5천만·7천5백만).
2019. 1. 1. 이후 개시하는 과세기간부터 요구한다(제28637호 부칙 제1조 제3호·제13조). -/
def curLimit : Industry → Nat
  | .ga => 300000000
  | .na => 150000000
  | .da => 75000000

/-- 단순경비율 적용대상자(소득세법 시행령 제143조 제4항·제7항). 필요한 사실이 없으면 `none`. -/
def simpleEligible (f : Facts) (d : Nat) : Option Bool :=
  if isT f.excluded && decide (d ≥ 20080101) then some false
  else
    let cur : Option Bool :=
      if d ≥ 20190101 then
        match f.industry, f.curRevenue with
        | some i, some r => some (decide (r < curLimit i))
        | _, _ => none
      else some true
    let base : Option Bool :=
      match f.newBusiness with
      | some true => some true
      | _ =>
        match f.industry, f.prevRevenue with
        | some i, some r => some (decide (r < prevLimit d i))
        | _, _ => none
    and2 cur base

/-- 그 과세기간에 법령이 그 추계방법을 두고 있었는가. 기준일이 없으면 날짜 조건은 따지지 않는다.
법인세의 표준소득률·기준경비율 경계는 '2002. 1. 1. 이후 개시하는 사업연도'인데 사업연도 개시일을 입력받지 않으므로
종료일 2002. 1. 1.~2002. 12. 30.은 양쪽 다 허용한다. 법인세의 단순경비율(폐업한 소기업, 법인세법 시행령 제104조 제2항 제3호,
2004. 1. 1. 이후 추계결정·경정하는 분부터)은 적용 기준이 처분일이고 폐업·소기업 요건을 입력받지 않으므로 날짜를 따지지 않는다. -/
def methodAvailable (f : Facts) : Method → Bool
  | .nonStatutory => false
  | .standardRate =>
    match f.date with
    | none => true
    | some d => if f.tax = some .income then decide (d ≤ 20011231) else decide (d ≤ 20021230)
  | .baseExpenseRate =>
    match f.date with
    | none => true
    | some d => decide (d ≥ 20020101)
  | .simpleExpenseRate =>
    match f.date with
    | none => true
    | some d =>
      if f.tax = some .corporate then true
      else decide (d ≥ 20020101) && (simpleEligible f d).getD true
  | .peer => !isF f.peerCondition
  | .revenueStatutory => true
  | .revenueOwnRatio | .onSite =>
    match f.date with
    | none => true
    | some d => !(f.tax = some .income && decide (d ≥ 19950101) && decide (d ≤ 19981231))
  | .ntsOther => !(f.tax = some .corporate)

/-- 추계방법이 법령이 둔 방법이고 그 내용대로 적용되었는가. -/
def methodOk (f : Facts) : Bool :=
  match f.method with
  | none => !isF f.perStatute
  | some m => methodAvailable f m && !isF f.perStatute

/-- 문언 그대로. 실지조사 처분은 장부·증빙을 근거로 해야 하고(본문), 추계 처분은 시행령의 사유와 방법을 갖추면 된다(단서). -/
def literal (f : Facts) : Verdict :=
  if isF f.byEstimate then
    if isT f.booksMissing then .unlawful else .lawful
  else if groundMet f && methodOk f then .lawful
  else .unlawful

/-- 보정용 판례 법리를 반영한 판단. `literal`과 다른 지점:
1. 서면조사결정 대상 신고는 허위·가공이나 탈루·오류가 명백한 경우에만 실지조사·추계조사로 결정·경정할 수 있다
   (대법원 98두10615, 99두1861, 2001두4399).
2. 실지조사 처분: 장부가 없어도 다른 자료로 실액을 계산할 수 있으면 실지조사가 적법하고(2006두16137, 2002두12786),
   누락수입에 대응하는 필요경비만을 위해 추계할 수는 없다(2001두4399, 2002두2673, 2002두12786, 2006두9535).
3. 추계 처분: 추계 사유가 있어도 다른 증빙으로 실액을 계산할 수 있으면 추계할 수 없다(2006두16137).
4. 단일한 과세목적물에 실지조사와 추계를 혼합하면 위법하다(2005두14561).
5. 추계방법은 합리적이고 타당해야 한다(2006두11576, 2008두7687).
6. 부당성을 지적하고 새 자료를 받아 실지조사를 해 보는 절차 없이 한 추계는 위법하다. 다만 그 절차를 거쳐도 결정할 수 없음이
   명백하면 그렇지 않다(2004두8293). 명백한지 판결이 판단하지 않았으면 판단 유보. -/
def calibrated (f : Facts) : Verdict :=
  if isT f.writtenReview && isF f.obviousError then .unlawful
  else if isF f.byEstimate then
    if isT f.booksMissing && !isT f.otherEvidence && !isT f.expenseOnly then .unlawful else .lawful
  else if !groundMet f || isT f.otherEvidence then .unlawful
  else if isT f.mixed then .unlawful
  else if !methodOk f || isF f.reasonable then .unlawful
  else if isF f.supplementTried then
    if isT f.clearlyFutile then .lawful
    else if isF f.clearlyFutile then .unlawful
    else .undetermined
  else .lawful

end VJK.PIT.Estimate
