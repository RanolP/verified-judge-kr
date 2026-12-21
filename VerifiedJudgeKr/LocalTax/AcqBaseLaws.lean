import VerifiedJudgeKr.LocalTax.AcqBase

/-!
# 취득세 과세표준 규칙의 성질

`AcqBase.lean`의 `literal`·`calibrated`가 조문의 날짜·금액 경계와 보정 지점에서 의도대로 움직이는지 `decide`로 확인한다.
-/

namespace VJK.LocalTax.AcqBase.Laws
open VJK.LocalTax.AcqBase Verdict

/-! ## method -/

/-- 자료가 없는 유상취득: 신고가액이 시가표준액 이상이면 신고가액(제2항 본문). -/
example : calibrated { date := 20050101, kind := .method, acqType := some .onerous, basis := some .reported, proof := some .noProof, reported := some 500, standard := some 400 } = lawful := by decide
/-- 신고가액이 시가표준액에 미달하면 시가표준액(제2항 단서). -/
example : calibrated { date := 20050101, kind := .method, acqType := some .onerous, basis := some .reported, proof := some .noProof, reported := some 300, standard := some 400 } = unlawful := by decide
example : calibrated { date := 20050101, kind := .method, acqType := some .onerous, basis := some .standard, proof := some .noProof, reported := some 300, standard := some 400 } = lawful := by decide
/-- 법인장부로 입증되는 유상취득은 사실상의 취득가격(제5항 제3호). 시가표준액으로 하면 위법. -/
example : calibrated { date := 20050101, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .corpBooks } = lawful := by decide
example : calibrated { date := 20050101, kind := .method, acqType := some .onerous, basis := some .standard, proof := some .corpBooks } = unlawful := by decide
/-- 화해·인낙 판결문은 제5항의 판결문이 아니다. -/
example : calibrated { date := 20050101, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .settlement } = unlawful := by decide
/-- 무상취득은 제5항에서 빠진다. 문언은 1973. 4. 1.부터, calibrated는 시기와 무관. -/
example : literal { date := 19700101, kind := .method, acqType := some .gratuitous, corp := some true, basis := some .actual, proof := some .corpBooks } = lawful := by decide
example : calibrated { date := 19700101, kind := .method, acqType := some .gratuitous, corp := some true, basis := some .actual, proof := some .corpBooks } = unlawful := by decide
example : literal { date := 20000101, kind := .method, acqType := some .gratuitous, basis := some .actual, proof := some .corpBooks } = unlawful := by decide
/-- 교환은 1973. 4. 1.~1991. 12. 31.에만 제5항 괄호에서 빠진다. -/
example : literal { date := 19911231, kind := .method, acqType := some .exchange, basis := some .actual, proof := some .corpBooks } = unlawful := by decide
example : literal { date := 19920101, kind := .method, acqType := some .exchange, basis := some .actual, proof := some .corpBooks } = lawful := by decide
/-- 단순교환: 문언은 판결문이 있으면 사실상의 취득가격, calibrated는 아니다(2013두11680). -/
example : literal { date := 20081231, kind := .method, acqType := some .exchange, basis := some .actual, proof := some .judgment, simpleExchange := some true } = lawful := by decide
example : calibrated { date := 20081231, kind := .method, acqType := some .exchange, basis := some .actual, proof := some .judgment, simpleExchange := some true } = unlawful := by decide
/-- 부동산거래신고(제5항 제5호)는 2006. 1. 1.부터. -/
example : calibrated { date := 20051231, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .transactionReport, reportFiled := some true, reportVerified := some true } = unlawful := by decide
example : calibrated { date := 20060101, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .transactionReport, reportFiled := some true, reportVerified := some true } = lawful := by decide
/-- 세무서장 통보·조사로 확인된 금액은 2020. 1. 1.부터(제10조 제7항). 그 전에는 calibrated가 막는다(2008두17783). -/
example : calibrated { date := 20191231, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .taxNoticeOrInvestigation, reportFiled := some true } = unlawful := by decide
example : calibrated { date := 20200101, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .taxNoticeOrInvestigation, reportFiled := some true } = lawful := by decide
example : literal { date := 20191231, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .taxNoticeOrInvestigation, reportFiled := some true } = lawful := by decide
/-- 부당행위계산 거래는 2006. 1. 1.부터 제5항에서 빠진다. -/
example : calibrated { date := 20060101, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .corpBooks, unfair := some true } = unlawful := by decide
example : calibrated { date := 20051231, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .corpBooks, unfair := some true } = lawful := by decide
/-- 증서로 입증되는 취득가격(1989~1995 제6항): 시가표준액에 미달하면 시가표준액. 1996. 1. 1. 삭제. -/
example : calibrated { date := 19900101, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .certifiedContract, actual := some 300, standard := some 400 } = unlawful := by decide
example : calibrated { date := 19900101, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .certifiedContract, actual := some 500, standard := some 400 } = lawful := by decide
example : calibrated { date := 19960101, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .certifiedContract, actual := some 500, standard := some 400 } = unlawful := by decide
/-- 연부취득은 연부금액, 과점주주는 장부상 총가액 기준. -/
example : calibrated { date := 20050101, kind := .method, installment := some true, basis := some .installmentAmount } = lawful := by decide
example : calibrated { date := 20050101, kind := .method, installment := some true, basis := some .standard } = unlawful := by decide
example : calibrated { date := 20050101, kind := .method, acqType := some .deemedShareholder, basis := some .standard } = unlawful := by decide
/-- 시가표준액의 연도: 취득일 현재 공시되지 않은 그 해 가격을 쓰면 위법, 공시되어 있는데 직전 연도 가격을 써도 위법. -/
example : calibrated { date := 20050101, kind := .method, basis := some .standard, proof := some .noProof, noticedAtAcq := some false, priceYear := some .current } = unlawful := by decide
example : calibrated { date := 20050101, kind := .method, basis := some .standard, proof := some .noProof, noticedAtAcq := some true, priceYear := some .prior } = unlawful := by decide
/-- 과세표준의 종류가 판결문에 없으면 판단 유보. -/
example : calibrated { date := 20050101, kind := .method, acqType := some .onerous } = undetermined := by decide

