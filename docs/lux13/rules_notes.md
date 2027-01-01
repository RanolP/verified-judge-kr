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
- 1998년까지 고급오락장의 종류는 내무부령(시행규칙 제78조의4, 제46조의2)이 정했다. 판결문이 적은 호만
  옮겼다: 골프연습장(85누10, 85누68), 무도유흥음식점(85누263 등), 룸살롱(93누74, 97누7851, 97누9154), 복합목욕탕(92누15154).
  골프연습장(제322호 1980. 6. 10.~제414호 1984. 5. 12. 전)과 룸살롱(제436호 1985. 9. 2.~)의 시기는 LEGALIZE_KR의
  시행규칙 이력으로 대조했다. 무도유흥음식점의 시작(1982. 4. 24.)은 판결문에서 확인되는 날이고 그 전 문언('특수유흥·유흥전문
  음식점')의 범위는 옮기지 않았으므로, 그 전 날짜의 `¬ DanceVenue w`는 쓰면 안 된다.
  1993. 9. 10. 이후 무도유흥주점 문언과 1996. 1. 1.(내무부령 제668호)~1998년의 문언은 옮기지 못했다(빈 구간).
- 제436호 부칙 제2조(`Grandfathered436`, `appliedBefore436`): 시행 전 건축허가·영업허가 신청분은 취득세에서 룸살롱 호에 들지 않는다. 제499호(1990. 1. 1.) 뒤에도 이어지는지는 확인하지 못해 제436호 구간에만 둔다.
- 추징(구 제112조의2 제1항)은 LEGALIZE_KR의 법률 이력대로 옮겼다: 제2743호(1975~1976) 토지 5년, 제2945호(1977~1984)
  토지 2년, 제3757호(1985~) 토지·건축물 5년. 제2743호의 증축·개축 조항(②)은 옮기지 않았다.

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
  호·시기(1993. 9. 10.~1998년 무도유흥주점, 1996. 1. 1.~1998년 룸살롱, 그 밖의 호)는 평가적 원시 술어 `otherRuleItem`을
  요구하는 생성자(`roomGap`, `danceGap`, `ruleOther`)로 열어 두었다. 97누9154는 법원이 판단한 대로 `¬ RoomVenue w`만 증명한다.
- 내무부령 번호를 보는 생성자에 시행령 버전(1998년까지)을 함께 요구한다(`OldRule`). 1998년부터 행정자치부령으로 번호가 다시
  매겨져 `ruleBefore`만으로는 옛 호가 2000년대 사안에 맞을 수 있었다.
- 추정으로 넓게 잡은 시기를 판결문에서 확인되는 범위로 줄였다: 복합목욕탕은 내무부령 제592호 전까지, 골프연습장은
  1980. 6. 10.부터 1984. 5. 12. 전까지, 무도유흥음식점은 1982. 4. 24.(86누271)부터.
- 급·배수시설 법리(2011두25142, 2012두9192)는 재산세 판결이라 `GolfScope`에서 재산세에만 쓴다.
- `venueObstacleProperty`(2017두56681 재산세)에 취득세 쪽 세 요건(`promptOtherUse`, `blockedByObstacle`, `startOnRemoval`)을
  모두 요구한다. 판결이 "이와 같이 취득세 중과세율을 적용할 수 없는 장애"가 과세기준일까지 계속된 경우라고 했다.
- `Recaptured`에서 고급선박을 뺐다(추징 조문은 토지·건축물만 말한다).
- 값 필드에 있던 판단을 옮겼다: `nonBusinessShip`, `trainingShip`은 `Prop`(평가), `duplexFloorOver : Bool`은
  `duplexFloor : Option Area`(면적 비교는 규칙이 한다).
- `[법리]` 표시 규칙은 출처 판결문의 해당 문장을 모두 찾아 대조했다(지운 것 없음). 옛 조문 문언은 여전히 직접 읽지 못했다.

## 2027-01 강도 점검

바꾼 규칙
- `FloorCounts`, `LandCounts`: 건물 부분과 토지 부분이 무엇인지(`FloorUse`, `LandUse`)라는 사실에서 1구의 건물·대지에 드는지를 끌어낸다.
  공동주택의 공용부분·단지 주차장 규칙은 시행령이 "공유면적을 포함한다"고 하던 1980~1994년에만 쓴다.
- `HouseListed`(세목을 빼고 고급주택에 해당한다)를 나눴다. `SiteShare`(부속토지 안분), `CostHeavy`(골프장 조성비의 중과)를 더했다.
- `Excepted`에 `bareLand`(85누68)를 더했다. `Used`에 기본시설을 둔 채 휴업한 경우(89누3922)를 더했다.
- 재산세의 건축물에 급·배수시설을 넣었다(구법 제180조 제2호, 제104조 제4호). 골프코스 살수시설은 사실로 받는다.
- 조경지는 `registerTarget`에서 떼어 `landscapeInUse`(활용되고 있는가)로 받고 등록대상 여부는 시행령 문언에서 끌어낸다.
- `Heavy w`, `Recaptured w`는 단서(제외 사유)를 말하지 않으므로 약한 목표에 넣었다. 단서를 주장·판단한 적이 없는 사건만 `goal_matches`를 적었다.

사람이 볼 점
- 84누263(침범당한 부분도 공부상 대지면 부속 대지)은 현황과 실제 경계를 보는 뒤의 판결(93누7013, 91누10985)과 어긋날 수 있다.
- 85누732의 "과세표준금액 27,923,724원"을 1,500만 원 기준(과세시가표준액)을 넘는 값으로 읽었다.
- 96누8789-2는 가사용 승인일(1993. 7. 12.)을 취득일로 옮겼다. 감축약정은 "1993. 8."이라고만 되어 있어 그 달 1일로 적었다.
- 93누74-2의 부속토지 107.11㎡는 안분 계산을 확인하지 않았다(735㎡ × 598.53 ÷ 4,076.11은 약 107.93㎡다).
