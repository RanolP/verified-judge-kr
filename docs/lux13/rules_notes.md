# lux13 규칙 메모 (새 구조)

규칙: `VerifiedJudgeKr/LocalTax/Luxury/Rules.lean`, 어휘·목표: `docs/lux13/rules.json`.
시범 판결: 93누7013(고급주택, 중과), 97누9154(고급오락장, 중과 안 함), 2017두56681(쟁점 2개, 제외 사유). 사람 검토 전이다.

## 1. 옛 Bool 입력이 무엇으로 바뀌었나

| 옛 입력(`Facts`) | 새 구조 | 종류 |
|---|---|---|
| `date`(없으면 선고일) | `date`(납세의무 성립일), `lawBefore`·`decreeBefore`·`ruleBefore`("제n호로 개정되기 전의 것"). 버전은 `LawV`·`DecreeV`·`RuleV`(`inForce`)로 고른다. 표기가 있으면 그 개정 직전 문언, 없으면 날짜. 둘 다 없으면 버전을 고를 수 없어 미증명이다. 선고일은 쓰지 않는다 | 원자 사실 + 규칙 |
| `tax`, `category` | `tax`, `ground`(처분이 근거로 삼은 재산 종류), `object`(토지·건축물·등기된 입목·선박) | 원자 사실 |
| `houseType`, `buildingArea`, `landArea`, `value` | `collective`, `floorArea`·`landArea`(판결문이 적은 합계), `floorParts`·`landParts`(포함 여부가 다투어진 부분들), `exclusiveArea`, `duplex`, `duplexFloor`(복층형 한 층의 면적), `bldgValue`, `houseValue`. 면적은 `Area.m2`(㎡×10000)·`Area.pyeong`(평×100)으로 단위 그대로 적고 `Over`·`FloorOver`·`LandOver`·`AptOver`·`ValueOver`가 시기별 기준(`HouseVer`, `std75`~`std21`)과 비교한다 | 원자 사실 규칙 |
| (없음. 옛 추출은 '1구'에 넣을 면적을 미리 더했다) | `floorCounts`(그 부분이 1구의 건물을 이룬다), `landCounts`(그 토지가 사실상 공여된 부속토지다) | 평가(법리 83누32, 87누678 등) |
| `amenity` | `elevator`, `elevatorSmall`, `escalator`, `pool` → `HouseByAmenity` | 원자 사실 규칙 |
| `residential`(별장: 상시 주거용) | `residedIn`, `habitable`(원자) + `leisureUse`, `resortArea`(1989년까지) → `Villa` | 원자 + 평가 2개 |
| `memberGolf` | `memberCourse`, `golfRegistered`, `golfInUse`, `inCapitalArea`, `usedAsMember`, `inGolfCourse`, `facility`(원자) + `registerTarget`, `golfDirectUse` → `Golf`(시기별 생성자) | 원자 + 평가 2개 |
| `entertainmentActual`(법정 영업 실체) | 종류: `venue`, `danceSpace`, `danceFloorSeparated`, `entryFee`, `roomCount`, `roomArea`, `venueArea`, `venueExclusiveArea`, `hostesses` → `VenueListed`(= `RoomVenue` ∨ `DanceVenue` ∨ `OtherVenue`, 각각 시기별 생성자). 1998년까지 문언을 확인하지 못한 호·시기는 `otherRuleItem`(평가). 사용: `operating`(원자) 또는 `inSubstance`(평가) → `Used`. `danceMain`(2005두197), `roomCentered`는 평가 | 원자 사실 규칙 + 평가 4개 |
| `attachedLand` | `attachedLand`(토지일 때만 요구, `Attached`). 고급주택 대지는 `landCounts` | 평가 |
| `changeOfUse` | 조문의 단서: `daysToConversion`(30일·60일, 원자), `successive` + `nonResidentialPurpose`(1977~1993년 고급주택). 판례 법리: `promptOtherUse`·`changedShortly`(2009두23938), `blockedByObstacle`·`startOnRemoval`·`obstacleAtBaseDate`·`wouldHaveConverted`(2017두56681). 모두 `Excepted`의 생성자다 | 원자 사실 규칙 + 평가 7개 |
| (없음) | `priorAcq` → `Recaptured`(취득 후 2년/5년 안에 중과 대상이 된 추징) | 원자 사실 규칙 |

