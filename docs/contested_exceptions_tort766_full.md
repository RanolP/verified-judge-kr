# tort766 증명 103건: 다툰 시효 항변 전수 확인

2026-12-25. 기준 커밋 a3258802. 에이전트가 한 검토이며 사람 검토 전이다.

## 결과

- 103건 판정: 목표에 드러남 53, 전제에 드러남 44, 애매 3, 공백 2, 고침 1.
- 고친 것: 2025다211537-1.
- 공백(지어내지 않음): 2002다11441-1, 97다44539-1.
- 상고심이 파기한 판단을 쓴 증명: 여섯 영역에서 2007나4288-3(표시), 2020노1052-1(앞 회차에 고의 전제를 뺌. 남은 부분은 아래에 표시).

## 방법

- 증명이 있는 tort766 판결 93건의 원문을 처음부터 끝까지 읽었다. 그 뒤 판결마다 '주장·항변·상고이유'와 '시효·권리남용·신의칙'이 함께 있는 문장을 다시 뽑아 표를 대조했다.
- 판정의 뜻
  - 목표: 다툰 것에 대한 법원의 답이 목표 명제에 있다(`DefenseBarred`, `LateAfterRelief`, `LongExcluded`, 청구 근거에 따른 부적용, `¬ waived`·`NoBarGround`).
  - 전제: 다툰 것이 기산점이어서 답이 `knewOn`·`tortOn` 전제에 있고, 목표의 증명이 그 전제에 기댄다.
  - 애매: 배척 판단 일부가 목표에 없으나 받을 술어가 없거나, 순환에 걸려 유지하고 표시한다.
  - 공백: 배척 판단을 받칠 어휘나 문장이 없다.
- '전제' 판정 44건은 전제를 뒤집은 반례를 건마다 Lean으로 만들지 않았다. 문장 대조로 판정했다.

## 고친 것: 2025다211537-1

- 다툼: 시효 완성 항변이 권리남용이라는 재항변. 법원이 배척했고(s57·s58) 대법원이 수긍했다(s59). 그런데 쟁점 1의 목표는 `Lapsed w`뿐이었고, 배척은 미증명 쟁점 2에만 있었다.
- 고치기 전 재현(Lean 통과): 쟁점 1의 전제(`basis = .tort`, `claimDate = some 20211013`, `tortOn 20110117`)를 모두 채우고 `obstructed`가 참인 세계에서 `Lapsed m ∧ DefenseBarred m`.
- 고친 것: s57·s58의 세 판단을 전제로 더하고 목표를 `Lapsed w ∧ ¬ w.obstructed ∧ (∀ d, ¬ w.barLiftedOn d) ∧ ∀ d, ¬ w.trustGivenOn d`로 바꿨다. `rules.json`의 허용 목표에 이 모양을 더했다. `grosslyUnfair`를 다툰 문장은 없어 넣지 않았다.
- 고친 뒤: 같은 세계에서 새 목표의 부정이 증명된다. 사건 파일이 컴파일된다. 증명 수는 그대로다.

## 공백

- 2002다11441-1: 상법 399조의 소 제기로 불법행위 채권의 시효가 중단됐는지 다퉜고 대법원이 부정했다. `Interrupted`는 승인·최고만 말하고 재판상 청구의 어휘가 없다(`ledger_gaps.txt`에 이미 있다).
- 97다44539-1: 상고심에서 처음 나온 최고·승인 주장을 '인정할 증거도 없다'고 배척했다. 증거 없음을 반대 사실로 뒤집지 않았다. 전제를 모두 채우고 승인이 3년 간격으로 이어진 세계에서 `Lapsed m ∧ Interrupted m`이 증명된다(Lean 통과). `ledger_gaps.txt`에 적었다.

## 상고심이 파기한 판단을 쓴 증명 (여섯 영역)

### 찾은 방법

1. 여섯 영역의 증명 290건이 나온 판결의 출처 법원을 대장에서 모았다. 하급심 출처는 3건이다: 2007나4288-3, 2020노1052-1·2.
2. precedent-kr의 `.md` 68,066개에서 두 사건 번호를 본문까지 검색하고 `【원심판결】` 줄과 대조했다. 2007나4288의 상고심은 2009다22549(2012. 5. 24.), 2020노1052의 상고심은 2022도742다. 2007나4288의 환송 후 원심 판결문은 이 번호 검색으로는 찾지 못했고, 재상고심 2013다67587은 대장에 있다.
3. 대법원 출처는 주문에 '파기'가 있는 판결의 증명 115건(tort766 47, lease3 26, wage36 17, traffic3 16, pit96 7, lux13 4)을 추렸다(주문 표기가 다른 2019다276307은 따로 확인했고 상고 기각이다). 쟁점마다 전제·결론 문장과 대법원의 배척 문장을 나란히 놓고, 전제가 파기된 원심 설시에서 왔는지 대조했다. 문장 위치로 갈리지 않는 것은 원문 문단을 읽었다.

