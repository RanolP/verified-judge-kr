# pit94 새 구조 규칙 메모

사람 검토 전이다. **규칙 검토자와 번역 검토자가 없었다**: 설계와 옮기기를 한 에이전트가 했다(하위 에이전트 도구 없음).

## 옛 입력이 바뀐 곳

| 옛 `Facts` | 새 구조 |
|---|---|
| `asset`(법적 분류를 입력) | 판결이 말하는 대상(`Asset`)에서 `LandCharge`·`RightCharge`·주식 조항이 분류 |
| `major` | 지분율·시가총액에서 `MajorShareholder` |
| `offMarket` | 원자 사실 `offMarket` |
| `registered`, `requirements` | 이 영역 판결에 쓰는 쟁점이 없어 두지 않음 |
| `business` | 평가적 `realEstateBusiness` + `BusinessExcluded` |
| `date`(없으면 선고일) | `transferDate`(없으면 none). 버전은 참조조문의 "법률 제N호로 개정되기 전의 것"(`lawBefore`)으로도 정한다. 선고일은 쓰지 않는다 |

평가적 원시 술어: `fixtureIsPartOfBuilding`, `reachedBuildingStage`, `integratedWithLand`, `keptBuyerPosition`,
`aimsAtRealty`, `sameAsShare`, `realEstateBusiness`, `decreeValid`.

## 가져오지 않은 옛 보정

- `calibrated`/`literal`의 "판결이 적지 않은 요건은 다툼이 없는 것으로 본다"(`given`, `givenNot`, `getD`).
- 자산 종류가 없으면 과세대상으로 보던 기본값.

## 옮기지 않았거나 조문으로 확인하지 못한 것

- 시행령의 대주주 기준(제157조)은 저장소에 원문이 없다. 3%·5%·100억 원과 적용 경계는 이 영역 판결문이 말한
  수치이고 영 원문과 대조하지 않았다. 100억 원 갈래의 기간 끝(2013년 6월, 법률 제10408호)도 영 원문으로 확인하지
  못한 설계자 가정이다. 1999년 5%·1% 기준은 옮기지 않았다.
- 기타자산(특정주식, 영업권, 시설물이용권, 부동산과다보유법인), 지상권·전세권·임차권, 파생상품, 신탁 수익권은
  이 영역 판결에 쓰는 쟁점이 없어 옮기지 않았다. 그래서 `¬ Taxable`은 "옮긴 갈래에 들지 않는다"는 뜻이다.
- `Since`는 "법률 제N호 개정 전의 것"이 N보다 앞선 개정을 모두 담는다고 본다. 삭제된 조항에는 맞지 않는다.
