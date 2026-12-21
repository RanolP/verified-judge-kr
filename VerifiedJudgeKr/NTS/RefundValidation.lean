import VerifiedJudgeKr.NTS.Refund

/-!
# 국세 경정청구 검증용 판례 (2015년 이후 선고, 규칙 고정 후)

`scripts/nts45/validation.tsv`에서 생성했다. 직접 고치지 않는다.
재현한 쟁점은 `_ok`, 재현하지 못한 쟁점은 `_fail` theorem이다.
-/

namespace VJK.NTS.Refund.Validation

open Verdict

/-- 2014두44830-1 (선고 20150312). 수입 주류 주세는 관세법상 2년 경정청구기간. 납세신고일 미기재, 법원이 기간 도과 판단. -/
def «2014두44830-1» : Facts := { claim := .ordinary none none, claimDate := some 20110311, timely := some false }

/-- 2014두5514-1 (선고 20150716). 뇌물 추징 확정·집행 → 소득 미실현 확정(전원합의체). -/
def «2014두5514-1» : Facts := { claim := .subsequent .incomeUnrealized (some 20110216) }

/-- 2012두8885-1 (선고 20150723). 몰수된 부분 소득 미실현 확정. -/
def «2012두8885-1» : Facts := { claim := .subsequent .incomeUnrealized none }

/-- 2013두12652-1 (선고 20150827). 환매는 원상회복이 아니라 별개 매매. -/
def «2013두12652-1» : Facts := { claim := .subsequent .prospectiveOnly none }

/-- 2014두45246-1 (선고 20160714). 원천납세의무자(추가신고 대상)의 통상 경정청구. 기간 다툼 없음. -/
def «2014두45246-1» : Facts := { claim := .ordinary none none, claimDate := some 20121031 }

/-- 2015두55134-1 (선고 20170711). 지급명세서상 소득자(도관회사)가 제4항 원천징수대상자로 청구. -/
def «2015두55134-1» : Facts := { claim := .ordinary none none, claimDate := some 20120509, withholdingCovered := some true }

/-- 2017두38812-1 (선고 20170823). 추징금 납부는 후발적 사유이나 안 날부터 2개월 도과. -/
def «2017두38812-1» : Facts := { claim := .subsequent .incomeUnrealized (some 20140826), claimDate := some 20150819 }

/-- 2017두38812-2 (선고 20170823). 판례 변경(법령 해석 변경)은 후발적 사유 아님. -/
def «2017두38812-2» : Facts := { claim := .subsequent .interpretationChange (some 20150716), claimDate := some 20150819 }

/-- 2017두41740-1 (선고 20170907). 양도가액 분쟁이 민사판결로 확정. -/
def «2017두41740-1» : Facts := { claim := .subsequent .transactionJudgment (some 20150516), claimDate := some 20150522 }

/-- 2017두38119-1 (선고 20170912). 계약 해제. 해제일 사업연도 반영 조항은 2012년 이후 개시 사업연도에만 적용. -/
def «2017두38119-1» : Facts := { claim := .subsequent .rescission none, claimDate := some 20140203 }

/-- 2016두60201-1 (선고 20170921). 아파트 분양계약 해제. -/
def «2016두60201-1» : Facts := { claim := .subsequent .rescission none, claimDate := some 20130329 }

/-- 2015두52296-1 (선고 20171213). 화해권고결정이 상속 토지 소유권 법률효과를 달리 확정하지 않음. -/
def «2015두52296-1» : Facts := { claim := .subsequent .judgmentNotOnTransaction none }

/-- 2018두30471-1 (선고 20180515). 원천징수의무자. 급여채권이 회생계획 인가로 면제 → 소득 실현가능성 없음 확정(시행령 제25조의2 제4호). -/
def «2018두30471-1» : Facts := { claim := .subsequent .incomeUnrealized (some 20140318), claimDate := some 20140516, withholdingCovered := some true }

/-- 2015두36003-1 (선고 20180615). 사후 매매대금 감액 → 통상 경정청구 가능. -/
def «2015두36003-1» : Facts := { claim := .ordinary none none, claimDate := some 20110923 }

/-- 2017두73068-1 (선고 20180615). 종부세 합산배제신고서 제출자. 신고기한 2012.9.30., 5년 내 청구. -/
def «2017두73068-1» : Facts := { claim := .ordinary (some 20120930) none, claimDate := some 20151102 }

/-- 2016두59188-1 (선고 20200130). 해제권 행사로 해제(판결 불요). -/
def «2016두59188-1» : Facts := { claim := .subsequent .rescission none }

