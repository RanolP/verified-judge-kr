import VerifiedJudgeKr.VAT.Supply

/-! # 재화의 공급 규칙의 일반 성질 -/

namespace VJK.VAT.Supply

/-- 담보 제공은 언제나 재화의 공급이 아니다. -/
theorem security_never (c : Bool) (f : Facts) (h : f.cause = some .security) : judgeWith c f = .notSupply := by
  simp [judgeWith, h, toVerdict]

/-- 2008. 2. 22. 이후 경매는 재화의 공급이 아니다. -/
theorem auction_after_2008 (c : Bool) (f : Facts) (h : f.cause = some .auction) (hd : 20080222 ≤ f.date) :
    judgeWith c f = .notSupply := by
  have : 20060209 ≤ f.date := by omega
  simp [judgeWith, h, auctionOk, this, toVerdict]

/-- 2014년 이후 대리납부한 사업양도는 공급으로 본다. -/
theorem proxy_payment_supply (c : Bool) (f : Facts) (h : f.cause = some .businessTransfer)
    (hd : 20140101 ≤ f.date) (hp : f.proxyPayment = some true) : judgeWith c f = .supply := by
  simp [judgeWith, h, transferOk, hd, hp, toVerdict]

/-- 포괄 승계가 인정되고 양수인이 과세사업자인 사업양도는(대리납부가 아니면) 공급이 아니다. -/
example : calibrated { date := 20100101, cause := some .businessTransfer, comprehensive := some true, transfereeTaxable := some true } = .notSupply := by decide

end VJK.VAT.Supply