/-! ### 2023. 1. 1.부터 (제10조의2~제10조의6) -/

/-- 무상취득은 시가인정액. 2022. 12. 31.까지는 시가(감정가액)가 기준이 아니다. -/
example : calibrated { date := 20230101, kind := .method, acqType := some .gratuitous, basis := some .appraisal } = lawful := by decide
example : calibrated { date := 20221231, kind := .method, acqType := some .gratuitous, basis := some .appraisal } = unlawful := by decide
/-- 시가표준액 1억원 이하 무상취득은 시가표준액도 가능(제10조의2 제2항 제2호, 시행령 제14조의2). -/
example : calibrated { date := 20230101, kind := .method, acqType := some .gratuitous, basis := some .standard, standard := some 100000000 } = lawful := by decide
example : calibrated { date := 20230101, kind := .method, acqType := some .gratuitous, basis := some .standard, standard := some 100000001 } = unlawful := by decide
example : calibrated { date := 20230101, kind := .method, acqType := some .gratuitous, basis := some .standard, standard := some 100000001, unverifiable := some true } = lawful := by decide
/-- 상속은 시가표준액. -/
example : calibrated { date := 20230101, kind := .method, acqType := some .inheritance, basis := some .standard } = lawful := by decide
example : calibrated { date := 20230101, kind := .method, acqType := some .inheritance, basis := some .appraisal } = unlawful := by decide
/-- 유상승계취득은 자료 종류와 무관하게 사실상취득가격(제10조의3 제1항). 부당행위계산이면 시가인정액 가능(제2항). -/
example : calibrated { date := 20230101, kind := .method, acqType := some .onerous, basis := some .actual, proof := some .noProof } = lawful := by decide
example : calibrated { date := 20230101, kind := .method, acqType := some .onerous, basis := some .standard } = unlawful := by decide
example : calibrated { date := 20230101, kind := .method, acqType := some .onerous, basis := some .appraisal, unfair := some true } = lawful := by decide
example : calibrated { date := 20230101, kind := .method, acqType := some .onerous, basis := some .appraisal } = unlawful := by decide
/-- 원시취득: 법인 아닌 자가 건축하여 사실상취득가격을 확인할 수 없으면 시가표준액(제10조의4 제2항). -/
example : calibrated { date := 20230101, kind := .method, acqType := some .original, corp := some false, unverifiable := some true, basis := some .standard } = lawful := by decide
example : calibrated { date := 20230101, kind := .method, acqType := some .original, corp := some true, unverifiable := some true, basis := some .standard } = unlawful := by decide

