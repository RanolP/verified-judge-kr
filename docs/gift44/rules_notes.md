# gift44 규칙 메모 (새 구조)

규칙: `VerifiedJudgeKr/Gift/Presumption/Rules.lean`, 설정: `docs/gift44/rules.json`. 사람 검토 전이다.

## 결론 술어

| 결론 | 목표 | 뜻 |
|---|---|---|
| lawful | `Presumed44 w` | 제44조(구 상속세법 제34조 제1항) 본문 요건: 배우자등에게 양도(`Direct`) 또는 특수관계인 경유 3년 내 재양도(`Relay`) |
| lawful | `FundPresumed w` | [법리] 재산취득자금 증여추정의 세 요건 |
| unlawful | `¬ Presumed44 w` | 본문 요건이 없다 |
| unlawful | `NoTransfer w` | [법리] 양도 자체가 없다(해제·말소, 원인무효, 명의신탁 해지 환원) |
| unlawful | `Excluded44 w` | 제44조 제3항 각 호, 제2항 단서 |
| unlawful | `¬ FundPresumed w` | 법리상 추정 요건이 없다 |
| unlawful | `FundOut w` | 영 제34조 제1항 본문 불해당·단서, 법 제45조 제3항 |

`weak_goals`는 조건이 붙은 목표 둘이다(2027-01, 아래). 단서·예외(`Excluded44`, `FundOut`, `NoTransfer`)는 본문 요건과 따로 두었다.

## 옛 Bool 입력이 무엇으로 바뀌었나

| 옛 입력 | 새 구조 | 종류 |
|---|---|---|
| `date`(기준일 하나) | `transferDate`, `firstTransferDate`, `fundDate`, `cancelDate`, `assessDate` | 원자 사실(날짜). 선고일·"개정 전날"로 채우던 대체값은 없앴다 |
| (구법 여부를 `date < 19970101`로 계산) | `statute`(판결문이 적용 법률로 적은 이름), `lawBefore`, `decreeBefore` | 원자 사실 |
| `ground` | 없앰. 어느 조항인지는 증명하는 목표와 `fundKind`가 정한다 | — |
| `spouseOrLineal` | `transferee : Kin` → `SpouseOrLineal` | 원자 사실 + 규칙 |
| `intermediaryRelated` | `intermediaryRelated`(상증세법), `closeAtTransfer`(구 시행령 제41조 제2항 제6호 "양도자의 친지") → `IntermediaryRelated` | 평가적 원시 술어 |
| `firstTransferDate` + 3년 | `Within3y`(날짜 비교) | 규칙 |
| `incomeTaxSum`, `presumedGiftTax` | 같은 이름, `IncomeTaxExceeds`(2004. 1. 1. 이후 결정분) | 원자 사실 + 규칙 |
| `disposal` | 같은 이름, `DisposalExempt`(시장 범위를 공포번호·양도일로 가름) | 원자 사실 + 규칙 |
| `registeredExchange` | 같은 이름 | 원자 사실 |
| `considerationProven` | `considerationFrom : Option PaySource`(영 제33조 제3항 제2·3호의 재원), 구법은 `fairConsideration`(상당한 대가) → `ConsiderationShown` | 원자 사실 / 평가적 원시 술어 |
| `transferVoid` | `transferVoid`(원인무효 판단), `conflictAct` + `specialAgent` → `SelfDealingVoid`, `trustReturn` → `TrustReturned`, `rescinded` + `cancelDate < assessDate` → `RescindedBefore` | 옛 값 하나에 섞여 있던 네 가지를 갈랐다. 해제·말소만 원자 사실에서 끌어낸다 |
| `fundAmount` | 같은 이름 | 원자 사실 |
| `provenAmount` | `sources : List Source` → `provenSum`(각 호 해당 여부와 "직접 사용"을 규칙이 계산) | 원자 사실 + 규칙 |
| `tenYearTotal` | 같은 이름, `ntsAmount` 추가 → `BelowAmount` | 원자 사실 + 규칙 |
| `sourceExplained` | `sourceExplained` | 평가적 원시 술어 |
| `ownMeans` | `ownMeans` | 평가적 원시 술어 |
| `donorWealth` | `donorWealth`("증명되었다"는 뜻. 증명책임은 과세관청) | 평가적 원시 술어 |

