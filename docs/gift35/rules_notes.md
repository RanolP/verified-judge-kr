# gift35 규칙 메모 (새 구조)

규칙: `VerifiedJudgeKr/Gift/LowHigh/Rules.lean`, 어휘·목표: `docs/gift35/rules.json`. 사람 검토 전이다.

## 옛 Bool 입력이 무엇으로 바뀌었나

| 옛 입력 (`Facts`) | 새 구조 | 종류 |
|---|---|---|
| `date` (없으면 선고일) | `dealDate : Option Date`, `lawBefore`, `decreeBefore`, `article`(판결문이 든 법조) → `OldAct`/`NewAct`, `Pre2004`/`From2004`, `Amount1`/`Amount3` 등 | 원자 사실 + 규칙. 선고일은 쓰지 않는다 |
| `direction`, `price`, `marketValue` | `direction`, `price`, `qty`, 시가 자료(`comparables`, `appraisals`, `supplementary`) → `Market`, `Diff`, `OldGap`, `RelatedGap`, `UnrelatedGap` | 원자 사실 + 규칙 |
| `related : Option Bool` | `ties : List Tie`(납세의무자 기준 지위, 지분율은 만분율) → `TieQualifies`, `Related`. 친지의 "친한 사실이 객관적으로 명백"만 `closeFriend` | 원자 사실 + 규칙, 평가적 원시 술어 1개 |
| (없음) | `grounds : List Ground` → `GroundRefuted`, `GroundsFail`: 법원이 판단 대상으로 삼은 특수관계의 근거가 서지 않는다 | 원자 사실 + 규칙(약한 목표) |
| `valueEstablished : Option Bool` | `Market`의 세 생성자. 매매사례의 정상성 `comparableFit`, 감정가액의 합리성 `appraisalFit`, 시가 산정 곤란 `hardToValue` | 평가적 원시 술어 3개 |
| `justifiable : Option Bool` | `noJustification`, `believedFair`, `counterpartyRational` → `Unjustified`(2013두5081의 두 사유를 나눠 받음) | 평가적 원시 술어 3개 |
| `excluded : Option Bool` | `convertible`, `listedShare`, `onExchange`, `afterHours`, `individualCorporate`, `shareSwap`, `nonCashConsideration` → `Excepted`. 법인세법상 시가 `citArmsLength`, 부정행위 단서 `fraud`, 수치 기준 없는 "현저히 저렴" `grosslyLow` | 원자 사실 + 규칙, 평가적 원시 술어 3개 |

결론은 `Taxable w`(본문 요건), `¬ Taxable w`, `Excepted w`(제외·배제 사유, 본문과 따로)다.
법원이 요건 하나만 판단한 쟁점에는 약한 목표 `Related w`, `OldGap w`, `RelatedGap w`, `UnrelatedGap w`, `GroundsFail w`를 쓴다.
`GroundsFail`은 `¬ Related w`보다 약하다. 특수관계를 부정한 판결 대부분이 "과세관청이 든 근거가 서지 않는다"만 말하고
다른 관계가 없다고는 말하지 않아서, `ties`를 닫힌 목록으로 전제하지 않으려고 둔 것이다.
`grounds = […]`는 "법원이 판단한 근거가 이것뿐"이라는 주장이므로 검토자가 판결문과 대조해야 한다.

## 가져오지 않은 옛 보정

- 판결문이 적지 않은 요건을 다툼 없는 것으로 채우던 기본값(`given`, `givenNot`, `related.getD true`, 금액이 없으면 문턱 충족으로 본 `threshold … => some true`).
- 양수·양도일이 없으면 선고일을 쓰던 것.
- 1997년 전 사건에 1997년 규칙(30% 또는 1억원)을 적용하던 가정. 구 상속세법 사건은 판결문이 인용한 70%·130% 기준으로 따로 썼다.
- `calibrated`의 "시가가 입증되지 않으면 과세 불가"를 Bool로 받던 것. 이제 `Market`을 끌어내지 못하면 차액 기준이 증명되지 않을 뿐이다.
- `calibrated`의 "정당한 사유 부존재는 과세관청이 증명"은 법리(2011두22075)라서 남겼다. `Taxable`의 제2항 가지가 `Unjustified`를 적극 요건으로 요구한다.

## 조문으로 확인하지 못한 점

- **구 상속세법 제34조의2, 시행령 제41조·제5조, 시행규칙 제11조 원문이 저장소에 없다.** 규칙은 판결문이 인용한 내용에만 기댄다:
  특수관계 요건(86누318, 99두967), 70% 이하(85누801, 2004두9494), 수치 기준의 1977. 1. 1. 시행(77누223은 시행일만 말하고 내용은 말하지 않는다),
  130% 이상(2003두4447), 친지(86누318, 90누837). 130% 기준이 언제 생겼는지, 1977년 전에 특수관계 요건이 있었는지는 모른다.