결론 술어: `Heavy w`(`ground`별 본문 요건: `Villa`, `Golf`, `LuxuryHouse`, `Entertainment`, `LuxuryShip`), `Recaptured w`,
`¬ Heavy w`, `Excepted w`(단서·제외 사유. 본문과 따로 둔다). 법원이 요건 하나만 판단한 쟁점은 `weak_goals`
(`HouseAreaMet w`, `VenueListed w`, `¬ Excepted w`, `¬ RoomVenue w`, `¬ DanceVenue w`)로 증명한다.

평가적 원시 술어(20개): `otherRuleItem`, `nonBusinessShip`, `trainingShip`, `floorCounts`, `landCounts`, `leisureUse`, `resortArea`, `registerTarget`, `golfDirectUse`, `inSubstance`,
`attachedLand`, `danceMain`, `roomCentered`, `nonResidentialPurpose`, `promptOtherUse`, `changedShortly`, `blockedByObstacle`,
`startOnRemoval`, `obstacleAtBaseDate`, `wouldHaveConverted`.

검토자가 볼 경계선: `venue`(영업의 종류), `operating`, `residedIn`, `dwelling`은 원자 사실로 두었지만 판결문이 현황을 평가해
말한 구절만 있을 때는 옮기지 말아야 한다. 추징 사안은 `Heavy w`가 아니라 `Recaptured w`를 목표로 삼아야 한다
(`Heavy w`는 기간을 보지 않는다).

## 2. 가져오지 않은 옛 보정

- `given`/`givenNot`: 판결문이 적지 않은 요건을 "다툼 없는 것"으로 보아 채우던 기본값. 새 구조는 구절이 없으면 미증명이다.
- `calibrated`의 `changeExempt`: 용도변경이면 재산 종류·시기와 관계없이 중과하지 않던 보정. 새 구조는 조문의 단서(시기·일수)와
  2009두23938·2017두56681이 말한 요건만 `Excepted`에 두고, 2009두23938 법리는 단서가 없던 시기(법률 제8835호 전)의
  고급오락장 취득세에만 쓴다.
- 범주가 없으면 중과(`| _ => some true`), 날짜가 없으면 선고일로 버전을 고르던 것.
- `houseValueLimit` 하나로 가액을 비교하던 것(건물 시가표준액과 주택 시가표준액을 구분하지 않음). `bldgValue`와 `houseValue`로 갈랐다.
- 공동주택은 2008년 전에는 가액과 무관하다는 처리는 보정이 아니라 조문이므로 `HouseByApt`에 그대로 있다.

## 3. 조문으로 확인하지 못한 점

- legalize-kr 저장소의 이력이 얕아(커밋 1개) 옛 조문 문언을 직접 읽지 못했다. `data/statutes/지방세법/`에는 sha256만 있다.
  직접 읽은 것은 현행 법률 제13조 제5항·제16조 제1항·제111조 제1항, 현행 시행령 제28조뿐이다. 그 밖의 시기별 수치·시행일은
  `docs/lux13/versions.md`와 이 영역 판결문의 법령 문장(예: 83누568의 100평·1,500만원, 87누678의 662㎡, 96누3258의 298㎡,
  2005두197의 100㎡)으로만 대조했다.
- 1998년까지 고급오락장의 종류는 내무부령(시행규칙 제78조의4, 제46조의2)이 정했는데 시행규칙 이력이 없다. 판결문이 적은 호만
  옮겼다: 골프연습장(85누10, 85누68), 무도유흥음식점(85누263 등), 룸살롱(93누74, 97누7851, 97누9154), 복합목욕탕(92누15154).
  시작·끝 시기는 판결문에서 확인되는 범위로 잡았다(골프연습장·무도유흥음식점 1982년부터, 복합목욕탕 1998년까지는 추정).
  1993. 9. 10. 이후 무도유흥주점 문언과 1995. 12. 30.(내무부령 제668호)~1998년의 문언은 옮기지 못했다(빈 구간).
- 추징 기간이 2년에서 5년으로 바뀐 시점을 법률 제3757호(1985. 1. 1.)로 둔 것은 85누10의 표기와 96누12634에서 미루어 본 것이다.
  구 제112조의2는 `data/statutes`에 없다.