/-! ## scope -/

/-- 물건 자체·부합물·필요불가결한 비용은 포함. 뺀 처분(신고)은 위법. -/
example : calibrated { date := 20050101, kind := .scope, relation := some .necessary, included := some true } = lawful := by decide
example : calibrated { date := 20050101, kind := .scope, relation := some .attached, included := some false } = unlawful := by decide
/-- 판매를 위한 비용은 제외. -/
example : literal { date := 20050101, kind := .scope, relation := some .sale, included := some true } = unlawful := by decide
/-- 별개 물건·권리에 관한 비용: literal 포함, calibrated 제외. -/
example : literal { date := 20050101, kind := .scope, relation := some .otherObject, included := some true } = lawful := by decide
example : calibrated { date := 20050101, kind := .scope, relation := some .otherObject, included := some true } = unlawful := by decide
/-- 취득시기 이후에 지급원인이 생긴 비용은 제외. -/
example : calibrated { date := 20050101, kind := .scope, relation := some .necessary, beforeAcq := some false, included := some true } = unlawful := by decide
/-- 정원·부속시설물 조성비는 2020. 1. 1.부터 시행령이 이름을 들어 포함. 그 전에는 관계로 판단. -/
example : calibrated { date := 20191231, kind := .scope, item := some .landscape, relation := some .otherObject, included := some true } = unlawful := by decide
example : calibrated { date := 20200101, kind := .scope, item := some .landscape, relation := some .otherObject, included := some true } = lawful := by decide
/-- 부가가치세: 1995. 8. 21.부터 전부 제외, 1994. 1. 1.부터 법인 아닌 자 제외. -/
example : calibrated { date := 19950821, kind := .scope, item := some .vat, included := some true } = unlawful := by decide
example : calibrated { date := 19940101, kind := .scope, item := some .vat, corp := some false, included := some true } = unlawful := by decide
example : calibrated { date := 19940101, kind := .scope, item := some .vat, corp := some true, included := some true } = undetermined := by decide
/-- 연체료·할부이자: 법인 아닌 자는 제외, 법인은 1995. 8. 21.부터 포함. -/
example : calibrated { date := 20050101, kind := .scope, item := some .lateFeeInstallmentInterest, corp := some false, included := some true } = unlawful := by decide
example : calibrated { date := 20050101, kind := .scope, item := some .lateFeeInstallmentInterest, corp := some true, included := some true } = lawful := by decide
/-- 중개보수: 2019. 1. 1.부터 법인 아닌 자는 제외. 건설자금이자: 2023. 1. 1.부터 법인 아닌 자는 제외. -/
example : calibrated { date := 20181231, kind := .scope, item := some .brokerage, corp := some false, included := some true } = lawful := by decide
example : calibrated { date := 20190101, kind := .scope, item := some .brokerage, corp := some false, included := some true } = unlawful := by decide
example : calibrated { date := 20221231, kind := .scope, item := some .constructionInterest, corp := some false, included := some true } = lawful := by decide
example : calibrated { date := 20230101, kind := .scope, item := some .constructionInterest, corp := some false, included := some true } = unlawful := by decide
/-- 국민주택채권 매각차손: 2011. 5. 30.부터 포함. 판매비용·분담금: 2010. 1. 1.부터 이름을 들어 제외. -/
example : calibrated { date := 20110530, kind := .scope, item := some .bondLoss, included := some false } = unlawful := by decide
example : calibrated { date := 20110529, kind := .scope, item := some .bondLoss, included := some false } = undetermined := by decide
example : calibrated { date := 20100101, kind := .scope, item := some .utilityShare, included := some true } = unlawful := by decide
/-- 관계도 항목 규정도 없으면 판단 유보. -/
example : calibrated { date := 20050101, kind := .scope, relation := some .unclear, included := some true } = undetermined := by decide
example : calibrated { date := 20050101, kind := .scope, relation := some .necessary } = undetermined := by decide

/-- 두 규칙은 과점주주·연부·2023년 이후 method 판단에서 같다(보정 지점은 2022년까지의 제5항과 scope의 별개 물건뿐). -/
example : ∀ b : Bool, toVerdict (methodOk b { date := 20230101, kind := .method, acqType := some .onerous, basis := some .actual })
    = lawful := by decide

end VJK.LocalTax.AcqBase.Laws