평가적 원시 술어(9개): `transferVoid`, `conflictAct`, `trustReturn`, `fairConsideration`, `intermediaryRelated`,
`closeAtTransfer`, `ownMeans`, `sourceExplained`, `donorWealth`.

`ownMeans`("일정한 직업과 상당한 재력·소득")를 직업 유무·소득 유무 같은 원자 사실로 풀지 않았다. 판결마다 표현이
다르고("직업 또는 소득이 없는", "직업이나 재산이 없는", "특별한 직업이나 재산이 없는") "또는"을 어느 쪽으로 읽을지
정하는 법리가 판결문에 없기 때문이다. `trustReturn`은 법원이 "사실을 확정"했다고 적은 판결(92누10784)도 있으나
"…에 불과하다고 보아야"라고 평가로 적은 판결(87누95)도 있어 평가 쪽에 두었다.

## 가져오지 않은 옛 보정·처리

- `calibrated45`가 "입증 미달이 아니면 위법"을 먼저 보고 그다음 `ownMeans`·`donorWealth`를 차례로 보던 **판정 순서와
  세 값의 조합에 따른 `undetermined` 처리**. 새 구조에는 순서가 없고 세 요건의 논리곱(`FundPresumed`)만 있다.
- 구법 시기에 `fundAmount ≤ provenAmount`이면 위법으로 보던 `unexplainedOld`(구법에는 금액 기준 조문이 없다).
- 금액이 없으면 `sourceExplained`로 영 제34조 요건을 **대신**하던 `presumed45`. 새 구조에서 영 제34조의 금액 요건
  (`DecreeShortfall`, `SafeHarbor`)과 법리의 "납득할 만한 출처 입증"(`sourceExplained`)은 서로 잇지 않았다.
- 제44조에서 배제 사유가 보이지 않으면 곧 `lawful`로 보던 기본값. 새 구조에서 `Presumed44`는 양도 사실과 가족관계를
  전제로 받아야 증명된다.
- 기준일을 "개정 전날"이나 선고일로 채우던 변환 규칙.
- `transferVoid`를 구법·신법 구분 없이 하나로 쓰던 것. 해제·말소(88누10916)와 명의신탁 해지 환원(92누10784, 87누95)은
  판결이 구 상속세법 제34조 제1항에 관하여 말한 법리라 `OldAct`에서만 쓴다. 원인무효(2010두27189, 87누95)는 두 시기 모두.

## 조문으로 확인하지 못한 점

1. **구 상속세법(제34조, 제29조의2)과 그 시행령 제41조 원문이 없다.** legalize-kr에 `kr/상속세법`이 없다.
   구법 규칙은 판결문이 적은 것만 옮겼다: 제34조 제1항의 "배우자등에게 양도 → 증여한 것으로 본다"(87누95, 88누10916,
   89누4949, 92누10784), 제3항 제5호와 시행령 제41조 제3항의 교환(89누4949), 제2항의 특수관계와 시행령 제41조 제2항
   제6호 "양도자의 친지"(88누7132, 89누7382). 제2항의 재양도 기간, 제3항 제1~4호, 시행령 제41조 제2항의 다른 호,
   시행규칙 제11조는 옮기지 않았다. (검토자 수정) 제2항의 문언은 이 영역 밖의 대법원 판결 86누836, 92누3175가
   조문을 그대로 적고 있다("양수일로부터 3년 이내에 당초 양도자의 배우자 또는 직계존비속에게 다시 양도"). 그래서
   `Relay`를 구법에도 쓴다(`rules.json`의 `old_relay_text`).
