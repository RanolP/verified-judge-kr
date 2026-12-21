import VerifiedJudgeKr.PIT.Dividend

/-!
# 배당소득·의제배당 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/pit17/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.PIT.Dividend.Validation

open Verdict

/-- 2012두8977-1 (선고 20151223). 원심은 탈퇴로 얻은 소득이 탈퇴·출자감소 의제배당과 유사한 소득으로서 수익분배 성격이 있다고 보아 처분(분양예정가액 5,865,400,000원 - 출자금액 5,351,750,000원 = 513,650,000원을 배당소득으로 과세)이 적법하다고 했다. 대법원은 탈퇴 조합원이 지분의 계산으로 얻는 소득은 배당소득이 아니고, 재고자산인 부동산을 받았으므로 사업소 -/
def «2012두8977-1» : Facts := { date := 20040205, event := some .reduction, holder := some false, formSale := some false, received := some 5865400000, cost := some 5351750000 }

/-- 2013두21038-2 (선고 20151223). 원심은 수용보상금 708,542,041원에서 출자금 160,000,000원을 뺀 금액을 탈퇴에 따른 2009년 귀속 배당소득으로 본 처분이 적법하다고 했다. 대법원은 탈퇴 조합원이 지분의 계산으로 얻는 소득은 배당소득이 아니고, 잔존 조합재산(재고자산)의 탈퇴 당시 양도가액에서 취득가액을 뺀 가액만 2004년 귀속 사업소득이 될 수 있을 뿐이며, 2004. -/
def «2013두21038-2» : Facts := { date := 20040430, event := some .reduction, holder := some false, formSale := some false, cost := some 160000000 }

/-- 2018두128-2 (선고 20181213). 원심은 원고가 홍콩법인의 실질적 1인 주주이고, 매출액 중 11%·4%를 '판매·검사 수수료'·'감사료' 명목으로 원고가 지배·관리하는 BVI 법인 계좌로 송금했으며, 그에 상응하는 거래 관계나 반환·홍콩법인을 위한 사용 자료가 없다는 이유로 배당소득에 해당한다고 판단했고, 대법원은 이를 수긍하여 원고의 상고이유 제2점을 배척했다. 다만 같은 2001·20 -/
def «2018두128-2» : Facts := { date := 20011231, event := some .profit, holder := some true, formal := some false, attributed := some true }

/-- 2016두49525-1 (선고 20190627). 원심은 원고가 2011. 1. 12. 임시주주총회 결의를 거쳐 주주 5명에게서 자기주식 4,980주(49.8%)를 5,695,128,000원(주당 1,143,600원)에 매수하고 2012. 4. 5. 소각 결의, 2012. 5. 10. 감자 변경등기를 한 사실을 인정하고, 토지 매각대금으로 같은 날 취득하면서 처분 대책이 없었던 점, 처분 노력이 없었던 점 -/
def «2016두49525-1» : Facts := { date := 20120405, event := some .reduction, holder := some true, formSale := some true, cancelled := some true, cancelPurpose := some true, gain := some true, received := some 5695128000 }

/-- 2017두31347-1 (선고 20220331). 원심은 감자대가의 실질귀속자가 명의 주주인 네덜란드 법인(원고 다우코닝코리아)이 아니라 DCC이고, 의제배당소득도 현물출자가액이 아니라 DCC의 감자 대상 주식 취득가액(102억 1,160만 원)을 기준으로 산정해야 하며, 이는 주식양도소득 과세가 아니어서 한미조세협약 제16조에 위배되지 않는다고 판단했고 대법원은 이를 수긍했다. 유상감자는 2009. 9. -/
def «2017두31347-1» : Facts := { date := 20090914, event := some .reduction, holder := some true, formSale := some false, received := some 93020000000, cost := some 10211600000 }

/-- 2026두30733-1 (선고 20260910). 원고 법인은 2010. 10.경 주식교환으로 생긴 주식양도차익 27,789,292,268원을 구 조세특례제한법 제38조에 따라 법인세 과세이연받고 자본잉여금으로 계상하였다가 2015. 10.경 그중 24,039,071,206원 등을 자본에 전입하여 주주들이 무상주를 취득하였다. 원심은 제17조 제2항 제2호 본문의 ‘잉여금’은 세무조정 전의 회계·상법상 잉 -/
def «2026두30733-1» : Facts := { date := 20151001, event := some .capitalization, holder := some true, source := some .other }

/-- 2026두31230-1 (선고 20261030). 원고는 2021. 6. 분할법인 주식 217,312주를 3,347,413,766원에 매수하고 분할합병(등기일 2021. 7. 1.)으로 상대방 법인 주식 102,569주를 취득하였다. 매수액에 등기일 기준 자기자본비율 0.60878을 곱한 2,037,838,552원을 취득에 사용한 금액으로 하여 의제배당액이 원천징수·신고되었고, 원고는 분할비율 0.6895 -/
def «2026두31230-1» : Facts := { date := 20210701, event := some .division, holder := some true, gain := some true, cost := some 2037838552, stockValuation := some .market }

theorem «2012두8977-1_ok» : calibrated «2012두8977-1» = unlawful := by decide
theorem «2013두21038-2_ok» : calibrated «2013두21038-2» = unlawful := by decide
theorem «2018두128-2_ok» : calibrated «2018두128-2» = lawful := by decide
theorem «2016두49525-1_ok» : calibrated «2016두49525-1» = lawful := by decide
theorem «2017두31347-1_ok» : calibrated «2017두31347-1» = lawful := by decide
theorem «2026두30733-1_fail» : calibrated «2026두30733-1» ≠ lawful := by decide
theorem «2026두31230-1_fail» : calibrated «2026두31230-1» ≠ lawful := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2012두8977-1_literal» : literal «2012두8977-1» = unlawful := by decide
theorem «2013두21038-2_literal» : literal «2013두21038-2» = unlawful := by decide
theorem «2018두128-2_literal_fails» : literal «2018두128-2» ≠ lawful := by decide
theorem «2016두49525-1_literal_fails» : literal «2016두49525-1» ≠ lawful := by decide
theorem «2017두31347-1_literal» : literal «2017두31347-1» = lawful := by decide
theorem «2026두30733-1_literal_fails» : literal «2026두30733-1» ≠ lawful := by decide
theorem «2026두31230-1_literal_fails» : literal «2026두31230-1» ≠ lawful := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2012두8977-1", «2012두8977-1», unlawful),
  ("2013두21038-2", «2013두21038-2», unlawful),
  ("2018두128-2", «2018두128-2», lawful),
  ("2016두49525-1", «2016두49525-1», lawful),
  ("2017두31347-1", «2017두31347-1», lawful),
  ("2026두30733-1", «2026두30733-1», lawful),
  ("2026두31230-1", «2026두31230-1», lawful)
]

end VJK.PIT.Dividend.Validation
