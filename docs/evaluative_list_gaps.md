# 평가 술어 목록(`evaluative`·`rule_predicates`)의 빠짐

- **기준:** 시작 커밋 `bce42038`의 Rules·rules.json·대장. 다른 작업이 규칙을 고치는 중이라 최신이 아닐 수 있다. 규칙·대장·Lean은 고치지 않았다.
- **판정은 사람 검토 전이다.** 스크립트로 추리고 정의·주석·출처 문장을 읽어 나눴다.

## 1. build.py가 두 목록을 쓰는 방식

`scripts/ledger/build.py`의 `check`는 두 목록의 합집합을 **findings(인정사실)의 prop에 나온 식별자**와 견준다(`bad = ids & (evaluative | rule_predicates)`). 하나라도 겹치면 실패한다.

- assessments(판단 전제)에는 이 검사가 없다.
- 이름만 견준다. 타입·정의·주석은 보지 않는다. 열거형 생성자에 담긴 평가도 이름이 목록에 없으면 지나간다.
- `goal`·`partial.goal`·`proof`에는 쓰지 않는다.

그래서 목록에 있어야 하는 것은 (가) 값을 정하려면 법적 기준을 적용해야 하는 필드·술어, (나) 규칙이 사실에서 끌어내는 결론·중간 판단의 이름 전부다.

## 2. 결과

- 본 영역 61개(rules.json이 있는 전부). 못 본 영역 없음. 다만 영역 안에서 읽지 않은 필드가 있다(6절).
- 빠짐 확실 (가) 17개, (나) 12개. 경계 18개(사실로도 쓰여 목록에 넣으면 맞는 전제까지 막힐 수 있음. 사람이 정할 것).
- 확실·경계 이름을 facts로 받은 행 72개: 증명 39(맞음 13·틀림 4·애매 22), 부분 7(맞음 0·틀림 5·애매 2), 미증명 26(맞음 15·틀림 1·애매 10).
- (나)의 이름을 facts로 받은 사건은 없다.
- "주석이 평가라고 적은" vat26 술어 11개(`[평가]`)는 이 커밋에서 모두 `evaluative`에 있다. 요청에 적힌 두 술어는 이 커밋에서 재현하지 못했다.

## 3. 증명에 걸리는 것

"틀림"은 원문이 평가인데 사실로 받은 것이다. 전제가 틀렸다는 것은 분류가 잘못됐다는 뜻이고, 증명을 깨 보거나 결론이 거짓인지 보지는 않았다.

### 틀림

| 영역 | 쟁점 | 상태 | 전제@문장 | 이름 | 판정 | 원문과 이유 |
|---|---|---|---|---|---|---|
| cit25 | 92누18320-1 | 부분 | f1@s13 | `soldBelowNormal` | **틀림** | 저가양도(시가 비교)는 법원의 평가 「원고가 이 사건 부동산을 그 판시와 같이 저가양도한」 |
| pit88 | 2010두23644-1 | 부분 | f3@s18 | `void` | **틀림** | "확정적으로 무효"는 법적 평가 「모두 확정적으로 무효」 |
| pit88 | 96누8901-1 | 증명 | f1@s13 | `void` | **틀림** | "무효인 양도행위"는 법적 평가 「무효인 이 사건 임야의 양도행위」 |
| pit88 | 98두5811-1 | 증명 | f3@s9 | `void` | **틀림** | "확정적으로 무효"는 법적 평가 「확정적으로 무효가 되었다고 할 것」 |
| gift2 | 2022두51567-1 | 부분 | f2@s33 | `relatedToCounterparty` | **틀림** | "특수관계에 있었다" 「전환 당시 ○○○와 특수관계에 있었다」 |
| copyright | 2004다18736-1 | 부분 | f1@s10 | `partsInEarlierWorks` | **틀림** | 구전가요에 "다소의 변형에 불과"라는 동일·유사 평가 「구전가요에서 따온 리듬, 가락, 화성에」 |
| copyright | 2005다44138-1 | 부분 | f2@s11 | `similarPartsFromOriginal` | **틀림** | 원작의 "창작적 표현"이라는 평가 「위와 같은 부분들은 위 프랑스어 원작소설의 창작적 표현이지」 |
| copyright | 2011도10872-1 | 증명 | f1@s11 | `obsceneContent` | **틀림** | "음란한 내용"은 법적 평가 「음란한 내용이 담긴 영상저작물」 |
| copyright | 2016도8040-1 | 증명 | f1@s12 | `principalInfringementOngoing` | **틀림** | "침해행위가 계속되는 중" 「공중송신권 침해행위가 계속되는 중에」 |

### 애매

