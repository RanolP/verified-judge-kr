import VerifiedJudgeKr.Basic

/-!
# 상속세 과세가액 (상속세 및 증여세법 제13조·제14조·제15조)

조문 원문은 `data/statutes/상속세및증여세법/법률/제13조/`, `제14조/`, `제15조/`,
`data/statutes/상속세및증여세법/시행령/제9조/`(공과금·장례비용), `제10조/`(채무의 입증방법), `제11조/`(추정상속재산의 범위).
버전표와 부칙 적용례는 `docs/inh13/versions.md`.

질문: 상속세 과세가액 산정(사전증여재산 합산, 상속개시 전 처분재산·부담채무의 상속 추정, 공과금·장례비용·채무 공제)에 관한
과세관청의 처분이 그 항목에 관하여 적법한가.
`lawful`은 "그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나, 공제를 부인한 것이 정당하다)",
`unlawful`은 "그 항목 때문에 처분이 (적어도 일부) 위법하다".

쟁점 종류(`Kind`)
- `giftAdd`  제13조: 사전증여재산가액의 가산. 기간(상속인 10년·비상속인 5년, 1998. 12. 31. 이전 증여분은 5년·3년)을 날짜로 계산한다.
- `presumed` 제15조 제1항: 처분재산·인출금·부담채무의 상속 추정. 1년 2억 원(2000. 1. 1. 이후 상속개시분은 2년 5억 원 추가)과
  시행령 제11조 제4항의 "20%와 2억 원 중 적은 금액" 기준을 금액으로 계산한다.
- `deduction` 제14조: 공과금·장례비용·채무 공제. 비거주자의 담보 종류(제2항 제2호)는 버전별로, 장례비용 한도는 금액으로 계산한다.

상속개시일은 구간 `[deathLo, deathHi]`로 받는다. 판결이 상속개시일을 적으면 두 값이 같고, 적지 않으면
판결의 "구 법(… 개정되기 전의 것)" 표기와 선고일에서 상한·하한만 정해진다(`scripts/inh13/tsv_from_extract.py`).
1996. 12. 31. 이전 상속개시분(구 상속세법 제4조·제7조의2)은 원문을 확보하지 못해 기간·금액을 계산하지 않고
판결의 하위 판단(`withinPeriod`, `thresholdMet`)을 그대로 쓴다.

판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.Gift.EstateBase

inductive Kind | giftAdd | presumed | deduction
  deriving Repr, DecidableEq

/-- 공제 항목. -/
inductive Item
  | publicCharge  -- 공과금
  | funeral       -- 장례비용
  | debt          -- 피상속인이 주채무자인 채무
  | guaranty      -- 연대보증채무·물상보증 책임
  | giftDebt      -- 증여채무(증여계약상 이행의무)
  deriving Repr, DecidableEq

/-- 채무를 담보·보전하는 수단(비거주자 제14조 제2항 제2호). -/
inductive Security
  | lien | pledge | mortgage              -- 유치권·질권·저당권(1997~)
  | jeonse | lease | transferSecurity     -- 전세권·임차권·양도담보권(2004. 1. 1.~, 법률 제7010호)
  | movableSecurity                       -- 동산·채권 등의 담보에 관한 법률에 따른 담보권(2012. 6. 11.~, 법률 제10366호)
  | attachment                            -- 가압류·압류로 보전되었을 뿐
  | unsecured
  deriving Repr, DecidableEq

