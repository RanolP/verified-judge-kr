# cit28 규칙 설계 메모 (`VerifiedJudgeKr/CIT/Interest/Rules.lean`)

## 목표를 고르는 방식
- "비업무용/업무무관에 해당"(lawful)은 처분 사유가 된 호의 본문 요건(`RealtyBody`, `ProvisionalPayment`, `CountedShare`, `CountedBorrowing`)을 목표로 한다. 제외사유가 "없다"는 것을 전제로 받지 않기 위해서다. 법원이 제외사유를 배척한 부분은 사실로 계산되는 때에만 `∧ ¬ …`로 붙였고, 나머지는 증명 범위 밖이다(대장 note).
- "해당하지 않음"(unlawful)은 `¬ LoanTarget / ¬ RealtyTarget / ¬ ShareTarget`이다. `Ground.otherListed`는 본문 요건이 False라 부정 목표가 공허하게 성립하므로, 그 호가 문제된 쟁점은 증명하지 않고 rule_gap으로 남겼다.
- 차입금 과다 법인 요건(구 법 제18조의3 제2항)과 손금불산입액 계산은 목표에 넣지 않았다.

## 사업연도
`fiscalYear`는 문제된 마지막 사업연도의 연도다. 유예기간은 "그 해 1월 1일 전에 끝났으면 지났다"로, 사용제한은 "그 해 12월 31일까지 기간 안"으로 계산한다. 연도 중간에 결산하는 법인(6월 결산 등)은 `y*10000+101`이 사업연도 시작보다 뒤라 유예기간 계산이 실제 개시일보다 느슨할 수 있으니 검토할 때 본다.

## 조문 근거가 아니라 판례 법리인 규칙
`MandatoryArea`, `NonprofitExempt`, `NoClaim`, 사택(`officerHousing`), 보험사업자 보유(`insurerHolding`, 99두11738), 무상주, `Held`. 착공 간주 사용(`ConstructionAsUse`)은 구 규칙 제18조(제1818호 ⑤항, 제1835호부터 ⑥항)이고 적용 시기(1990 사업연도부터)는 제1818호 부칙 제2조와 96누3906에 맞는다.

## 취득일
`acquired`는 판결이 취득일로 적은 날, `settled`는 대금청산일이다. 유예기간·취득 전 판정은 `AcquiredOn`(둘 중 하나)을, 사용제한의 취득 후 요건은 `acquired`만 본다.

## 주의할 전제
- `Restricted`의 `blocksPurpose`는 평가적 전제다. `MandatoryArea`, `GraceOver`의 `gracePassed`, 주업(`mainLine`)은 법원의 결론과 겹치기 쉬워 다툼이 그 점이면 전제로 받지 않는다.
- `ConstructionAsUse`는 그 해가 시작하기 전에 착공하고 중단 없이 계속한 때만 인정한다.