/-- 2017두58991-2 (선고 20200625). 대여계약 취소 후 이자 반환 여부 미심리로 파기환송. 모형에 '이익 보유' 요소 없음. -/
def «2017두58991-2» : Facts := { claim := .subsequent .rescission (some 20150521), claimDate := some 20150612 }

/-- 2014두46485-1 (선고 20201126). 사해행위취소·원상회복은 상대적 효력. -/
def «2014두46485-1» : Facts := { claim := .subsequent .relativeJudgment none }

/-- 2020두53699-1 (선고 20210408). [법원판단입력] 채무자 파산으로 구상권 행사불능: 구상권은 경매 대가가 아니어서 양도소득 산정 근거 불변. -/
def «2020두53699-1» : Facts := { claim := .subsequent (.other (some false)) (some 20200630) }

/-- 2019두50946-1 (선고 20220210). 소득의 실질귀속자가 제4항 제3호로 청구. -/
def «2019두50946-1» : Facts := { claim := .ordinary none none, claimDate := some 20160629, withholdingCovered := some true }

/-- 2017두31347-1 (선고 20220331). [법원판단입력] 부과처분이 현물출자의 사법상 효력에 영향 없음, 제2항 제2호 사유 없음. -/
def «2017두31347-1» : Facts := { claim := .subsequent (.other (some false)) (some 20130708), claimDate := some 20130910 }

/-- 2021두35346-1 (선고 20240617). 횡령금을 형사재판 중 피해법인에 지급: 소득 상실로 주장. 대법원은 후발적 사유 아님(뇌물 몰수와 구별). -/
def «2021두35346-1» : Facts := { claim := .subsequent .incomeUnrealized none }

/-- 2025두34152-1 (선고 20251113). 횡령금이 부패재산몰수법으로 몰수·추징되어 피해법인에 환부. 2021두35346 법리 적용. -/
def «2025두34152-1» : Facts := { claim := .subsequent .incomeUnrealized none }

/-- 2021두39997-1 (선고 20240627). 결정·경정에 불복하지 않았어도 5년 내 경정청구 가능. 기간 준수 판단. -/
def «2021두39997-1» : Facts := { claim := .ordinary none none, claimDate := some 20160720 }

/-- 2026두30077-1 (선고 20260902). 계약 해제의 적법 여부·연부이자 약정 실효 여부 미심리로 파기환송(일부). -/
def «2026두30077-1» : Facts := { claim := .subsequent (.other none) (some 20130701) }

theorem «2014두44830-1_ok» : calibrated «2014두44830-1» = denied := by decide
theorem «2014두5514-1_ok» : calibrated «2014두5514-1» = allowed := by decide
theorem «2012두8885-1_ok» : calibrated «2012두8885-1» = allowed := by decide
theorem «2013두12652-1_ok» : calibrated «2013두12652-1» = denied := by decide
theorem «2014두45246-1_ok» : calibrated «2014두45246-1» = allowed := by decide
theorem «2015두55134-1_ok» : calibrated «2015두55134-1» = allowed := by decide
theorem «2017두38812-1_ok» : calibrated «2017두38812-1» = denied := by decide
theorem «2017두38812-2_ok» : calibrated «2017두38812-2» = denied := by decide
theorem «2017두41740-1_ok» : calibrated «2017두41740-1» = allowed := by decide
theorem «2017두38119-1_ok» : calibrated «2017두38119-1» = allowed := by decide
theorem «2016두60201-1_ok» : calibrated «2016두60201-1» = allowed := by decide
theorem «2015두52296-1_ok» : calibrated «2015두52296-1» = denied := by decide
theorem «2018두30471-1_ok» : calibrated «2018두30471-1» = allowed := by decide
theorem «2015두36003-1_ok» : calibrated «2015두36003-1» = allowed := by decide
theorem «2017두73068-1_ok» : calibrated «2017두73068-1» = allowed := by decide
theorem «2016두59188-1_ok» : calibrated «2016두59188-1» = allowed := by decide
theorem «2017두58991-2_fail» : calibrated «2017두58991-2» ≠ undetermined := by decide
theorem «2014두46485-1_ok» : calibrated «2014두46485-1» = denied := by decide
theorem «2020두53699-1_ok» : calibrated «2020두53699-1» = denied := by decide
theorem «2019두50946-1_ok» : calibrated «2019두50946-1» = allowed := by decide
theorem «2017두31347-1_ok» : calibrated «2017두31347-1» = denied := by decide
theorem «2021두35346-1_fail» : calibrated «2021두35346-1» ≠ denied := by decide
theorem «2025두34152-1_fail» : calibrated «2025두34152-1» ≠ denied := by decide
theorem «2021두39997-1_ok» : calibrated «2021두39997-1» = allowed := by decide
theorem «2026두30077-1_ok» : calibrated «2026두30077-1» = undetermined := by decide