2. **legalize-kr의 git 이력이 얕다**(커밋 1개). 옛 판 원문을 직접 읽지 못했다. 버전 구분은 `versions.md`의 표,
   `data/statutes/상속세및증여세법/…/index.tsv`의 공포번호·시행일, 현행 조문의 개정 표시, 현행 파일의 부칙 절로
   확인했다. 부칙으로 확인한 것: 법률 제5193호 부칙 제2조, 제5582호 부칙 제2항, 제6301호·제7010호 부칙 제2조,
   제7010호 부칙 제9조(제44조 제2항 단서는 시행 후 결정분부터), 제21219호 부칙 제3조(시행 후 양도분부터),
   대통령령 제15509호 부칙 제2항, 제15971호·제25195호 부칙 제2조. 각 판의 문언 내용(예: 1997년 판 영 제34조 제1항
   단서의 "10억원 초과분 5%", 제4호)은 `versions.md`를 그대로 믿었다.
3. 상증세법 제44조 제2항의 **특수관계인 범위**(영 제26조 제4항 → 영 제12조의2 → 법 제2조 제10호)는 옮기지 않았다.
   `intermediaryRelated`로 판단을 받는다. 이 영역 판결에 상증세법 제2항 쟁점은 없다.
4. 법 제45조 제3항의 "국세청장이 정하는 금액"은 자료에 없다. 판결문에 있으면 `ntsAmount`로 받고, 없으면 10년 합계가
   하한(3천만원, 2014. 2. 21.부터 5천만원)에 못 미칠 때만 `BelowAmount`가 된다.
5. 법 제45조 제4항(실명확인 계좌, 법률 제11609호), 제44조 제4항(소득세 불부과)은 옮기지 않았다.
6. 다자간매매체결회사 거래 중 영 제33조 제2항 제2호의 방법(대통령령 제35947호·제36131호), 시간외대량매매의 범위에
   관한 영 제18177호 부칙 제4조(결정·경정분부터)는 `Disposal`의 필드 설명에만 적고 규칙으로 가르지 않았다.
7. `Within3y`는 `YYYYMMDD + 30000` 비교다. 2월 29일 양수는 하루 어긋날 수 있다.
8. 상증세법 제45조 사건에서 법리(`FundPresumed`)와 영 제34조 제1항의 금액 요건이 함께 필요한지는 이 영역 판결문이
   말하지 않는다. 2004두8958은 금액 요건을 언급하지 않고 법리만으로 추정을 인정했다. 그래서 `lawful`의 목표는
   법리 술어만이고, 금액 요건은 `unlawful` 쪽(`FundOut`)에만 쓰인다.

## 시범 3건

| 판결 | 결과 | 전제 |
|---|---|---|
| 88누10916 | 증명(`NoTransfer w`) | 인정사실 7개(그중 법률 이름, 해제·말소, 말소일, 처분일 4개를 씀), 판단 전제 0개. 날짜 비교로 끌어냄. 이 판결이 세운 법리 |
| 2004두8958 | 증명(`FundPresumed w`) | 인정사실 5개(증명에 안 쓰임), 판단 전제 3개(`¬ ownMeans`, `donorWealth`, `¬ sourceExplained`). 파기환송 판결 |
| 89누7382 | 증명(`Presumed44 w`, `Relay` 경유) | 인정사실 4개(법률 이름, 두 양도일, 배우자), 판단 전제 1개(`closeAtTransfer`). 검토자가 `conveyed = true`를 지우고 구법 `Relay`로 증명 |

제45조 계열 쟁점은 세 요건이 모두 평가라 증명되더라도 판단 전제만으로 이루어진다. 인정사실에서 끌어내는 증명은
제44조 계열의 날짜·가족관계·처분 방식, 영 제34조의 금액 쪽에서만 나온다.

## 검토자 수정 (규칙 검토)

