# ltx106 규칙 설계 메모 (새 대장 구조)

에이전트 한 명이 설계하고 옮겼다. 다른 에이전트나 사람의 검토는 없었다.

## 모양

- 정의 하나는 분리과세 또는 별도합산의 **한 갈래(호)**다. 옛 `classify`처럼 종합합산·별도합산·분리과세 가운데 하나를 계산하지 않는다.
  다른 갈래가 모두 아니라는 것은 판결에 없는 "없음" 전제를 요구하기 때문이다.
- 그래서 `¬ SepX`꼴 목표는 다툰 갈래만 말하고 처분 전체의 적법을 말하지 못한다. 모두 `weak_goals`에 넣었다.
  약하지 않은 목표는 `SepHouseExcess w`(91누10985) 하나다.
- `conclusion_ko`의 lawful/unlawful은 과세관청이 적용한 구분을 기준으로 한다. 파기환송은 그 방향이다.

## 옛 Bool 입력이 바뀐 것

| 옛 입력 | 새 구조 |
|---|---|
| ratioBelow | 원자 사실 `ratioBelowPct` + 시기별 기준 `ratioThreshold` |
| residential | 원자 사실 `residential` + `ResidentialExcluded`(2004까지) |
| construction, completed | 착공일·허가일(원자), 완공 `completed`(평가) |
| haltJustified | 중단 개월(원자) + `haltJustified`(평가) |
| farmed | 원자 `cultivated`. 개인·소재지·용도지역 요건은 `farmOwnerOk`(평가, 긍정 결론에 안 씀) |
| residentFarmer, urban, greenZone | 위 `farmOwnerOk`로 묶음(이 영역 판결에 그 사실이 없다) |
| forestKind, acq, ownedSince | 구역·취득원인·취득일(원자) + `ForestOwnedInTime` |
| manufacturing, sepZone, withinStd | 용도 `buildingUse`(원자), 지역·기준면적 `factoryAreaOk`(평가, 긍정 결론에 안 씀) |
| approval, siteUse | `powerAcq`, `facilityOnLand`(원자), `indispensable`(평가) |
| itemSubject, itemUse | 버렸다. 판결이 다툰 호만 따로 옮겼다(`SepDevSite`, `SepKlcSupply`, `SepHousing`, `SepIndustrialWindow`, `SepSchoolOwned`, `SepPower`) |

옛 calibrated 보정 가운데 '건축 중인 주거용은 주거용 건축물이 아니다'(2007두14237)와 '승인 면제 취득도 2003년 전부터 포함'(2006두2626)은
가져오지 않았다. 두 쟁점은 문언과 반대 결론이 나 `rule_conflict`다.

## 자기 법리로 증명한 쟁점

`farm_actual`(98두3464-1, 2000두9847-1), `direct_use`(2009두5008-1), `repair_not_factory`(2009두9390-1),
`dev_act_only`(2011두19963-1), `basement_floor`(2012두7073-3), `lease_not_supply`(2013두10687-1),
`electricity_act_only`(2021두40027-1), `supply_by_sale`(2026두30417-1), `attached_by_enclosure`(91누10985-1).

사람이 볼 것:
- `repair_not_factory`, `electricity_act_only`, `supply_by_sale`은 판결이 조문을 해석해 낸 일반 문장이지만 그 사건의 결론과 매우 가깝다.
  이를 법리로 인정하지 않으면 2009두9390-1, 2021두40027-1, 2026두30417-1은 증명이 아니다.
- `lease_not_supply`의 문장(2013두10687 s12)은 대법원이 수긍한 원심 판단 안에 있다.
- 집단에너지사업법 제48조의 의제(2021두40027)는 규칙에 없다. `powerLicence`가 하나의 값이라 의제 허가를 전기사업법 허가로 세지 않는다.

## 규칙의 범위

- `AggBuilding`에는 무허가 제외와 적용배율이 없고, `SepFarm`·`SepFactory`·`SepHousing`·`SepDevSite`는 일부 요건만 담는다.
  긍정 결론의 목표로 쓰지 않는다(`rules.json`의 goals에 없다).
- `HousingPlanExempt`는 판결 2011두5551 s11, 2012두7073 s12가 옮긴 주택법 제16조 ①·시행령 제15조 ②의 문언이다. 법령 이력과 대조하지 않았다.
- `HaltExcluded`, `PermittedConstruction`은 과세기준일로 가르지 않는다. 앞의 것은 '건축 중'을 별도합산에 넣은 1990. 6. 29. 이후,
  뒤의 것은 2019. 1. 1. 이후 문언이다. 이 영역에서는 부정 결론에만 쓴다.
- 우선순위가 부딪치는 규칙 쌍은 만들지 않았다(갈래마다 따로 판단한다).

## 조문 대조

legalize-kr `kr/지방세법/시행령.md` 이력에서 확인: 영 제12783호(662㎡, 개인 농지), 제13536호(토지개발공사 5년 단서),
제14481호(비율 10%, 건축 중 제외), 제14878호(3%, 1996. 1. 1.), 제14988호(상속, 1996. 4. 27.), 제16673호(합병, 2000. 1. 1.),
제17052호(주거용 제외), 제19817호(제132조), 제21528호(⑤ 24호), 제28524호(제22조), 제30728호(제102조 ⑥ 5호),
제31343호(제102조 ⑦ 5호), 제32293호(제103조 ① 3호).

확인 못 함: 구 지방세법 시행규칙 제72조·제104조의9(판결 인용만 봄), 주택법·도시정비법의 당시 조문(판결 인용만 봄),
제131조의2 ① 2호(2012두7073, 판결 s43의 인용만 봄), 2010. 5. 31. 2% 개정의 부칙 적용례는 확인했으나 이 영역에 해당 사건이 없다.
