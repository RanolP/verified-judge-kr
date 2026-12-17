import VerifiedJudgeKr.Basic

/-!
# 손익 귀속시기 (법인세법 제40조·제43조, 구 법인세법 제17조, 시행령 제68조~제71조)

조문 원문은 `data/statutes/법인세법/`, 버전표는 `docs/cit40/versions.md`.

익금·손금은 그 권리·의무가 확정된 날이 속하는 사업연도에 귀속한다(권리의무확정주의).
시행령은 거래 유형별 귀속시기(상품 인도일, 대금청산일·등기일·사용수익일 중 빠른 날, 작업진행률, 약정 지급일 등)를 정하고,
법인이 기업회계기준·관행에 따라 계속 적용해 온 회계처리는 존중한다(제43조, 구법 제17조 제3항).

판결이 다루는 두 유형:
- 과세관청이 특정 사업연도에 귀속시킨 경우(`claimedYear = false`): 그 연도가 맞으면 적법.
- 과세관청이 납세자가 주장한 연도 귀속을 부인한 경우(`claimedYear = true`): 납세자 주장 연도가 틀렸으면 적법.

결론은 `lawful`, `unlawful`, `undetermined`. 판결이 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다.
-/

namespace VJK.CIT.Timing

inductive Item | saleGoods | realEstate | service | interest | rent | loss | expense | other
  deriving Repr, DecidableEq

structure Facts where
  /-- 사업연도 말(YYYYMMDD), 없으면 선고일. -/
  date : Nat
  /-- 사실 필드가 과세관청이 부인한 납세자 주장 연도에 관한 것인가. -/
  claimedYear : Bool := false
  item : Option Item := none
  fixed : Option Bool := none
  statutory : Option Bool := none
  accounting : Option Bool := none
  laterEvent : Option Bool := none
  deriving Repr

inductive Verdict | lawful | unlawful | undetermined
  deriving DecidableEq, Repr

def and2 : Option Bool → Option Bool → Option Bool
  | some false, _ => some false
  | _, some false => some false
  | some true, some true => some true
  | _, _ => none

def toVerdict : Option Bool → Verdict
  | some true => .lawful
  | some false => .unlawful
  | none => .undetermined

def given (x : Option Bool) : Option Bool := some (x.getD true)

/-- 그 사업연도가 귀속 연도로 맞는가.
`literal`: 권리 확정 ∧ 시행령 귀속시기.
`calibrated`: 기업회계기준·관행을 존중할 사안이면(`accounting = true`) 납세자의 회계처리 연도가 귀속 연도다.
과세관청이 다른 연도에 귀속시켰으면 그 연도는 틀리고, 납세자 주장 연도면 맞다.
납세자 주장 연도에 장부 계상이 없어 회계처리를 존중할 수 없으면(`accounting = false`, 결산조정 손금 등) 그 연도는 틀리다. -/
def yearOk (calibrated : Bool) (f : Facts) : Option Bool :=
  if calibrated && f.accounting == some true then some f.claimedYear
  else if calibrated && f.claimedYear && f.accounting == some false then some false
  else and2 (given f.fixed) (given f.statutory)

def judgeWith (calibrated : Bool) (f : Facts) : Verdict :=
  let ok := yearOk calibrated f
  toVerdict (if f.claimedYear then ok.map (! ·) else ok)

def literal := judgeWith false
def calibrated := judgeWith true

end VJK.CIT.Timing