### 결과

| 증명 | 파기된 판단 | 처리 |
|---|---|---|
| tort766 2007나4288-3 | 원심 전부 파기. 상고심은 권리남용을 인정했다. `¬ trustGivenOn` 유형은 상고심이 따로 판단하지 않았다 | 그대로 두고 표시(대장 note) |
| wage36 2020노1052-1 | 근로기준법 부분 전부 파기(2022도742 s21·s23). 근로자성은 수긍(s10). 고의 판단은 앞 회차에 전제에서 뺐다. `w.owed`는 임금·수당 일부에 시효가 지나 지급의무를 다툴 근거가 있다는 파기 이유와 닿는다 | 유지하고 표시. 사람이 정할 것 |

2020노1052-2(퇴직급여법 부분)는 상고심이 수긍했다(s13). 대법원 출처 115건에서는 파기된 원심 판단을 전제나 목표로 쓴 것을 찾지 못했다.

앞 회차 문서와 2007나4288 note에는 상고심이 2009다68620으로 잘못 적혀 있었다(2009다68620은 서울고법 2008나49129의 상고심이다). 2009다22549로 바로잡았다.

## 103건

| 쟁점 | 목표 | 다툰 시효 관련 항변 | 판정 | 비고 |
|---|---|---|---|---|
| 2000다16893-1 | `¬ ShortLapsed w` | 기산점(손해를 안 날), 10년은 제척기간이라 중단 없음 | 전제 | 단기: knewOn 하한. 10년 부분은 이 목표(¬단기) 밖 |
| 2000다22249-1 | `Lapsed w` | 기산점(관련 형사재판 확정까지 진행 안 함) | 전제 | knewOn 19920422 |
| 2001다60392-1 | `DefenseBarred w` | 권리남용(권리행사 방해) | 목표 | obstructed |
| 2001다9496-1 | `¬ ShortLapsed w` | 기산점(후발손해), 권리포기 약정 | 전제 | knewOn 하한. 권리포기 약정은 시효 항변이 아님 |
| 2002다11441-1 | `Lapsed w` | 기산점, 재판상 청구(상법 399조 소)에 의한 중단 | 공백 | 기산점은 전제(knewOn). 중단 배척은 받는 술어가 없음(ledger_gaps.txt) |
| 2002다72156-1 | `Lapsed w` | 기산점(국회 개원 후), 신뢰보호 | 전제 | tortOn 19930224. 보상 약속에 대한 신뢰는 기산점 문제로 판단 |
| 2004다33469-1 | `Lapsed w ∧ ¬ w.waived ∧ NoBarGround w` | 기산점, 권리남용, 시효이익 포기 | 목표 | Lapsed ∧ ¬waived ∧ NoBarGround (앞 회차에 고침) |
| 2004다33469-2 | `Lapsed w` | 법률상 장애, 압력에 의한 장애 | 애매 | 법률상 장애 부정은 tortOn 상한에만 담김 |
| 2005다32913-1 | `¬ ShortLapsed w` | 단기 기산점 | 전제 | knewOn 하한 |
| 2005다51471-1 | `¬ ShortLapsed w` | 단기시효 적용 여부, (시효 아닌) 신의칙 | 목표 | ¬ShortLapsed. 손해배상청구 자체의 신의칙 주장은 시효 항변이 아님 |
| 2005다65579-1 | `¬ ShortLapsed w` | 상법 401조에 766조 1항 적용, 기산점 | 전제 | 청구 근거가 불법행위가 아님 / knewOn 하한 |
| 2006다17539-3 | `¬ ShortLapsed w` | 단기 완성(기산점) | 전제 |  |
| 2006다17539-4 | `DefenseBarred w` | 장애사유 뒤 상당한 기간, 권리남용 | 목표 | DefenseBarred |
| 2006다17539-5 | `LateAfterRelief w` | 권리남용(상당한 기간 도과) | 목표 | LateAfterRelief |
| 2007나4288-3 | `Lapsed w ∧ ∀ d, ¬ w.trustGivenOn d` | 권리남용(장애·신뢰), 반인도범죄 배제, 법률상 장애 | 애매 | ¬trustGivenOn만 목표. 나머지는 상고심 2009다22549가 파기. 유지하고 표시 |
| 2007다83991-2 | `Lapsed w` | 단기 기산점 | 전제 | knewOn |
| 2008다88832-1 | `Lapsed w ∧ NoBarGround w` | 기산점(유죄확정), 권리남용 | 목표 | Lapsed ∧ NoBarGround |
| 2009다66969-1 | `DefenseBarred w` | 권리남용(객관적 장애, 현저한 부당) | 목표 | DefenseBarred |
| 2009다66969-2 | `Lapsed w` | 계속적 불법행위(기산점) | 애매 | 계속성 부정은 tortOn 상한에만 담김. 이 부분의 권리남용 판단은 없음 |
| 2009다72599-1 | `DefenseBarred w` | 권리남용 | 목표 | DefenseBarred |
| 2010다54566-1 | `¬ LongLapsed w` | 장기 기산점 | 전제 | tortOn 상·하한 |
| 2010다54566-2 | `¬ LongLapsed w` | 장기 기산점 | 전제 | tortOn 상·하한 |
| 2010다71592-1 | `¬ ShortLapsed w` | 단기 기산점(무죄확정) | 전제 | knewOn 하한 |
| 2010다7577-1 | `¬ ShortLapsed w` | 단기 기산점, 가압류 중단 범위 | 전제 | knewOn 하한. 단기 미완성이라 중단 범위는 결론에 영향 없다고 판시. 책임제한 신의칙 주장은 시효가 아님 |
| 2011다36091-1 | `DefenseBarred w` | 권리남용 | 목표 | DefenseBarred |
| 2011다54709-1 | `Lapsed w ∧ ¬ w.waived ∧ NoBarGround w` | 기산점, 시효이익 포기, 권리남용 | 목표 | Lapsed ∧ ¬waived ∧ NoBarGround |
| 2012다202819-2 | `DefenseBarred w` | 권리남용(신뢰 부여, 특별한 사정) | 목표 | DefenseBarred |
| 2012다203652-1 | `DefenseBarred w` | 권리남용 | 목표 | DefenseBarred |
| 2012다203911-2 | `DefenseBarred w` | 권리남용(신뢰 부여) | 목표 | DefenseBarred. 원심의 다른 사유(현저한 부당)는 잘못이라 했고 전제로 쓰지 않음 |
| 2012다204273-1 | `DefenseBarred w` | 권리남용(상당한 기간) | 목표 | DefenseBarred |
| 2012다204273-2 | `LateAfterRelief w` | 권리남용(상당한 기간 도과) | 목표 | LateAfterRelief |
| 2012다204693-2 | `DefenseBarred w` | 권리남용 | 목표 | DefenseBarred |
| 2012다204747-2 | `DefenseBarred w` | 권리남용 | 목표 | DefenseBarred |
| 2013다16602-2 | `DefenseBarred w` | 권리남용 | 목표 | DefenseBarred |
| 2013다200568-1 | `DefenseBarred w` | 권리남용 | 목표 | DefenseBarred |
| 2013다200568-2 | `LateAfterRelief w` | 권리남용(상당한 기간 도과) | 목표 | LateAfterRelief |
| 2013다201844-2 | `DefenseBarred w` | 권리남용(재심무죄·형사보상 뒤 기간) | 목표 | DefenseBarred |
| 2013다203529-2 | `Lapsed w ∧ LateAfterRelief w` | 기산점, 권리남용 | 목표 | Lapsed ∧ LateAfterRelief |
| 2013다205341-1 | `DefenseBarred w` | 권리남용(장애 해소 뒤 기간) | 목표 | DefenseBarred |
| 2013다209831-1 | `DefenseBarred w` | 권리남용(장애 해소 뒤 기간) | 목표 | DefenseBarred |
| 2013다210220-1 | `LateAfterRelief w` | 권리남용(상당한 기간) | 목표 | LateAfterRelief |
| 2013다215843-2 | `¬ ShortLapsed w` | 단기 기산점 | 전제 | knewOn 하한 |
| 2013다217467-3 | `DefenseBarred w` | 권리남용 | 목표 | DefenseBarred |
| 2013다23464-3 | `DefenseBarred w` | 권리남용 | 목표 | DefenseBarred |
| 2013다23464-4 | `LateAfterRelief w` | 권리남용(상당한 기간 도과) | 목표 | LateAfterRelief |
| 2013다23464-5 | `LateAfterRelief w` | 권리남용(상당한 기간 도과) | 목표 | LateAfterRelief |
| 2013다67587-4 | `DefenseBarred w` | 권리남용(객관적 장애) | 목표 | DefenseBarred |
| 2013다73957-3 | `DefenseBarred w` | 권리남용(장애 해소 뒤 기간) | 목표 | DefenseBarred |
| 2014다230535-2 | `DefenseBarred w` | 권리남용(장애, 상당한 기간) | 목표 | DefenseBarred |
| 2016다11257-1 | `Lapsed w` | 단기 기산점(여명 연장 손해) | 전제 | knewOn 상한 |
| 2016다211606-2 | `LongExcluded w` | 장기 완성 항변, 권리남용 | 목표 | LongExcluded(장기 부적용)로 결론을 유지. 원심의 권리남용 이유는 대법원이 쓰지 않음 |
| 2016다259363-2 | `LongExcluded w` | 장기 완성 항변, 권리남용 | 목표 | LongExcluded |
| 2018다224408-4 | `LongExcluded w` | 국가재정법 5년 완성 | 목표 | LongExcluded |
| 2018다233686-3 | `LongExcluded w` | 장기 완성, 권리남용 | 목표 | LongExcluded |
| 2018다238865-3 | `LongExcluded w` | 장기 완성, 권리남용 | 목표 | LongExcluded |
| 2018다239455-1 | `LongExcluded w` | 장기 완성, 권리남용 | 목표 | LongExcluded |
| 2018다247715-2 | `LongExcluded w` | 장기 완성 | 목표 | LongExcluded. 사인 피고들의 권리남용 부분은 이 쟁점 밖 |
| 2018다286925-1 | `LongExcluded w` | 장기 완성, 권리남용 | 목표 | LongExcluded |
| 2018다303653-4 | `DefenseBarred w` | 권리남용(객관적 장애) | 목표 | DefenseBarred |
| 2018다47533-4 | `DefenseBarred w` | 권리남용(객관적 장애) | 목표 | DefenseBarred |
| 2019다17485-4 | `DefenseBarred w` | 권리남용(객관적 장애) | 목표 | DefenseBarred |
| 2019다208021-2 | `DefenseBarred w` | 권리남용(객관적 장애) | 목표 | DefenseBarred |
| 2019다220526-4 | `¬ ShortLapsed w` | 단기 기산점 | 전제 | knewOn 하한 |
| 2019다231625-1 | `LongExcluded w ∧ ¬ ShortLapsed w` | 장기 완성, 단기 완성 | 목표 | LongExcluded ∧ ¬ShortLapsed |
| 2019다241455-1 | `¬ ShortLapsed w` | 단기 기산점(불법행위 당시) | 전제 | knewOn 하한 |
| 2019다276307-2 | `LongExcluded w ∧ ¬ ShortLapsed w` | 장기·단기 완성 | 목표 | LongExcluded ∧ ¬ShortLapsed |
| 2019다282197-2 | `¬ LongLapsed w` | 장기 기산점 | 전제 | tortOn 상·하한 |
| 2019다3226-4 | `DefenseBarred w` | 권리남용(객관적 장애) | 목표 | DefenseBarred |
| 2020다205455-2 | `¬ ShortLapsed w` | 단기 완성(기산점) | 전제 | knewOn 하한 |
| 2020다206564-2 | `¬ ShortLapsed w` | 단기 기산점, 권리남용 | 전제 | 단기 미완성이라 권리남용 판단이 필요 없음 |
| 2020다236848-1 | `¬ ShortLapsed w` | 상법 399조 책임에 단기시효 | 목표 | 청구 근거가 불법행위가 아니어서 766조 1항 부적용 |
| 2020다236848-2 | `¬ ShortLapsed w` | 상법 401조의2·399조 책임에 단기시효 | 목표 | 위와 같음 |
| 2021다213477-4 | `¬ ShortLapsed w` | 단기 기산점 | 전제 | knewOn 하한 |
| 2021다220642-1 | `Lapsed w` | 장기 완성(기산일=지급일), 상사 5년 | 목표 | Lapsed(장기). 상사시효는 Lapsed의 참을 바꾸지 않음 |
| 2021다229588-5 | `¬ ShortLapsed w` | 단기 기산점 | 전제 | knewOn 하한. 신의칙·실효 주장은 별개 청구 |
| 2025다211537-1 | `Lapsed w ∧ ¬ w.obstructed ∧ (∀ d, ¬ w.barLiftedOn d) ∧ ∀ d, ¬ w.trustGivenOn d` | 장기 기산점, 권리남용 | 고침 | 목표에 ¬obstructed ∧ ¬barLiftedOn ∧ ¬trustGivenOn을 더함 |
| 2025다216025-2 | `¬ ShortLapsed w` | 소멸시효 완성(상법상 책임) | 목표 | 단기 부적용(청구 근거) |
| 63다626-1 | `¬ ShortLapsed w` | 단기 기산점, 재판상 청구 | 전제 | knewOn 하한으로 단기 미완성 |
| 70다452-2 | `¬ ShortLapsed w` | 단기 완성 | 전제 | knewOn |
| 74다3-2 | `Lapsed w` | 장기 기산점 | 전제 | tortOn 상한 |
| 74다647-1 | `Lapsed w` | 장기 기간 계산(기산점) | 전제 | tortOn |
| 79다586-2 | `¬ ShortLapsed w` | 단기 기산점, 증명책임 | 전제 | knewOn 하한 |
| 86다카536-2 | `¬ ShortLapsed w` | 단기 기산점(2차 감정) | 전제 | knewOn 하한 |
| 87다카2005-1 | `¬ ShortLapsed w` | 단기 기산점(후유증) | 전제 | knewOn 하한 |
| 88다카32500-2 | `¬ ShortLapsed w` | 단기 기산점 | 전제 | knewOn 하한 |
| 89다카6584-1 | `¬ ShortLapsed w` | 단기 기산점(무죄확정) | 전제 | knewOn 하한 |
| 90다16474-2 | `Lapsed w` | 항변 채택 다툼(소송절차·헌법 위반 주장) | 전제 | tortOn. 절차·헌법 주장은 시효의 예외 사유가 아님 |
| 90다카17153-2 | `Lapsed w` | 단기 기산점(강박에서 벗어난 날) | 전제 | knewOn 상한 |
| 91다40146-2 | `Lapsed w` | 단기 기산점(약속어음금 소송) | 전제 | knewOn 상한 |
| 92다2011-1 | `Lapsed w ∧ ¬ w.waived` | 단기 기산점, 시효이익 포기 | 목표 | Lapsed ∧ ¬waived |
| 93다23879-1 | `Lapsed w` | 단기 기산점(둘째 상고이유는 부적법) | 전제 | knewOn |
| 94다13435-2 | `¬ LongLapsed w` | 장기 기산점, 환매권 소송에 의한 단기 중단 | 전제 | ¬장기: tortOn. 단기 중단 다툼은 미증명 쟁점 -3의 것 |
| 94다30263-1 | `¬ ShortLapsed w` | 단기 완성(의사능력·기산점) | 전제 | knewOn 하한 |
| 95다29895-3 | `DefenseBarred w` | 단기 완성, 권리남용(조치 불필요 신뢰) | 목표 | DefenseBarred |
| 95다30352-1 | `¬ ShortLapsed w` | 단기 기산점 | 전제 | knewOn 하한 |
| 95다32228-1 | `¬ ShortLapsed w` | 단기 기산점(후발 진단) | 전제 | knewOn |
| 95다33450-1 | `¬ ShortLapsed w` | 단기 기산점(위증 유죄 확정) | 전제 | knewOn 하한 |
| 95다37421-1 | `Lapsed w` | 단기 완성(대위 청구의 기산점) | 전제 | knewOn |
| 97다36613-1 | `¬ LongLapsed w` | 장기 기산점(손해 현실화) | 전제 | tortOn 상·하한 |
| 97다44539-1 | `Lapsed w` | 장기 기산점, 최고·승인 중단(상고심 첫 주장) | 공백 | 기산점은 tortOn 상한. 중단은 '증거 없다'라 뒤집지 않음 |
| 98다30285-1 | `Lapsed w` | 계속적 손해의 기산점 | 전제 | knewOn 상한 |
| 98다34126-2 | `¬ ShortLapsed w` | 단기 기산점(대표자 가담) | 전제 | knewOn 상·하한 |
| 99다42797-1 | `¬ ShortLapsed w` | 단기 기산점(후발손해), 권리포기 약정 | 전제 | knewOn 하한. 권리포기 약정은 시효 항변이 아님 |
