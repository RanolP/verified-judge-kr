import VerifiedJudgeKr.Basic

/-!
# 부가가치세 납세의무자(사업자) (구 부가가치세법 제2조, 현행 제2조 제3호·제3조)

조문 원문은 `data/statutes/부가가치세법/법률/제2조/`, `제3조/`, `제10조/`, `시행령/제5조의2/`,
버전표는 `docs/vat3/versions.md`(같은 번호가 다른 조문이던 시기 포함).

질문: 판단 대상자 X(처분이 사업자라고 보거나 사업자가 아니라고 본 자)가 문제된 공급에 관하여
부가가치세 납세의무자(사업상 독립적으로 재화·용역을 공급하는 사업자)인가, 그래서 그것을 전제로 한 처분이 적법한가.
`lawful`은 "납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다", `unlawful`은 "그 전제가 틀려 처분이 위법하다".

조문:
- 구 제2조 제1항(1977. 7. 1.~2013. 6. 30. 공급분), 현행 제2조 제3호·제3조 제1항 제1호(2013. 7. 1.~):
  영리목적의 유무에 불구하고 사업상 독립적으로 재화 또는 용역을 공급하는 자(사업자)는 부가가치세를 납부할 의무가 있다.
- 구 제2조 제2항, 현행 제3조 제1항 본문: 납세의무자에는 개인·법인과 법인격 없는 사단·재단 기타 단체를 포함한다.
- 신탁재산의 공급: 2018. 1. 1.~2021. 12. 31. 공급분은 구 제10조 제8항(위탁자, 담보신탁의 채무이행 처분은 수탁자),
  2022. 1. 1.~ 공급분은 제3조 제2항·제3항(수탁자, 위탁자 명의 공급·위탁자 지배 신탁은 위탁자)과
  법률 제17653호 부칙 제5조(2022. 1. 1. 전에 설정한 신탁: 담보신탁 채무이행 처분·지정개발자 정비사업 처분은 수탁자, 그 밖은 위탁자).
  2018. 1. 1. 전 공급분은 신탁에 관한 조문이 없어 판단을 유보한다.

기준일은 공급일이다(선고일은 버전 선택에 쓰지 않는다. 공급일을 모르는 신탁 사안은 유보). 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 보되, 요건 사실이 하나도 없으면 판단을 유보한다.
-/

namespace VJK.VAT.Taxpayer

/-- 문제된 거래를 실제로 한 주체와 X의 관계. -/
inductive Actor
  | self    -- X가 자기의 계산으로 스스로 공급
  | agent   -- X는 타인의 계산으로 거래(위탁매매인·대리인·중개인·명의대여자). 공급자는 그 타인
  | group   -- X가 구성원인 단체(조합 등)가 단체 명의·계산으로 공급
  deriving Repr, DecidableEq

/-- 신탁에서 X의 지위. -/
inductive TrustRole
  | settlor | trustee | beneficiary
  deriving Repr, DecidableEq