| 영역 | 쟁점 | 상태 | 전제@문장 | 이름 | 판정 | 원문과 이유 |
|---|---|---|---|---|---|---|
| cit52 | 2003두12493-1 | 부분 | f3@s10 | `unrelated` | **애매** | 회사와 대주주를 "특수관계인"이라 한 문장. 관계 사실과 평가가 섞임 「성우정보통신 주식회사가 1998. 10.…계인 사이에 이루어진 거래」 |
| cit93 | 2010두11948-1 | 증명 | f2@s11 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「영국의 유한 파트너십(limited partnership)인 원고들」 |
| cit93 | 2010두25466-1 | 증명 | f2@s11 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「케이만군도의 유한 파트너십(limited…a Pacific L.P.」 |
| cit93 | 2011두12917-1 | 증명 | f2@s12 | `ownerState` | **애매** | 실질 보유 주체를 정한 판단(엄격히 보면 틀림) 「미국 델라웨어주의 (회사명 2 생략) 또… 이 사건 파트너십 양수인」 |
| cit93 | 2011두7311-1 | 증명 | f2@s16 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「케이만군도에 소재하는 유한 파트너십(Li…hip)인 소외 10 회사」 |
| cit93 | 2015두2611-1 | 증명 | f2@s14 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「미국 델라웨어주 법률에 의하여 설립된 유한파트너쉽으로서」 |
| cit93 | 2015두55134-2 | 증명 | f3@s56 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「이 사건 최종투자자들은 모두 미국 거주자」 |
| cit93 | 2016두42883-1 | 증명 | f2@s10 | `ownerState` | **애매** | 실질 귀속 판단(엄격히 보면 틀림) 「미국법인인 Intellectual Ven…obal Licensing」 |
| cit93 | 2017두59253-1 | 증명 | f2@s13 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「미국 델라웨어(Delaware)주 법률에 의하여 설립되어」 |
| cit93 | 2017두59253-2 | 증명 | f3@s53 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「이 사건 최종투자자들은 모두 미국 거주자」 |
| acq7 | 2020두49997-1 | 증명 | f2@s10 | `ownerAtUsable` | **애매** | 등기 사실에서 "소유자"를 끌어냄(신탁) 「같은 날 원고에게 소유권이전등기 및 신탁등기를 마쳐주었다」 |
| gift2 | 2010두27189-1 | 증명 | f1@s14 | `parentIsCounterparty` | **애매** | 사실을 이해상반 꼴로 규정한 판단 「미성년자의 법정대리인이 그 미성년자의 재산을 자신에게 처분한 행위」 |
| copyright | 2002도965-2 | 증명 | f1@s43 | `identicalToPrior` | **애매** | 도면이 "동일"하다는 대비 판단 「시방서 그림 4-12, 4-13(수사기록…쪽)과 실제로 동일한 그림」 |
| copyright | 2002도965-2 | 증명 | f2@s43 | `partsInEarlierWorks` | **애매** | 대비해 같다/따랐다는 판단 「인천지하철 승인도면의 도면번호 ICVTS-035 도면과 동일한 도면」 |
| copyright | 2002도965-3 | 증명 | f1@s49 | `partsInEarlierWorks` | **애매** | 대비해 같다/따랐다는 판단 「광주지하철 입찰시방서 도면에 표시된 순서 및 위치를 그대로 따른 것」 |
| copyright | 2007다354-2 | 부분 | f1@s15 | `copiedCoreVerbatim` | **애매** | 전재는 사실, "핵심 표현"은 평가 「원고의 기사 중 핵심적인 표현부분을 그대로 전재」 |
| copyright | 2008도29-1 | 증명 | f1@s26 | `partsInEarlierWorks` | **애매** | 대비해 같다/따랐다는 판단 「기본적으로 건설회사에서 작성한 설계도면을…인들이 보기 쉽게 만든 것」 |
| copyright | 2011다101148-5 | 증명 | f2@s34 | `customaryPreviewUse` | **애매** | "널리 행해지는 이용 행태" 「널리 행해지는 음악저작물의 이용 행태 중 하나」 |
| copyright | 2016도8040-1 | 증명 | f2@s12 | `knewInfringementWhileLinking` | **애매** | 앎은 사실, "침해·범행"은 평가 「공중송신권 침해행위가 계속되는 중에 그러한 범행을 알면서도」 |
| copyright | 2016도8040-1 | 증명 | f3@s13 | `postedInfringingLinksForProfit` | **애매** | 게시·광고수익은 사실, "침해물"은 평가 「링크를 공중에게 계속적으로 제공하면서 배너 광고를 통해 수익을 얻는」 |
| copyright | 2017도19025-2 | 증명 | f1@s133 | `knewInfringementWhileLinking` | **애매** | 앎은 사실, "침해·범행"은 평가 「그러한 범행을 충분히 인식하면서」 |
| copyright | 2017도19025-2 | 증명 | f2@s135 | `postedInfringingLinksForProfit` | **애매** | 게시·광고수익은 사실, "침해물"은 평가 「이 사건 사이트는 피고인이 광고 수익을 …한 검색기능을 제공하였다.」 |
| copyright | 2021도10903-1 | 증명 | f1@s31 | `knewInfringementWhileLinking` | **애매** | 앎은 사실, "침해·범행"은 평가 「그러한 범행을 충분히 인식하면서」 |
| copyright | 2021도10903-1 | 증명 | f2@s33 | `postedInfringingLinksForProfit` | **애매** | 게시·광고수익은 사실, "침해물"은 평가 「피고인들이 광고수익을 얻기 위한 목적으로…권 침해물 링크 사이트로서」 |

### 맞음

| 영역 | 쟁점 | 상태 | 전제@문장 | 이름 | 판정 | 원문과 이유 |
|---|---|---|---|---|---|---|
| gift48 | 2011두12580-1 | 증명 | f1@s15 | `used` | **맞음** | 원문이 사실을 적음 「2004. 5. 29.까지 건축공사에 착공하지 못하였다」 |
| gift48 | 2011두25807-1 | 증명 | f1@s16 | `used` | **맞음** | 사용하지 않은 것은 다툼 없이 전제한 사실 「이 사건 임야를 직접 공익목적사업 등에 사용하지 아니한」 |
| nts14 | 86누711-1 | 증명 | f1@s15 | `owned` | **맞음** | 원문이 사실을 적음 「원고 소유의 판시 부동산」 |
| nts14 | 87누476-1 | 증명 | f1@s12 | `owned` | **맞음** | 원문이 사실을 적음 「원고소유의 판시 부동산」 |
| nts14 | 95누13838-1 | 증명 | f1@s7 | `owned` | **맞음** | 원문이 사실을 적음 「극동호텔의 소유재산 일체」 |
| nts47 | 2019두58896-1 | 증명 | f2@s8 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「5필지 토지를 소외인 명의로 취득하였다가」 |
| nts47 | 2019두58896-2 | 증명 | f2@s8 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「5필지 토지를 소외인 명의로 취득하였다가」 |
| acq7 | 2020두49997-1 | 증명 | f3@s12 | `usable` | **맞음** | 원문이 사실을 적음 「2017. 6. 26. 이 사건 건축물에 대한 사용승인을 하였다」 |
| acq7 | 64누84-1 | 증명 | f3@s9 | `sellerNoTitle` | **맞음** | 원문이 사실을 적음 「소유자 아닌 소외 2라는 자이었고」 |
| gift2 | 95누18383-1 | 증명 | f1@s14 | `saleWithoutPermit` | **맞음** | 원문이 사실을 적음 「원고가 매매계약을 체결한 후 토지거래허가… 소유권이전등기를 함으로써」 |
| gift2 | 98두11830-1 | 증명 | f1@s11 | `fromRelative` | **맞음** | 원문이 사실을 적음 「원고가 그 친족으로부터」 |
| copyright | 2010도14475-2 | 증명 | f3@s10 | `usersSharedWithoutLicense` | **맞음** | 원문이 사실을 적음 「회원들이 대부분 정당한 허락 없이 저작재… 프로그램’을 통하여 공유」 |
| copyright | 2011도1957-1 | 증명 | f3@s9 | `usersSharedWithoutLicense` | **맞음** | 원문이 사실을 적음 「저작재산권자의 동의를 얻지 않은 영화파일… 다운로드가 이루어진 사실」 |

## 4. 미증명 쟁점에서 facts로 받은 것

| 영역 | 쟁점 | 상태 | 전제@문장 | 이름 | 판정 | 원문과 이유 |
|---|---|---|---|---|---|---|
| cit93 | 2011두22747-1 | 미증명 | f2@s12 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「그 실질적 주체는 미국의 유한 파트너십(…d partnership)」 |
| cit93 | 2015두55134-1 | 미증명 | f2@s13 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「미국 델라웨어(Delaware)주 법률에 의하여 설립되어」 |
| cit93 | 2016두841-2 | 미증명 | f4@s9 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「독일 거주자인 구성원」 |
| cit93 | 2016두841-3 | 미증명 | f4@s9 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「독일 거주자와 그렇지 않은 오스트리아」 |
| cit93 | 2016두865-2 | 미증명 | f4@s9 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「독일 거주자인 구성원」 |
| cit93 | 2016두865-3 | 미증명 | f4@s9 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「독일 거주자와 그렇지 않은 오스트리아」 |
| cit93 | 2017두31347-1 | 미증명 | f2@s9 | `ownerState` | **애매** | 설립지·거주지는 사실, 누가 실질귀속자인지는 판단 「미합중국 법률에 따라 설립된 외국법인으로서」 |
| gift48 | 91누4355-1 | 미증명 | f1@s8 | `used` | **애매** | 처분 이유를 옮긴 문장 「용도에 사용하지 아니하였음을 이유로」 |
| nts47 | 2015두44158-1 | 미증명 | f2@s15 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「주식회사 진로발효(이하 ‘진로발효’라 한…외 5인에게 명의신탁하였고」 |
| nts47 | 2015두44158-2 | 미증명 | f2@s15 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「진로발효가 지급하는 이자 및 배당소득이 …수탁자 명의로 자동 공제된」 |
| nts47 | 2017두65159-4 | 미증명 | f2@s15 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「매제인 소외 2 명의로 보유하던 부영 주식」 |
| nts47 | 2017두69977-3 | 미증명 | f2@s31 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「원고 1이 진미선개발 주식을 원고 2, …원고 7에게 명의신탁하면서」 |
| nts47 | 2018두37755-2 | 미증명 | f2@s12 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「계열사의 임직원과 친인척 등의 명의로」 |
| nts47 | 2018두37755-4 | 미증명 | f2@s12 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「계열사의 임직원과 친인척 등의 명의로」 |
| nts47 | 2018두37755-5 | 미증명 | f2@s12 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「계열사의 임직원과 친인척 등의 명의로」 |
| nts47 | 2018두37755-6 | 미증명 | f2@s69 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「차명으로 취득한 주식에 대해서는 이를 실…하지 아니한 채 양도하였다」 |
| nts47 | 2019두58896-3 | 미증명 | f2@s9 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「소외인 명의로 2010년, 2011년 및…도소득세를 신고·납부하였다」 |
| nts47 | 2024두54935-2 | 미증명 | f1@s12 | `nomineeUse` | **맞음** | 원문이 사실을 적음 「대리징수계약서를 소급하여 작성하고 국외 …해외관계법인으로 변경한 것」 |
| pit80 | 82누39-1 | 미증명 | f1@s25 | `rateOnlyToPunish` | **애매** | 응징 목적을 "사실이 인정"이라 적음 「오로지 위장소득자를 응징한다는 정책적 고…진 비율이라는 사실이 인정」 |
| pit20 | 97누19151-1 | 미증명 | f2@s8 | `divertedToSelf` | **애매** | 지급 사실에서 사외유출을 추정 「원고의 대표이사 소외 1에게 지급되었으므로」 |
| pit20 | 99두3324-2 | 미증명 | f2@s15 | `divertedToSelf` | **맞음** | 원문이 사실을 적음 「금원을 횡령하여 그에게 귀속시킨 사실」 |
| acq7 | 2003두13342-1 | 미증명 | f3@s8 | `prescriptionDone` | **틀림** | 취득시효 완성은 법적 평가 「20년의 점유취득시효가 완성된」 |
| acq7 | 2008두19468-1 | 미증명 | f2@s14 | `usable` | **맞음** | 원문이 사실을 적음 「사용승인을 받은 사실」 |
| acq7 | 2017두35844-2 | 미증명 | f3@s13 | `ownsLand` | **맞음** | 원문이 사실을 적음 「원고가 소유하는 이 사건 토지」 |
| acq7 | 78누204-1 | 미증명 | f2@s7 | `usable` | **맞음** | 원문이 사실을 적음 「1975.12.27. 준공 취득한」 |
| gift2 | 2000두4408-2 | 미증명 | f1@s13 | `fromRelative` | **맞음** | 원문이 사실을 적음 「원고의 형들인 소외 1, 소외 2」 |

## 5. 영역별

facts 행 수는 증명/부분/미증명이다. 경계 이름도 센다.

| 영역 | 필드·정의 | 빠짐 (가) | 빠짐 (나) | 경계 | facts 행 |
|---|---|---|---|---|---|
| acq10 | 96 | - | - | - | - |
| acq7 | 67 | `holderExempt`, `builder`, `prescriptionDone` | - | `ownsLand`, `ownerAtUsable`, `sellerNoTitle`, `usable` | 3/0/4 |
| adm19 | 52 | - | - | - | - |
| cit19 | 69 | - | - | - | - |
| cit25 | 35 | `soldBelowNormal` | - | - | 0/1/0 |
| cit28 | 71 | - | `AcquiredOn`, `ConstructionAsUse` | - | - |
| cit34 | 36 | - | - | - | - |
| cit40 | 43 | - | - | - | - |
| cit41 | 51 | - | - | - | - |
| cit52 | 82 | `unrelated` | - | - | 0/1/0 |
| cit67 | 60 | - | - | - | - |
| cit93 | 87 | - | - | `ownerState` | 9/0/7 |
| copyright | 173 | `identicalToPrior`, `partsInEarlierWorks`, `similarPartsFromOriginal`, `similarityShownForReliance`, `obsceneContent`, `principalInfringementOngoing` | - | `customaryPreviewUse`, `knewInfringementWhileLinking`, `postedInfringingLinksForProfit`, `copiedCoreVerbatim`, `usersSharedWithoutLicense` | 15/3/0 |
| defamation | 40 | - | - | - | - |
| dui44 | 55 | - | - | - | - |
| farm69 | 68 | - | - | - | - |
| gift2 | 72 | `relatedToCounterparty`, `relatedToMajor` | - | `saleWithoutPermit`, `fromRelative`, `parentIsCounterparty` | 3/1/1 |
| gift35 | 63 | - | - | - | - |
| gift38 | 87 | - | - | - | - |
| gift44 | 67 | - | - | - | - |
| gift45 | 50 | - | - | - | - |
| gift48 | 43 | - | - | `used` | 2/0/1 |
| inh13 | 77 | - | - | - | - |
| inh60 | 67 | - | - | - | - |
| lease3 | 62 | - | - | - | - |
| ltx106 | 59 | - | - | - | - |
| lux13 | 129 | - | - | - | - |
| metro13 | 83 | - | `area` | - | - |
| ntc9 | 42 | - | - | - | - |
| nts14 | 71 | - | - | `owned` | 3/0/0 |
| nts15 | 37 | - | `ministerial` | - | - |
| nts22 | 115 | - | `SurchargeDefenseHolds`, `specialDue`, `vatPeriodEnd`, `vatDue` | - | - |
| nts26 | 49 | - | - | - | - |
| nts39 | 65 | - | - | - | - |
| nts45 | 63 | - | - | - | - |
| nts47 | 61 | - | `giftDeadline` | `nomineeUse` | 2/0/10 |
| nts48 | 25 | - | - | - | - |
| nts55 | 76 | - | - | - | - |
| nts81 | 71 | - | - | - | - |
| pit101 | 47 | - | - | - | - |
| pit104 | 67 | - | - | - | - |
| pit127 | 102 | - | - | - | - |
| pit17 | 41 | `bonusExcludedThen` | - | - | - |
| pit20 | 58 | - | - | `divertedToSelf` | 0/0/2 |
| pit39 | 30 | - | - | - | - |
| pit80 | 49 | - | - | `rateOnlyToPunish` | 0/0/1 |
| pit88 | 32 | `void`, `evidentNonPayment` | - | - | 2/1/0 |
| pit94 | 47 | - | - | - | - |
| pit96 | 66 | - | - | - | - |
| pit98 | 69 | - | - | - | - |
| pit_onehouse | 97 | - | - | - | - |
| prop107 | 32 | `ownerUnascertainable` | - | - | - |
| tort766 | 42 | - | - | - | - |
| traffic3 | 85 | - | `inArt3`, `ho` | - | - |
| vat17 | 52 | - | - | - | - |
| vat21 | 35 | - | - | - | - |
| vat26 | 100 | - | - | - | - |
| vat29 | 37 | - | - | - | - |
| vat3 | 32 | - | `AuthorizedRuleApplies` | - | - |
| vat6 | 43 | - | - | - | - |
| wage36 | 46 | - | - | - | - |

## 6. 읽은 범위와 한계

- `Prop` 타입 필드·정의 가운데 목록에 없는 것은 이름과 주석을 훑었다. `copyright`·`acq7`·`gift2`는 원자 사실도 `Prop`로 두는 설계라 타입만으로는 가릴 수 없었다.
- 값 필드는 목록에 없는 1,547개 가운데 주석이 평가어에 걸린 것을 읽었다(대장에서 facts로 쓴 것 위주). 평가어에 걸리지 않은 것, 주석이 없는 243개, 열거형 생성자는 판정하지 않았다.
- 아래는 평가 요소가 있어 보이지만 사실 쪽으로 두고 사건별 판정을 하지 않았다: cit19 `bonusBreachOfTrust`, cit52 `over5y`, gift35 `ties`·`grounds`, gift38 `gaveToCorp`, vat6 `business`·`usedInBusiness`, vat26 `forOwnPurpose`·`widespreadPractice`. 사람이 정할 것이다.
- 날짜 계산 보조 함수(`addMonths`·`addYears`·`toDays`·`daysIn`·`nextDay`·`dayNumber`·`eraOfDate`)는 결론 술어로 보지 않았다.
- 출처 문장은 인용 앞뒤와 필요한 문장만 읽었다. 판결 전문을 새로 읽지는 않았다.

## 7. 스크립트

저장소 루트에서 `python3 -I scan.py res.json`으로 돌린다. `rows.json`은 `use.py`의 이름표로 대장 findings를 뽑은 것이고, 판정은 손으로 했다.

### scan.py

```python
import json,re,glob,os,sys,collections
def mods(m,seen):
    p=m.replace('.','/')+'.lean'
    if m in seen or not os.path.exists(p): return
    seen.append(m)
    for i in re.findall(r'^import (VerifiedJudgeKr\.[\w.]+)',open(p).read(),re.M): mods(i,seen)
def parse(text,path):
    out=[];lines=text.split('\n');doc='';i=0;struct=None;n=len(lines)
    while i<n:
        l=lines[i]; s=l.strip()
        if s.startswith('/-'):
            buf=[s]
            while '-/' not in lines[i]: i+=1; buf.append(lines[i].strip())
            d=' '.join(buf)
            if d.startswith('/--'): doc=d[3:].split('-/')[0].strip()
            i+=1; continue
        m=re.match(r'(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable)\s+)*(structure|class|inductive|def|abbrev|theorem|lemma|instance|namespace|end|open|section|example|mutual)\b\s*([\w.\'가-힣]*)',l)
        if m:
            k,name=m.group(1),m.group(2); struct=None
            if k=='structure': struct=name
            elif k in('def','abbrev'):
                sig=s; j=i
                while ':=' not in sig and j+1<n and lines[j+1].strip() and not lines[j+1].lstrip().startswith('|'): j+=1; sig+=' '+lines[j].strip()
                body=[sig]; j+=1
                while j<n and (lines[j].startswith((' ','\t','|')) and lines[j].strip()): body.append(lines[j].strip()); j+=1
                out.append(dict(kind='def',name=name.split('.')[-1],full=name,sig=sig.split(':=')[0],body=' '.join(body)[:300],doc=doc,path=path,line=i+1))
            elif k=='inductive' and re.search(r':\s*(\w+\s*→\s*)*Prop',s):
                out.append(dict(kind='ind',name=name,sig=s,body='',doc=doc,path=path,line=i+1))
            doc=''; i+=1; continue
        if struct and s.startswith('--'):
            doc=(doc+' '+s.lstrip('- ')).strip(); i+=1; continue
        if struct and l.startswith('  '):
            m=re.match(r'\s+([A-Za-z_][\w\']*)\s*(?:\([^)]*\)\s*)*:(?!=)\s*(.+?)(?:\s*:=.*)?$',l)
            if m and not s.startswith('--'):
                cm=l.split('--',1)[1].strip() if '--' in l else ''
                out.append(dict(kind='field',struct=struct,name=m.group(1),sig=m.group(2).split('--')[0].strip(),body='',doc=(doc+' '+cm).strip(),path=path,line=i+1)); doc=''
        i+=1
    return out
res={}
for f in sorted(glob.glob('docs/*/rules.json')):
    a=f.split('/')[1]; r=json.load(open(f)); seen=[]
    mods(r['rules_module'],seen)
    items=[]
    for m in seen:
        if m=='VerifiedJudgeKr.Basic': continue
        p=m.replace('.','/')+'.lean'; items+=parse(open(p).read(),p)
    ev=set(r.get('evaluative',[])); rp=set(r.get('rule_predicates',[]))
    res[a]=dict(mods=[m for m in seen if m!='VerifiedJudgeKr.Basic'],ev=sorted(ev),rp=sorted(rp),items=items,goals=r['goals'])
for a,v in res.items():
    L=set(v['ev'])|set(v['rp'])
    miss=[x for x in v['items'] if x['name'] not in L]
    used=collections.defaultdict(list)
    for g in glob.glob(f'docs/{a}/ledger/*.json'):
        d=json.load(open(g))
        for it in d['issues']:
            for p in it.get('findings',[]):
                for t in set(re.findall(r'[A-Za-z_][A-Za-z0-9_]*',p['prop'])): used[t].append((d['case'],it['id'],it.get('status'),bool(it.get('partial')),p['name'],p['src'],p['prop'],p.get('quote')))
    for x in miss: x['used']=used.get(x['name'],[])
    v['miss']=miss
json.dump(res,open(sys.argv[1],'w'),ensure_ascii=False)
def kind(x):
    if x['kind']=='field': return 'Pf' if re.match(r'(.*→\s*)?Prop\b',x['sig']) else 'F'
    if x['kind']=='ind': return 'ind'
    return 'Pd' if re.search(r':\s*(.*→\s*)?Prop\s*$',x['sig']) else ('Bd' if re.search(r':\s*Bool\s*$',x['sig']) else 'od')
c=collections.Counter((kind(x),bool(x['used'])) for v in res.values() for x in v['miss'])
print(len(res),sum(len(v['items']) for v in res.values()),sorted(c.items()))
```

### use.py

```python
import json,re,glob,sys
A={'cit25':'soldBelowNormal','cit52':'unrelated','cit93':'ownerState','gift48':'used','nts14':'owned','nts47':'nomineeUse','pit80':'rateOnlyToPunish','pit88':'evidentNonPayment void','prop107':'ownerUnascertainable','pit20':'divertedToSelf','acq7':'holderExempt builder prescriptionDone ownsLand ownerAtUsable sellerNoTitle usable','gift2':'saleWithoutPermit fromRelative parentIsCounterparty relatedToCounterparty','copyright':'identicalToPrior partsInEarlierWorks similarPartsFromOriginal similarityShownForReliance obsceneContent customaryPreviewUse principalInfringementOngoing knewInfringementWhileLinking postedInfringingLinksForProfit copiedCoreVerbatim usersSharedWithoutLicense','pit17':'bonusExcludedThen'}
A={k:v.split() for k,v in A.items()}
rows=[]
for a,ns in A.items():
    for g in sorted(glob.glob(f'docs/{a}/ledger/*.json')):
        d=json.load(open(g)); S={s['id']:s for s in d['sentences']}
        for it in d['issues']:
            st='증명' if it['status']=='proved' else ('부분' if it.get('partial') else '미증명')
            for p in it.get('findings',[]):
                hit=[n for n in ns if n in set(re.findall(r'[A-Za-z_]\w*',p['prop']))]
                if hit: rows.append(dict(area=a,pred=hit[0],id=it['id'],st=st,name=p['name'],src=p['src'],prop=p['prop'],quote=p.get('quote') or '',text=S.get(p['src'],{}).get('text',''),cls=S.get(p['src'],{}).get('class')))
json.dump(rows,open(sys.argv[1],'w'),ensure_ascii=False)
```

## 8. 고친 결과

기준 커밋 `8b085598`. "틀림" 10건(증명 4, 부분 5, 미증명 1)의 판결 전문(대법원)을 읽고 고쳤다. 다만 2010두23644의 반대·보충의견(s24~s105)은 읽지 않았다. 옮긴 문장(s18)은 다수의견이다. 위 1~7절의 표는 고치기 전 상태다. 사람 검토 전이다.

10건 모두 이 법원의 판단이거나 이 법원이 수긍한 원심 판단이어서 `findings`에서 `assessments`로 옮겼다. 파기·배척된 판단은 없었다.

| 쟁점 | 문장 | 누구의 판단 | 처리 |
|---|---|---|---|
| pit88 96누8901-1 | s13 (s12) | 원심, s13에서 수긍 | 옮김 f1→a1. 증명 유지 |
| pit88 98두5811-1 | s9 | 원심, s9에서 "정당" | 옮김 f3→a1. 증명 유지 |
| pit88 2010두23644-1 | s18 | 이 법원(전원합의체) | 옮김 f3→a2. 부분 증명 유지 |
| copyright 2011도10872-1 | s11 | 원심의 전제, s11에서 수긍 | 옮김 f1→a2. 증명 유지 |
| copyright 2016도8040-1 | s12 (s14) | 이 법원 (원심은 무죄, 파기) | 옮김 f1→a1. 증명 유지 |
| copyright 2004다18736-1 | s10 | 이 법원 | 옮김 f1→a2. 부분 증명 유지(아래) |
| copyright 2005다44138-1 | s11 | 이 법원 | 옮김 f2→a1. 부분 증명 유지 |
| cit25 92누18320-1 | s13 | 원심, s13에서 수긍 | 옮김 f1→a2. 부분 증명 삭제: 목표가 옮긴 전제 그 자체였다 |
| gift2 2022두51567-1 | s33 | 이 법원 | 옮김 f2→a1. 부분 증명 유지 |
| acq7 2003두13342-1 | s8 | 원심, s8에서 "정당" | 옮김 f3→a1. 미증명 유지 |

`evaluative`에 넣은 이름 7개: `void`(pit88), `obsceneContent`, `principalInfringementOngoing`, `similarPartsFromOriginal`(copyright), `soldBelowNormal`(cit25), `relatedToCounterparty`(gift2), `prescriptionDone`(acq7). `partsInEarlierWorks`는 애매로 둔 2002도965·2008도29의 전제가 아직 facts로 쓰고 있어 넣지 않았다. 규칙(`Rules.lean`)은 바꾸지 않았다.

| 영역 | 증명 | 부분 증명 | 판단 전제 없는 증명 | 받은 판단 전제(증명) |
|---|---|---|---|---|
| pit88 | 59 → 59 | 13 → 13 | 53 → 51 | 9 → 11 |
| copyright | 82 → 82 | 15 → 15 | 30 → 29 | 87 → 89 |
| cit25 | 10 → 10 | 10 → 9 | 6 → 6 | 4 → 4 |
| gift2 | 29 → 29 | 9 → 9 | 11 → 11 | 21 → 21 |
| acq7 | 53 → 53 | 0 → 0 | 43 → 43 | 11 → 11 |

남은 것(사람이 정할 것):

- 2016도8040-1의 f2·f3은 "애매"로 두었다. f2의 인용에도 "침해행위"·"범행"이라는 평가가 들어 있어, 이 증명은 여전히 그 평가를 facts로 받는 부분이 있다.
- 2004다18736-1의 부분 증명은 아래 셋째 묶음에서 지웠다.
- 전 영역 집계(`docs/results.md`, `docs/ledger_progress.md`, `docs/metrics.svg`, 루트 `README.md`)는 고치지 않았다. 다시 만들면 위 수가 반영된다.

### 둘째 묶음: "애매" 24행의 재검토 반영

근거는 커밋 `6721ce75`의 `docs/independent_review_evaluative_ambiguous.md`다. 기준 커밋은 `60bf192f`다. 사람 검토 전이다.

`findings`에서 `assessments`로 옮긴 10행은 모두 배척·파기되지 않은 판단이다. 누구의 판단인지는 대장의 note에 적었다.

| 쟁점 | 문장 | 누구의 판단 | 처리 |
|---|---|---|---|
| cit93 2010두11948-1 | s11 (지목은 s19) | 원심, s20에서 "정당" | 옮김. 증명 유지 |
| cit93 2010두25466-1 | s11 (s23) | 원심, s24에서 수긍 | 옮김. 증명 유지 |
| cit93 2011두12917-1 | s12 | 원심, s14에서 수긍. 파기는 다른 부분(s5) | 옮김. 증명 유지 |
| cit93 2011두7311-1 | s16 → s29 | 원심, s31에서 위법 없다고 함. 원심판결은 다른 사유(s22, s43)로 전부 파기 | 출처를 과세관청의 처분사유(s16)에서 원심 판단(s29)으로 바꾸고 옮김. 증명 유지 |
| cit93 2015두2611-1 | s14 (s38) | 원심, s40에서 "정당" | 옮김. 증명 유지 |
| cit93 2015두55134-2 | s56 | 원심, s57에서 수긍 | 옮김. 증명 유지 |
| cit93 2016두42883-1 | s10 | 원심. s12는 이유설시에 부적절한 부분이 있다면서 결론을 수긍 | 옮김. 증명 유지 |
| cit93 2017두59253-1 | s13 (s23-s28) | 원심, s29에서 수긍 | 옮김. 증명 유지 |
| cit93 2017두59253-2 | s53 | 원심, s54에서 수긍 | 옮김. 증명 유지 |
| copyright 2007다354-2 | s15 | 이 법원(s16에서 같은 취지의 원심 수긍). 파기는 손해배상 부분(s5) | 옮김. 부분 증명 유지 |

- cit52 2003두12493-1의 부분 증명은 지웠다. 부분 목표 `¬ ComparableOk w { amount := 5000, unrelated := false }`를 `ha`·`hf` 전제 없이 `ComparableOk` 정의만으로 증명하는 example이 컴파일된다(`lake env lean`, rc=0). 미증명 이유는 대장에 적었다.
- 2011두7311-1의 `taxedAs`(f3)는 s16에 그대로 두었다. 과세관청이 누구에게 과세했는지를 말하는 처분 문장이다. 인용에 처분사유가 함께 들어 있다.
- 유지 10행과 사람이 정할 3행(2020두49997-1, 2010두27189-1, 2008도29-1)은 상태를 바꾸지 않았다. 3행은 각 영역의 `ledger_gaps.txt`에 적었다.
- 2015두55134-1(미증명)의 `ownerState`도 옮겼다. 검토 대상은 아니지만 2015두55134-2와 같은 파일이라, 옮기지 않으면 모듈을 다시 만들 수 없다.
- `evaluative`에 `ownerState`(cit93), `copiedCoreVerbatim`(copyright)을 넣었다. `Rules.lean`은 바꾸지 않았다.

| 영역 | 증명 | 부분 증명 | 판단 전제 없는 증명 | 받은 판단 전제(증명) |
|---|---|---|---|---|
| cit93 | 28 → 28 | 4 → 4 | 14 → 14 | 40 → 49 |
| copyright | 82 → 82 | 15 → 15 | 29 → 29 | 89 → 89 |
| cit52 | 80 → 80 | 44 → 43 | 1 → 1 | 158 → 158 |
| acq7 | 53 → 53 | 0 → 0 | 43 → 43 | 11 → 11 |
| gift2 | 29 → 29 | 9 → 9 | 11 → 11 | 21 → 21 |

남은 것:

- 2007다354-2의 부분 증명 `Uses w`는 옮긴 전제에 `verbatim` 규칙을 한 번 적용한 것이다. 재검토 문서는 결론을 전제로 받은 셈이라고 적었다. 부분 증명을 둘지는 사람이 정할 일이다.
- `ownerState`를 지목과 국적으로 나눌지는 규칙 변경이라 정하지 않았다.

### 셋째 묶음: cit93 6쟁점과 2004다18736-1

- cit93의 미증명 6쟁점(2011두22747-1, 2016두841-2·-3, 2016두865-2·-3, 2017두31347-1)의 `ownerState`를 `assessments`로 옮겼다. 상태는 미증명 그대로다. 모두 원심의 판단(지목)이고 대법원이 수긍했으며 상고를 기각한 판결이다. 누구의 판단인지는 note에 적었다. 이로써 `ownerState`를 `findings`로 쓰는 대장은 없다.
- copyright 2004다18736-1의 부분 증명 `Unprotected w`를 지웠다. 커밋 `f3a3e3c0`의 `docs/independent_review_evaluative_moves.md`가 전제를 되풀이한다고 판정했다. 두 전제는 s10의 한 구절을 나눈 것이다.

| 영역 (둘째 묶음 뒤 → 셋째 묶음 뒤) | 증명 | 부분 증명 | 판단 전제 없는 증명 |
|---|---|---|---|
| cit93 | 28 → 28 | 4 → 4 | 14 → 14 |
| copyright | 82 → 82 | 15 → 14 | 29 → 29 |
