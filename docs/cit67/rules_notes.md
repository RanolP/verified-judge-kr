# cit67 새 규칙의 설계 이유

파일: `VerifiedJudgeKr/CIT/Disposition/Rules.lean`, `rules.json`. 대장은 `ledger/`, 판결 파일은 `VerifiedJudgeKr/CIT/Disposition/Cases/`.
`README.md`와 `versions.md`는 옛 규칙(`VerifiedJudgeKr/CIT/Disposition*.lean`)의 문서다. 옛 코드는 지우지 않았고, 새 규칙은 옛 규칙을 읽지 않는다.
사람 검토 전이다. 다른 에이전트의 검토도 받지 않았다(이 작업 환경에 그 수단이 없었다).

## 구조

- 원자 사실(`position`, `booking`, `gain`, `fundUse`, `disposed`, `estimated`, `benefit` 등)은 `Findings`, 법원의 평가는 `Assessments`(Prop)로만 받는다.
- 사외유출(`Outflowed`)은 장부 처리나 이득의 유형에서 나온다. "특별한 사정" 꼴의 예외는 본문에 넣지 않고 따로 정의했다
  (`NominalDebtRetention`, `RecoveryPremised`, `EmployeeRetention`, `DebtRetention`, `InKindRetention`, `CompanyUse`, `retained`).
  그 예외를 다툰 적법 판결은 예외 부정을 함께 담은 목표를 증명한다.
- `Chargeable`은 시행령 제106조 제1항 제1호·제2항(구 제94조의2)의 귀속자별 처분을 옮겼다. `Voided`, `DividendAllowed`,
  `PersonalDisposalAllowed`, `CompanyUse`는 포함하지 않는 별도 차단 사유다.
- 현실귀속 과세(`ActualChargeable`)는 소득처분과 별개의 근거라 따로 두었다.

## 옛 Bool 입력이 된 것

| 옛 입력의 뜻 | 새 규칙 |
|---|---|
| 사외유출 여부(`outflow`) | `booking`·`gain`에서 `Outflowed`로 도출. 예외는 평가 술어 |
| 실질적 대표자(`realRep`) | `position`·`performed`·`suspended`와 `stakeQualified`·`leftTrusteeRole` |
| 귀속자 종류 | `position`, `gain` |
| 귀속 불분명 | 평가 술어 `unattributed` |
| 추계 | `estimated` |
| 회수 | 영향 없음(법리 `recovery_irrelevant`). 제106조 제4항은 `AmendmentRetentionBarred` |

## 가져오지 않은 옛 보정

- "사외유출이 확정되지 않으면 판단 유보"(`calibrated`): 특정 환송 사건에 맞춘 것이라 버렸다. 새 증명은 ∀ w라서 유보 개념이 필요 없다.
- 날짜를 판결의 사실 판단으로 대신 받던 방식: 새 규칙에서도 날짜 축은 위헌(`Voided`)에만 있다.

## 모형이 말하지 않는 것

- 금액의 범위(매출누락 전액인지 원가를 뺀 차익인지, 재직일수 안분): 90누3751, 93누7211, 97누19151은 이 때문에 미증명이다.
  85누556, 86누897, 82누229는 증명됐지만 금액 부분은 옮기지 않았다.
- 귀속연도(98두7350-2).
- 증명책임 실패에서 결론을 내는 것(2003두15300, 2014두45246, 81누6, 98두16347-2): 그 판단이 곧 결론이라 전제로 받지 않았다.
- 조문의 효력(위임 범위): 2002두1854-1, 2006두187-1, 2007두11382-1.

## 해석이 들어간 곳(사람 확인 필요)

- 82누239: 판결의 "가공부채"와 무변제 상계를 2000두3726의 "명목만의 가공채무"로 읽었다.
- `position`의 `registeredRep`: 판결이 "대표이사"·"대표자"라고만 해도 등기 대표자로 읽었다(2010두20805, 82누229, 85누556 계열).
- 2010두11108: "등재된 바 있다고 볼 증거가 없다"를 `unregisteredManager`로 옮겼다.
- `DeemingBarred`의 `position`은 처분 대상자가 아니라 금액의 귀속자다(90누6163).
- 2010두7796: 손해배상청구권을 가졌다가 회수한 가공경비는 유보라고 했다. "사후 회수는 영향 없다"(95누9365 등)와의 경계가 규칙에 없다.
- 2010두11108의 엄격 해석과, 사실상 대표자를 인정한 2007두11382·90누1472의 관계.

## 조문 확인 범위

법령 원문은 싣지 않는다. 경로·공포번호·sha256은 `data/statutes/`의 index.tsv에 있다(`rules.json`의 `statutes`).

- 원문을 읽고 sha256을 대조함: 법인세법 시행령 제94조의2(대통령령 제10119호, 제13195호, 제14468호), 제106조(제15970호, 제17033호, 제22035호).
- 확인하지 못함: 1981년 전 시행령(79누322, 82누229, 82누339의 당시 조문), 제15970호 전의 다른 중간 버전과 제106조의 그 밖의 버전,
  법률 제32조·제67조 본문, 소득세법과 같은 법 시행령(제25조·제49조·제111조는 판결문의 인용만 보았다), 상속세 및 증여세법,
  헌법재판소 결정 원문, law.go.kr 대조.
- 지분 30% 대표자 경로는 제13195호부터로 두었다. 그 전 "대표자가 2인 이상이면 사실상의 대표자"(제10119호)는 규칙에 없다.

## 법리 표시

`rules.json`의 `doctrines.sources`에는 그 법리를 일반 문장으로 적은 판결을 넣었다. 앞선 판결을 인용해 다시 적은 판결도 들어 있어,
"자기 법리로 증명"(`same_case_doctrine`)은 넓게 센 값이다.