- 1989년까지 별장 정의의 "휴양지에 따로 소유" 요건(`resortArea`)은 버전표에만 근거한다.
- 옮기지 않은 조문: 별장의 농어촌주택 제외(2004~), 1992~1993년 다가구용 주택 제외 단서, 1995년·2004년 건축 중 공동주택 경과조치,
  2021년 계약 경과조치, 상속·실종의 6개월(9개월) 기한, 2019년 60일 적용례, 관광유흥음식점 제외(2000~2014), 2008~2009년
  수도권 밖 골프장 재산세 2%, 2026년 골프장 승계취득과 부대시설형 삭제, 고급오락장 부속토지의 연면적 비율 안분,
  1975~1989년 골프장의 "경계가 명백한 임야 제외", 1990~2004년 종합토지세. 대부분 제외 사유라 빠져도 `Heavy`가 틀리게 증명되지는
  않지만, 다가구·건축 중 공동주택·농어촌주택·임야 제외는 `Heavy`가 그 사정을 모른 채 증명될 수 있다.
- 2009. 1. 1.~5. 20. 룸살롱의 유흥접객원 요건은 제21498호 부칙의 소급 적용을 따라 계속 요구했다.
- 평과 ㎡의 환산(1평 = 400/121㎡)은 조문이 아니라 계량 단위 환산이다. 평 기준 시기에 판결문이 ㎡로 적은 경우에만 쓰인다.
- `Over`는 면적이 같은 두 부분을 하나로 센다(목록의 서로 다른 원소만 더한다). 합이 줄어드는 쪽이라 문턱 초과를 잘못 증명하지는 않는다.

## 4. 시범 결과

| 판결 | 쟁점 | 목표 | 결과 | 판단 전제 |
|---|---|---|---|---|
| 93누7013 | 대지 일부 증여 취득, 대지면적 662㎡ 초과 | `Heavy w` | 증명 | `landCounts` 2개 |
| 97누9154 | 유흥접객원 없는 단란주점 형태 영업장 | `¬ RoomVenue w`(요건 일부) | 증명 | 없음 |
| 2017두56681-1 | 유치권자의 인도 거부로 30일 내 미착공(취득세) | `Excepted w` | 증명 | 3개(같은 판결 법리) |
| 2017두56681-2 | 같은 사안의 재산세 | `Excepted w` | 증명 | 5개(같은 판결 법리) |

날짜도 "개정되기 전의 것" 표기도 없는 옛 판결(83누568, 81누118, 85누263 등)은 버전을 고를 수 없어 미증명으로 남을 것이다.

## 5. 검토에서 고친 것

- 고급오락장의 종류(`VenueListed`)를 `RoomVenue`·`DanceVenue`·`OtherVenue`로 나눴다. 1998년까지의 내무부령은 문언을 다 옮기지
  못했는데도 닫힌 목록처럼 되어 있어 `¬ VenueListed w`(따라서 `¬ Heavy w`)가 빈 구간 덕에 증명될 수 있었다. 옮기지 못한
  호·시기(1993. 9. 10.~1998년 무도유흥주점, 1995. 12. 30.~1998년 룸살롱, 그 밖의 호)는 평가적 원시 술어 `otherRuleItem`을
  요구하는 생성자(`roomGap`, `danceGap`, `ruleOther`)로 열어 두었다. 97누9154는 법원이 판단한 대로 `¬ RoomVenue w`만 증명한다.
- 내무부령 번호를 보는 생성자에 시행령 버전(1998년까지)을 함께 요구한다(`OldRule`). 1998년부터 행정자치부령으로 번호가 다시
  매겨져 `ruleBefore`만으로는 옛 호가 2000년대 사안에 맞을 수 있었다.
- 추정으로 넓게 잡은 시기를 판결문에서 확인되는 범위로 줄였다: 복합목욕탕은 내무부령 제592호 전까지, 골프연습장은
  1982. 7. 1.(85누10)부터, 무도유흥음식점은 1982. 4. 24.(86누271)부터.
- 급·배수시설 법리(2011두25142, 2012두9192)는 재산세 판결이라 `GolfScope`에서 재산세에만 쓴다.
- `venueObstacleProperty`(2017두56681 재산세)에 취득세 쪽 세 요건(`promptOtherUse`, `blockedByObstacle`, `startOnRemoval`)을
  모두 요구한다. 판결이 "이와 같이 취득세 중과세율을 적용할 수 없는 장애"가 과세기준일까지 계속된 경우라고 했다.
- `Recaptured`에서 고급선박을 뺐다(추징 조문은 토지·건축물만 말한다).
- 값 필드에 있던 판단을 옮겼다: `nonBusinessShip`, `trainingShip`은 `Prop`(평가), `duplexFloorOver : Bool`은
  `duplexFloor : Option Area`(면적 비교는 규칙이 한다).
- `[법리]` 표시 규칙은 출처 판결문의 해당 문장을 모두 찾아 대조했다(지운 것 없음). 옛 조문 문언은 여전히 직접 읽지 못했다.