structure Facts where
  /-- 공급일(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  /-- 판결문에 공급일이 없어 `date`가 선고일이다. 신탁처럼 공급일로 조문 버전이 갈리는 판단은 유보한다. -/
  dateIsJudgment : Bool := false
  /-- 처분이 X를 사업자(그 공급의 납세의무자)로 본다(`false`: X가 사업자가 아님을 전제로 한 처분). -/
  premise : Option Bool := none
  /-- 부가가치를 창출할 정도의 사업형태(사업장·설비·조직·거래 규모 등)를 갖추었다. -/
  form : Option Bool := none
  /-- 계속적·반복적으로 공급하였다(또는 그런 의사). -/
  continuous : Option Bool := none
  /-- 타인에게 고용·종속되지 않았다. -/
  independent : Option Bool := none
  actor : Option Actor := none
  /-- `actor = group`일 때 그 단체가 구성원과 별개의 주체(법인, 법인으로 보는 단체, 규약·대표자를 갖춘 비법인사단)다. -/
  groupEntity : Option Bool := none
  /-- 영리 목적. 조문상 무관하여 규칙이 쓰지 않는다. -/
  profit : Option Bool := none
  /-- X의 사업자등록. 조문에 없는 요건이라 규칙이 쓰지 않는다. -/
  registered : Option Bool := none
  /-- 신탁재산과 관련된 공급. -/
  trust : Option Bool := none
  /-- 신탁 설정일. -/
  trustSet : Option Nat := none
  trustRole : Option TrustRole := none
  /-- 위탁자의 채무이행을 담보하는 신탁에서 수탁자가 그 채무이행을 위하여 신탁재산을 처분. -/
  securityDisposal : Option Bool := none
  /-- 수탁자가 지정개발자로서 정비사업을 시행하는 과정의 처분(부칙 제5조 제1호 나목). -/
  designatedDev : Option Bool := none
  /-- 신탁재산 관련 공급을 위탁자 명의로 함(제3조 제3항 제1호). -/
  settlorName : Option Bool := none
  /-- 위탁자가 신탁재산을 실질적으로 지배·통제하는 경우로서 시행령 제5조의2 제2항 각 호에 해당. 판단을 입력으로 받는다. -/
  settlorControl : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

/-- 부가가치세법 시행일(법률 제2934호 부칙). -/
def vatStart : Nat := 19770701
/-- 구 제10조 제8항(법률 제15223호) 시행일, 부칙 제2조: 시행 이후 공급분. -/
def trustDeemStart : Nat := 20180101
/-- 제3조 제2항·제3항(법률 제17653호) 시행일(부칙 제1조 단서). -/
def trustSec3Start : Nat := 20220101

def yes (x : Option Bool) : Bool := x == some true

/-- 구 제10조 제8항(2018~2021 공급분)과 부칙 제5조(2022. 1. 1. 전 설정 신탁)의 납세의무자. -/
def oldTrustPayer (f : Facts) (withDev : Bool) : TrustRole :=
  if yes f.securityDisposal || (withDev && yes f.designatedDev) then .trustee else .settlor

/-- 제3조 제2항·제3항의 납세의무자. -/
def newTrustPayer (f : Facts) : TrustRole :=
  if yes f.settlorName || yes f.settlorControl then .settlor else .trustee

/-- 신탁재산 공급의 납세의무자. 조문이 없던 시기와, 설정일을 몰라 두 규정의 답이 갈리는 경우는 `none`. -/
def trustPayer (f : Facts) : Option TrustRole :=
  if f.dateIsJudgment || f.date < trustDeemStart then none
  else if f.date < trustSec3Start then some (oldTrustPayer f false)
  else match f.trustSet with
    | some s => some (if s < trustSec3Start then oldTrustPayer f true else newTrustPayer f)
    | none => if oldTrustPayer f true = newTrustPayer f then some (newTrustPayer f) else none

/-- 제2조의 사업자 요건(사업상 = 사업형태 ∧ 계속·반복, 독립적 = 고용·종속 아님). 부정된 요건이 있으면 사업자가 아니고,
인정된 요건이 하나도 없으면 판단 유보. 영리 목적과 사업자등록은 보지 않는다. -/
def elements (f : Facts) : Option Bool :=
  if f.form == some false || f.continuous == some false || f.independent == some false then some false
  else if yes f.form || yes f.continuous || yes f.independent || f.actor == some .self then some true
  else none

/-- X가 문제된 공급의 납세의무자인가. -/
def status (calibrated : Bool) (f : Facts) : Option Bool :=
  if f.date < vatStart then none
  else if f.trust == some true then
    match trustPayer f, f.trustRole with
    | some p, some r => some (decide (p = r))
    | _, _ => none
  else match f.actor with
    -- 타인의 계산으로 한 거래는 그 타인의 공급이다(문언: "공급하는 자").
    | some .agent => some false
    | some .group =>
      -- 구성원과 별개의 주체인 단체(법인으로 보는 단체 등)가 단체 명의·계산으로 공급하였으면 납세의무자는 단체이고
      -- 구성원이 아니다 (2003두5754). 문언(제2조 제2항)은 단체가 납세의무자에 포함된다고 할 뿐이라 `literal`은 유보한다.
      -- 단체가 별개의 주체가 아닌 경우(민법상 조합·동업)를 판단한 보정용 판례는 없어 `calibrated`도 유보한다.
      if calibrated && f.groupEntity == some true then some false else none
    | _ => elements f

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  match status calibrated f with
  | none => .undetermined
  | some s => if s == f.premise.getD true then .lawful else .unlawful

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.VAT.Taxpayer