- 구 상속세법 시행령 제41조 제2항 각 호 가운데 친지(제6호)만 내용이 인용돼 있다. 친족이 든다는 것은 원문도 인용 판결문도 없어(2000두4408은 조문을 말하지 않는다) 규칙에서 뺐다: `TieQualifies w .relative`는 제35조 사건에서만 선다. 구 상속세법의 친족 사건은 `Related w`를 법원의 판단으로 받는다. 제3호(87누513)는 내용을 몰라 어휘에 없다.
- 구 시행령 제19조 제2항·제13조(사용인, 출자에 의하여 지배하는 법인), 2012~2016년 제12조의2 원문이 `data/statutes`에 없다. `employee`·`dependent`·`officerOfInvestee`·`investee`만 넣었고, 2012. 2. 2. 이후의 출자 요건은 현행 시행령 제2조의2 제1항 제6호 문언으로 썼다(2012~2016년분은 미확인). 기업집단, 비영리법인, 50% 출자 법인 등 나머지 호는 없다.
- `officerOfInvestee`는 "임원"만 다룬다. "출자에 의하여 지배하는 법인의 임원"이 "사용인"으로 넓어진 개정 시점은 확인하지 못했다.
- legalize-kr의 git 이력이 얕아(커밋 1개) 옛 조문을 직접 볼 수 없었다. 버전 경계(공포번호·시행일)는 `docs/gift35/versions.md`와 `index.tsv`를 그대로 썼고, 현행 법 제35조·시행령 제26조·제2조의2만 원문과 대조했다.
- 현행 법 제35조 제3항에는 제2호(특수관계인 사이 상장주식 거래, 2026. 12. 22. 개정 표기)가 더 있다. versions.md에도 없고 규칙에도 넣지 않았다.
- 2004~2015년 제1항의 "타인": 특수관계 없는 자 사이의 거래는 제2항으로만 과세된다고 읽었다(versions.md §3-6).
- 2004년 시행령 부칙 제4조·제5조(결정·경정분부터 적용), 1997. 11. 10. ~ 2000년의 신종사채 제외는 반영하지 않았다.
- 증여재산가액(차액에서 빼는 30%·1억·3억원)은 규칙에 없다. 특수관계 없는 자 사이 거래에서 차액이 3억원 이하여서 증여재산가액이 없는 경우를 `Taxable`이 걸러내지 못한다.
- 금액 기준(`AmountGap`)은 `Diff × qty`로 본다. 여러 원고·여러 거래를 합산하는지는 다루지 않는다.

## 시범 3건

- 85누801 (구 상속세법, 과세 적법): `Taxable w` 증명. 친지 + 보충적 평가액 + 70%. 판단 전제 2개(`closeFriend`, `hardToValue`). 평가액에 "6전"이 있어 금액을 전 단위로 옮겼다.
- 2012두20915 (제35조 제2항, 과세 불가): `¬ Taxable w` 증명. 판단 전제 2개(`¬ Related w`, `¬ w.noJustification`).
- 2015두52241 (특수관계만 다툼): 쟁점 1은 약한 목표 `Related w`(판단 전제 없음), 쟁점 2는 약한 목표 `GroundsFail w`(판단 전제 없음, 2009두1617 법리).

## 규칙 검토에서 고친 것

- `TieQualifies`의 `.relative`: 모든 버전에서 `True`이던 것을 `NewAct w`로 좁혔다(구 상속세법 시행령 제41조 제2항의 친족 호는 근거 구절이 없다).
- `GroundHolds`를 `GroundRefuted`로 바꿨다. 전에는 `reverse`·`viaAgent` 근거를 버전과 지위를 가리지 않고 거짓으로 두어,
  (가) 서로 같은 관계인 친족을 `reverse`로 적으면 근거가 서지 않는 것으로 증명되고, (나) 납세의무자 기준 법리(2011두11990, 2011두17226)가
  구 상속세법(양도자 기준 규정)과 2012. 2. 2. 이후 체계(본인도 특수관계인의 특수관계인, 현행 법 제2조 제10호 후문)에도 적용됐다.
  이제 `reverse`는 제19조 제2항 체계에서 사용인·생계유지자·출자법인(임원) 지위일 때만 서지 않는다고 본다. `direct`는 제35조 사건이거나 친지일 때만
  `¬ TieQualifies`로 판단한다(구 상속세법의 다른 호는 내용을 모른다).
- 2015두52241 쟁점 2의 증명을 `GroundRefuted`에 맞게 고쳤다. 전제는 그대로다.