structure Facts where
  kind : Kind
  /-- 상속개시일(YYYYMMDD)의 하한·상한. 판결이 날짜를 적으면 같은 값. -/
  deathLo : Nat := 0
  deathHi : Nat := 99991231
  /-- 피상속인이 거주자인가. -/
  resident : Option Bool := none
  -- 제13조 (giftAdd), 증여채무(giftDebt)
  /-- 세법상 증여시기(증여의제·증여추정 포함), 증여채무는 증여계약일. -/
  giftDate : Option Nat := none
  /-- 수증자가 상속개시 당시 상속인인가. -/
  doneeHeir : Option Bool := none
  /-- 피상속인이 증여한 사실이 인정되는가. -/
  giftProven : Option Bool := none
  /-- 날짜가 없을 때: 판결이 인정한 '법정 합산기간 이내' 여부. -/
  withinPeriod : Option Bool := none
  /-- (비거주자) 증여재산이 국내에 있는 재산인가. 제13조 제2항. -/
  domestic : Option Bool := none
  /-- 제13조 제3항이 가산 대상에서 뺀 재산(공익법인 출연재산, 합산배제증여재산 등)인가. 판단을 입력으로 받는다. -/
  excluded : Option Bool := none
  /-- 제14조의 공과금·장례비용·채무 합계가 상속재산가액을 넘는가. -/
  deficit : Option Bool := none
  /-- 처분이 그 초과액(음수 잔액)을 없는 것으로 보고 증여재산가액 전부를 과세가액으로 삼았는가. -/
  floored : Option Bool := none
  -- 제15조 제1항 (presumed)
  /-- 상속개시 전 1년 이내 재산종류별 처분·인출 금액 또는 부담채무 합계(원). -/
  amt1y : Option Nat := none
  /-- 그 1년 동안 같은 계좌 등에 다시 예입된 금액(인출금과 무관하게 따로 조성된 것으로 확인된 금액은 뺀 것). -/
  back1y : Option Nat := none
  /-- 상속개시 전 2년 이내 금액. -/
  amt2y : Option Nat := none
  back2y : Option Nat := none
  /-- 용도가 입증되지 않은 금액(원). -/
  unexplained : Option Nat := none
  /-- 처분이 추정상속재산으로 과세가액에 넣은 금액(원). -/
  included : Option Nat := none
  /-- 금액이 없을 때: 판결이 인정한 '법정 기간 안 법정 금액 이상' 여부. -/
  thresholdMet : Option Bool := none
  /-- 금액이 없을 때: 용도가 객관적으로 명백하다고 인정되었는가. -/
  usageClear : Option Bool := none
  -- 제14조 (deduction)
  item : Option Item := none
  /-- 처분이 그 금액을 이미 공제하였는가(처분의 내용). -/
  officeDeducted : Option Bool := none
  /-- 상속개시 당시 피상속인이 그 채무·공과금을 부담한 사실이 증거로 인정되는가. -/
  proven : Option Bool := none
  /-- 금융기관 대출계약의 채무자 명의가 피상속인인가. -/
  namedBorrower : Option Bool := none
  /-- 대출계약이 통정허위표시이거나 채무 귀속에 관한 별도 약정이 인정되는가. -/
  sham : Option Bool := none
  /-- (보증) 상속개시 당시 주채무자가 변제불능이어서 구상하여도 변제받을 가능성이 없다고 인정되는가. -/
  principalInsolvent : Option Bool := none
  /-- (보증) 상속개시 뒤 채권자의 이행청구 판결이 확정되고 구상하여도 변제받을 가능성이 없게 되었는가. -/
  laterFixed : Option Bool := none
  /-- 다투는 처분이 후발적 경정청구에 대한 거부처분인가. -/
  refusal : Option Bool := none
  security : Option Security := none
  /-- (비거주자) 국내 사업장의 장부로 확인되는 사업상 공과금·채무인가. -/
  businessBooks : Option Bool := none
  /-- (비거주자 공과금) 당해 상속재산에 관한 것인가. -/
  relatesAsset : Option Bool := none
  /-- 장례에 직접 든 금액(봉안시설·자연장지 사용료 제외, 원). -/
  funeralSpent : Option Nat := none
  /-- 봉안시설(납골시설)·자연장지 사용에 든 금액(원). -/
  shrineSpent : Option Nat := none
  /-- 처분이 장례비용으로 공제한 금액(원). -/
  funeralAllowed : Option Nat := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def or2 : Option Bool → Option Bool → Option Bool
  | some true, _ => some true
  | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def not1 : Option Bool → Option Bool
  | some b => some (!b)
  | none => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

/-- 상속개시일이 `d` 이후인가(구간으로 확정될 때만). -/
def geq (f : Facts) (d : Nat) : Option Bool :=
  if f.deathLo ≥ d then some true else if f.deathHi < d then some false else none

def deathExact (f : Facts) : Option Nat := if f.deathLo = f.deathHi then some f.deathLo else none

/-! ## 제13조: 사전증여재산 -/

/-- 합산기간(년). 법률 제5582호(1999. 1. 1. 시행)가 5년·3년을 10년·5년으로 늘렸고,
부칙 제4항은 시행 전 증여분에 종전 기간을 적용한다. 그래서 기간은 증여일로 갈린다. -/
def yearsFor (gift : Nat) (heir : Bool) : Nat :=
  if gift < 19990101 then (if heir then 5 else 3) else (if heir then 10 else 5)

/-- 증여일이 상속개시일 전 `n`년 이내인가. -/
def withinYears (death gift n : Nat) : Bool :=
  decide (gift ≤ death) && decide (death ≤ gift + n * 10000)