1. `Relay`를 구 상속세법에도 쓰게 했다. 구법 제34조 제2항의 3년 기간은 86누836, 92누3175가 적은 조문에서 확인했다.
   전에는 `Relay`가 `NewAct`를 요구해, 구법 사건에서 `¬ Presumed44 w`가 특수관계를 보지 않고도(`conveyed = false`만으로) 닫혔다.
2. `IntermediaryRelated`를 `w.intermediaryRelated ∨ (OldAct w ∧ w.closeAtTransfer)`로 바꿨다. "양도자의 친지"는 구 시행령
   제41조 제2항의 여러 호 가운데 하나라서, 친지가 아니라는 판단만으로 특수관계 전체가 부정되지 않게 했다.
   구법 사건에서 특수관계를 부정하려면 `¬ w.intermediaryRelated`와 `¬ w.closeAtTransfer`가 모두 있어야 한다.
3. `conveyed`의 뜻을 "당초 양도자가 배우자등에게 직접 양도"로 좁혔다. 제3자에게서 배우자등이 양수한 사건(제2항의 꼴)에
   `conveyed = true`를 적으면 제1항 요건(`Direct`)으로 결론이 닫히기 때문이다. 89누7382의 f5를 그래서 지웠다.
4. `Source.directlyUsed`의 기본값 `true`를 없앴다(적지 않은 사실이 전제로 들어가는 것을 막는다).
5. `BelowAmount`의 하한 비교를 `<`에서 `≤`로 고쳤다. 조문은 "정하는 금액 이하"를 제외하고 그 금액은 하한 이상이다.

## 2027-01 강도 점검

바꾼 규칙(앞 절의 설명 가운데 여기와 다른 것은 여기를 따른다)
- `Taxable44`·`FundTaxable`: 결론이 "과세처분이 위법하다"까지인 쟁점은 양도가 없다는 데서 멈추지 않고 그 조문으로 과세할 수 없다는 것까지 증명한다.
- `DoubleRegistrationVoid`: 87누95의 이전등기 무효를 판단 전제 대신 두 보존등기의 날짜와 명의에서 끌어낸다(87다카2961 전원합의체, 97다34693).
- `TrustReturned`: 자기 자금으로 마련해 양도인 이름으로 해 두었다가 되돌린 사실에서 끌어낸다(92누10784, 87누95). `trustReturn`은 쓰는 증명이 없다.
- `ParentTookChildShare`: 2010두27189의 이해상반행위를 친권자가 자녀의 지분을 자기 앞으로 옮긴 사실에서 끌어낸다. 추인 같은 특별한 사정은
  `wardRatified`로 드러내고 목표에 조건으로 달았다.
- `NoJobNoMeans`: 직업과 소득(재산)이 모두 없었다는 사실이 있으면 `¬ ownMeans` 판단을 받지 않는다. 그래서 `ownMeans`로 추정을 막는 증명은
  직업이 있었다는 사실도 함께 쓴다.
- `Relay`: 채무담보 목적의 이전은 제2항의 양도가 아니다(86누836).

사람이 볼 점
- 89누7382-1: 중간 양수자가 "채권확보조로" 취득했다는 인정이 있는데 판결은 담보 목적인지를 말하지 않았다. 86누836과 맞는지 볼 것.
- 92누10784-1: 명의신탁과 해지를 원심이 "사실을 확정"했다고 적어 인정사실로 받았다. 상고이유는 그 사실인정을 다투었다.
- 88누10916-1: 법리는 "적법하게 해제"된 때를 말하는데 해제가 적법했다는 인정은 따로 없다(판결은 해제를 원인으로 한 말소 사실만으로 결론을 냈다).
- 2004두8958-1: 대학생이었다는 사실을 일정한 직업이 없었다는 뜻으로 읽었다.
- 증여자의 재력, 출처 입증 여부, 상당한 재력·소득은 사실에서 끌어내는 규칙이 없어 판단으로 남는다.