/-! 비교: `literal`가 재현하면 `_literal`, 못 하면 `_literal_fails`. -/

theorem «2014두44830-1_literal» : literal «2014두44830-1» = denied := by decide
theorem «2014두5514-1_literal_fails» : literal «2014두5514-1» ≠ allowed := by decide
theorem «2012두8885-1_literal_fails» : literal «2012두8885-1» ≠ allowed := by decide
theorem «2013두12652-1_literal» : literal «2013두12652-1» = denied := by decide
theorem «2014두45246-1_literal» : literal «2014두45246-1» = allowed := by decide
theorem «2015두55134-1_literal» : literal «2015두55134-1» = allowed := by decide
theorem «2017두38812-1_literal» : literal «2017두38812-1» = denied := by decide
theorem «2017두38812-2_literal» : literal «2017두38812-2» = denied := by decide
theorem «2017두41740-1_literal» : literal «2017두41740-1» = allowed := by decide
theorem «2017두38119-1_literal» : literal «2017두38119-1» = allowed := by decide
theorem «2016두60201-1_literal» : literal «2016두60201-1» = allowed := by decide
theorem «2015두52296-1_literal» : literal «2015두52296-1» = denied := by decide
theorem «2018두30471-1_literal_fails» : literal «2018두30471-1» ≠ allowed := by decide
theorem «2015두36003-1_literal» : literal «2015두36003-1» = allowed := by decide
theorem «2017두73068-1_literal» : literal «2017두73068-1» = allowed := by decide
theorem «2016두59188-1_literal» : literal «2016두59188-1» = allowed := by decide
theorem «2017두58991-2_literal_fails» : literal «2017두58991-2» ≠ undetermined := by decide
theorem «2014두46485-1_literal_fails» : literal «2014두46485-1» ≠ denied := by decide
theorem «2020두53699-1_literal» : literal «2020두53699-1» = denied := by decide
theorem «2019두50946-1_literal» : literal «2019두50946-1» = allowed := by decide
theorem «2017두31347-1_literal» : literal «2017두31347-1» = denied := by decide
theorem «2021두35346-1_literal_fails» : literal «2021두35346-1» ≠ denied := by decide
theorem «2025두34152-1_literal_fails» : literal «2025두34152-1» ≠ denied := by decide
theorem «2021두39997-1_literal» : literal «2021두39997-1» = allowed := by decide
theorem «2026두30077-1_literal» : literal «2026두30077-1» = undetermined := by decide

/-- (id, 사실, 판례 결론) 목록. -/
def expected : List (String × Facts × Verdict) := [
  ("2014두44830-1", «2014두44830-1», denied),
  ("2014두5514-1", «2014두5514-1», allowed),
  ("2012두8885-1", «2012두8885-1», allowed),
  ("2013두12652-1", «2013두12652-1», denied),
  ("2014두45246-1", «2014두45246-1», allowed),
  ("2015두55134-1", «2015두55134-1», allowed),
  ("2017두38812-1", «2017두38812-1», denied),
  ("2017두38812-2", «2017두38812-2», denied),
  ("2017두41740-1", «2017두41740-1», allowed),
  ("2017두38119-1", «2017두38119-1», allowed),
  ("2016두60201-1", «2016두60201-1», allowed),
  ("2015두52296-1", «2015두52296-1», denied),
  ("2018두30471-1", «2018두30471-1», allowed),
  ("2015두36003-1", «2015두36003-1», allowed),
  ("2017두73068-1", «2017두73068-1», allowed),
  ("2016두59188-1", «2016두59188-1», allowed),
  ("2017두58991-2", «2017두58991-2», undetermined),
  ("2014두46485-1", «2014두46485-1», denied),
  ("2020두53699-1", «2020두53699-1», denied),
  ("2019두50946-1", «2019두50946-1», allowed),
  ("2017두31347-1", «2017두31347-1», denied),
  ("2021두35346-1", «2021두35346-1», denied),
  ("2025두34152-1", «2025두34152-1», denied),
  ("2021두39997-1", «2021두39997-1», allowed),
  ("2026두30077-1", «2026두30077-1», undetermined)
]

end VJK.NTS.Refund.Validation