/-- 합산기간 이내인가. 두 날짜가 다 있고 1997. 1. 1. 이후 상속개시분이면 계산하고, 아니면 판결의 판단을 쓴다. -/
def periodOk (f : Facts) : Option Bool :=
  match deathExact f, f.giftDate with
  | some d, some g =>
    if d < 19970101 then f.withinPeriod
    else match f.doneeHeir with
      | some h => some (withinYears d g (yearsFor g h))
      | none =>
        if withinYears d g (yearsFor g false) then some true
        else if !withinYears d g (yearsFor g true) then some false
        else f.withinPeriod
  | _, _ => f.withinPeriod

/-- 제13조 제1항·제2항·제3항: 가산 대상인 증여재산인가. -/
def addable (f : Facts) : Bool :=
  f.giftProven.getD true && (periodOk f).getD true && !(f.excluded.getD false)
    && (f.resident != some false || f.domestic.getD true)

/-- 제13조 제1항 후문(법률 제11609호, 2013. 1. 1. 이후 상속개시분): 제14조 금액이 상속재산가액을 넘으면 초과액은 없는 것으로 본다.
그 전에는 그런 규정이 없어 음수 잔액에 증여재산가액을 더한다(문언, 2006두9207이 확인). -/
def floorOk (f : Facts) : Option Bool :=
  if f.floored == some true && f.deficit != some false then geq f 20130101 else some true

def giftVerdict (f : Facts) : Verdict :=
  if !addable f then .unlawful else toVerdict (floorOk f)

/-! ## 제15조 제1항: 처분재산·부담채무의 상속 추정 -/

def net (a b : Option Nat) : Option Nat := a.map (· - b.getD 0)

/-- 금액 기준: 1년 이내 2억 원 이상, 2000. 1. 1. 이후 상속개시분(법률 제6048호)은 2년 이내 5억 원 이상도.
예금 인출은 같은 기간 재입금액을 뺀 금액(시행령 제11조 제1항 제2호). -/
def threshold (f : Facts) : Option Bool :=
  if f.deathLo < 19970101 then some (f.thresholdMet.getD true)
  else
    let p1 := (net f.amt1y f.back1y).map (fun n => decide (n ≥ 200000000))
    let p2 := match geq f 20000101 with
      | some false => some false
      | g => and2 g ((net f.amt2y f.back2y).map (fun n => decide (n ≥ 500000000)))
    match or2 p1 p2 with
    | some b => some b
    | none => match f.thresholdMet with
      | some b => some b
      | none => if f.amt1y.isSome || f.amt2y.isSome then none else some true

/-- 기준에 걸린 기간의 금액(재입금 차감 후). -/
def baseAmount (f : Facts) : Option Nat :=
  match net f.amt1y f.back1y, net f.amt2y f.back2y with
  | some a, some b => some (if a ≥ 200000000 then a else b)
  | some a, none => some a
  | none, some b => some b
  | none, none => none

/-- 시행령 제11조 제4항: 입증되지 않은 금액이 '그 금액의 20%와 2억 원 중 적은 금액'에 못 미치면 추정하지 않는다. -/
def cutOf (base : Nat) : Nat := min (base * 20 / 100) 200000000

/-- 용도가 객관적으로 명백하지 않아 추정이 서는가. -/
def unclear (f : Facts) : Bool :=
  if f.deathLo < 19970101 then
    (match f.usageClear with | some b => !b | none => f.unexplained != some 0)
  else match f.unexplained with
  | some u => (match baseAmount f with
    | some b => decide (u ≥ cutOf b) && decide (u > 0)
    | none => decide (u > 0))
  | none => f.usageClear != some true

/-- 추정상속재산으로 넣을 수 있는 금액의 상한. 2003. 1. 1. 이후 상속개시분(대통령령 제17828호)은 위 기준금액을 뺀다. -/
def allowedMax (f : Facts) : Option Nat :=
  match f.unexplained, baseAmount f with
  | some u, some b => (match geq f 20030101 with
    | some true => some (u - cutOf b)
    | some false => some u
    | none => none)
  | _, _ => none

def presumedVerdict (f : Facts) : Verdict :=
  match threshold f with
  | some false => .unlawful
  | none => .undetermined
  | some true =>
    if !unclear f then .unlawful
    else match f.included, f.unexplained with
      | some inc, some u =>
        if f.deathLo < 19970101 then .lawful
        else match allowedMax f with
          | some m => if inc ≤ m then .lawful else .unlawful
          | none => if inc ≤ u - (match baseAmount f with | some b => cutOf b | none => 0) then .lawful
                    else if inc > u then .unlawful else .undetermined
      | _, _ => .lawful

/-! ## 제14조: 공과금·장례비용·채무 -/

/-- 비거주자 제14조 제2항 제2호의 담보 종류(버전별). -/
def securedOk (f : Facts) : Security → Option Bool
  | .lien | .pledge | .mortgage => some true
  | .jeonse | .lease | .transferSecurity => geq f 20040101
  | .movableSecurity => geq f 20120611
  | .attachment | .unsecured => some false

/-- 피상속인의 채무인가. `calibrated`: 금융기관 대출은 통정허위표시 등 특별한 사정이 없으면 계약상 대출명의자가 채무자다.
상속인이 원리금을 갚아 왔다는 등 내부 사정은 채무의 귀속을 바꾸지 않는다 (2008두13569). -/
def exists_ (calibrated : Bool) (f : Facts) : Bool :=
  if calibrated && f.namedBorrower == some true then f.sham != some true
  else f.proven.getD true

/-- 증여채무는 합산기간 안에 진 것이면 공제하지 않는다(제14조 제1항 제3호 괄호). -/
def giftDebtOk (f : Facts) : Bool := f.proven.getD true && !((periodOk f).getD true)

/-- 보증채무. 문언은 '채무'라고만 한다. `calibrated`: 공제되는 채무는 상속개시 당시 피상속인이 종국적으로 부담하여 이행하여야 할
것이 확실한 채무이므로, 보증채무는 주채무자가 변제불능이어서 구상하여도 변제받을 가능성이 없다고 인정될 때만 공제하고,
그 증명책임은 납세의무자에게 있다 (2003두9886, 2005두5604). 상속개시 뒤 이행판결이 확정되고 구상 가능성이 없게 되면
후발적 경정청구 사유가 되므로 그 거부처분은 위법하다 (2008두10133). -/
def guarantyOk (calibrated : Bool) (f : Facts) : Bool :=
  f.proven.getD true &&
    (!calibrated || f.principalInsolvent == some true || (f.refusal == some true && f.laterFixed == some true))

/-- 항목별 공제 요건(거주자 기준). -/
def itemOk (calibrated : Bool) (f : Facts) : Bool :=
  match f.item with
  | some .guaranty => guarantyOk calibrated f
  | some .giftDebt => giftDebtOk f
  | some .publicCharge | some .funeral => f.proven.getD true
  | some .debt | none => exists_ calibrated f

/-- 비거주자의 제한(제14조 제2항): 당해 상속재산에 관한 공과금, 담보된 채무, 국내 사업장 장부로 확인되는 사업상 공과금·채무만. -/
def nonResidentOk (f : Facts) : Option Bool :=
  match f.item with
  | some .funeral => some false
  | some .publicCharge => some (f.relatesAsset.getD true || f.businessBooks == some true)
  | _ => or2 (match f.security with | some s => securedOk f s | none => some true) (some (f.businessBooks == some true))

/-- 장례비용 한도(시행령 제9조 제2항): 직접 비용은 500만 원 미만이면 500만 원, 1천만 원 초과면 1천만 원.
2002. 1. 1. 이후 상속개시분(대통령령 제17459호)은 봉안시설 등 사용료를 500만 원까지 더한다. -/
def funeralEntitled (f : Facts) : Option Nat :=
  if f.deathLo < 19970101 then none
  else
    let direct := max 5000000 (min (f.funeralSpent.getD 0) 10000000)
    match f.shrineSpent with
    | none => some direct
    | some h => (geq f 20020101).map (fun b => if b then direct + min h 5000000 else direct)

def deductible (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.resident == some false then and2 (some (itemOk calibrated f)) (nonResidentOk f)
  else some (itemOk calibrated f)

def deductionVerdict (calibrated : Bool) (f : Facts) : Verdict :=
  if f.officeDeducted == some true then .lawful
  else if f.item == some .funeral && f.resident != some false && f.funeralAllowed.isSome then
    match funeralEntitled f, f.funeralAllowed with
    | some e, some a => if a ≥ e then .lawful else .unlawful
    | _, _ => .undetermined
  else toVerdict (not1 (deductible calibrated f))

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match f.kind with
  | .giftAdd => giftVerdict f
  | .presumed => presumedVerdict f
  | .deduction => deductionVerdict calibrated f

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.Gift.EstateBase
