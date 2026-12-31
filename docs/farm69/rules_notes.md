# farm69 규칙 메모 (새 구조)

규칙 `VerifiedJudgeKr/PIT/Farm/Rules.lean`, 설정 `docs/farm69/rules.json`. 사람 검토 전이다.

## 구조

- 적용 조문은 `w.basis`로 가른다: `pit5d`(구 소득세법 제5조 제6호 (라)목), `pit5swap`((차)목 대토), `cit59`(구 법인세법 제59조의3 제1항 제4호), `rsta55`(구 조세감면규제법 제55조), `stta69`(조세특례제한법 제69조).
- 본문 요건 `Requisite w`, 시행령의 제외 사유 `Excluded w`(편입 `ZoneExcluded ∧ ¬ Relieved`, 환지예정지 `ProvisionalExcluded`), 편입 제외의 단서 `Relieved w`를 따로 둔다. 결론 전체는 `Exempt w = Requisite w ∧ ¬ Excluded w`다. 제외 사유가 "없음"은 전제로 삼지 않고, 규칙에서 나올 때만 증명한다((라)목 1989년 이전 양도분 `not_excluded_of_before_1990`, 대토·법인세법 `not_excluded_of_basis`).
- 목표: `qualifies` → `Exempt w`. 제외 사유가 없음을 증명할 수 없으면 `Requisite w`(본문 요건만), 요건 하나만 판단한 쟁점은 `Years w`, `FarmlandAt w`. 뒤의 셋은 `weak_goals`. `notQualifies` → `¬ Requisite w` 또는 `Excluded w`.
- 버전은 양도일(`transferDate`)과 부칙 적용례로 고른다. 시행일과 적용 시작일이 같은 시행령 개정은 cit52처럼 판결문의 "대통령령 제n호로 개정되기 전의 것" 표기(`decreeBefore`)가 있으면 그것을 먼저 쓴다(`VersionOn`, `VersionOff`).

## 옛 Bool 입력이 바뀐 것

| 옛 입력 | 새 구조 |
|---|---|
| `date`(양도일, 없으면 선고일) | `transferDate : Option Date`. 선고일로 채우지 않는다. |
| `regime` | `basis`(판결문이 적용 조문으로 적은 것). 옛 구조는 `regime`을 규칙에서 쓰지 않아 대토에도 8년 규칙을 적용했다. |
| `yearsX10`(법원이 인정한 자경 기간) | 원자 사실 `spells : List Spell`(누가, 언제부터 언제까지, 어디 살면서)에서 `Years w`(요건에 맞는 경작 사실의 달 수 합 ≥ 96)를 끌어낸다. |
| `selfCultivation`(직접 경작했는가) | 경작자 `Spell.tiller`(사실)와 규칙 `TillerOk`. 고용 경작·가족 경작·종중원 경작은 `[법리]`로 인정한다. 고용 경작은 "자기의 책임과 계산 아래"라는 판단(`ownAccount`)이 함께 있어야 한다. 조특령의 직접 경작 정의(2006. 2. 9.~)는 평가적 원시 술어 `fullTime`, `halfOwnLabor`에서 `Direct w`를 끌어낸다. |
| `resident`(재촌했는가) | 거주지 `Spell.home`(소재·연접·개편 전 연접·직선거리 n km·그 밖)과 규칙 `HomeOk`(조문·시기별 범위). |
| `farmland`(양도일 현재 농지인가) | 사실 `tilledAtTransfer`, `tilledAtContract`, `replotDate`와 규칙 `FarmlandAt w`. 일시적 휴경만 평가적 원시 술어 `temporaryFallow`. |
| `urban`(편입·환지예정지 배제 사유에 해당하는가) | 사실 `zonedOn`, `provisional`, `locale`, `firstAssessed`와 날짜 계산 규칙 `Excluded w`. 단서(가·나·다목)의 요건은 조문 구조대로 나눈 평가적 원시 술어 `largeProject`, `zonedByProject`, `phasedOrDelayed`, `publicDeveloper`, `unavoidable`, `projectWithinThree`. |
| (없음) | 농지세 과세대상 `FarmTaxable w`(사실 `farmTaxPaid` 또는 `[법리]` 농작물 재배 토지), 대토 요건 `Swap w`(평가적 원시 술어 `farmingNeed`, `intendsToTill`). |

평가적 원시 술어(판례에서 `Assessments`로만 받는다): `ownAccount`, `temporaryFallow`, `fullTime`, `halfOwnLabor`, `farmingNeed`, `intendsToTill`, `largeProject`, `zonedByProject`, `phasedOrDelayed`, `publicDeveloper`, `unavoidable`, `projectWithinThree`.

## 가져오지 않은 옛 보정·가정

- "판결이 따로 적지 않은 요건(`none`)은 다툼이 없는 것으로 본다"(`given`, `givenNot`). 새 구조에서는 구절이 없으면 전제가 없고 미증명이다.
- 양도일이 없으면 선고일로 버전을 고르던 것.
- 1994~1998년(조세감면규제법)에 1991~1993년 소득세법 규칙을 이어 쓰던 가정. `rsta55`는 판결문이 인용한 문언만 옮겼다.
- 편입 배제를 1989. 1. 1.부터 일률 적용하던 것. 부칙대로 편입 제외는 1990. 1. 1. 이후 양도분, 환지예정지 제외는 1989. 1. 1. 이후 지정분으로 나누었다.
- 대토(`replacement`)와 법인 특별부가세 사건에 (라)목 8년 규칙을 그대로 적용하던 것.
- `calibrated`는 `literal`과 같았으므로 따로 가져올 보정 규칙은 없다.

## 조문으로 확인하지 못한 점

- 법령 저장소의 git 이력이 한 건뿐이라 옛 조문 원문을 직접 보지 못했다. `data/statutes/`에는 색인(sha256)만 있다. 구 소득세법 제5조·시행령 제14조와 조특법 제69조·시행령 제66조의 옛 판본은 `docs/farm69/versions.md`의 표와 판결문의 인용에 따랐고, 조특령 제66조는 현행 문언과 대조했다.
- 구 조세감면규제법 제55조·시행령 제54조는 원문이 없어 판결문 인용만 옮겼다. 구 법인세법 제59조의3은 legalize-kr 이력(`kr/법인세법/법률.md`의 1993년 전부 삭제 전 판)에 원문이 있고, 규칙은 판결문 인용을 옮긴 것이며 제1항 제4호 문언과 맞는다. 조감령 제54조 제2항 제1호·제2호(소재·연접 시·군·구)는 인용이 없어 조특령과 같게 두었고, 조감령의 환지예정지 제외는 옮기지 않았다. 통작거리(20km)는 제14869호 전 판본이 적용될 때만 인정하고, 종전 해당자에 대한 경과규정은 옮기지 않았다. 조감령의 편입 제외는 `Locale.city`일 때만 본다(1995년 뒤 판본의 도농복합시 읍·면 등 괄호를 확인하지 못함).
- 구 소득세법 시행령 제14조 제3항 후단(피상속인 경작 기간)과 제8항의 문언, 부칙 제12564호 제3조는 versions.md에 따랐다.
- 대토는 대통령령 제12564호 전의 제14조 제7항만 옮겼다(91누1806, 90누639의 인용). 그 뒤 판본과 조특법 제70조는 없다.
- 옮기지 않은 조문: 경영이양 3년·농업진흥지역 5년 특례, 소득 3,700만원 기준(조특령 제66조 제14항), 2006년 이후 상속 통산 조건, 양도일 현재 거주자 요건, 1999~2001년 법인, 법 제69조 제1항 단서(편입일까지 소득만 감면), 감면 한도(제133조), 환지청산금, 조특령 제66조 제5항 제2호·제3호, 시행규칙(대규모개발사업 면적, 공공기관, 부득이한 사유).
- 2016두43725(조특법 제68조 제2항 현물출자)는 이 규칙의 조문 밖이다. `rule_gap`이 될 것이다.

## 옮길 때 주의할 점

- `basis`의 근거 구절은 참조조문(`m…`)에서 잡는 경우가 많다(법령 문장은 인정사실의 출처가 될 수 없다).
- `Tiller.owner`·`hired`는 법원이 "원고가 경작했다", "자기의 책임과 계산 아래 고용하여 경작했다"고 인정한 구절이 있을 때만 쓴다. "자경하였다고 볼 수 없다"는 판단은 `spells`를 인정된 경작 사실 전부로 적거나(경작자 `other`·`unknown`), `¬ Years w`를 판단 전제로 받는다.
- `spells`를 등식(`w.spells = […]`)으로 적으면 인정된 경작 사실이 그것뿐이라는 뜻이다. 법원이 그 밖의 경작은 인정할 증거가 없다고 한 구절이 있을 때만 쓴다(`[법리]` burden). 그렇지 않으면 `… ∈ w.spells`로 적는다.
- 날짜의 미상 자리는 `00`. 증명하려는 결론에 유리해지는 자리에는 불리한 쪽 끝값을 적는다(Rules.lean 머리말).
- `Tiller.hired`는 "다른 사람을 고용해 경작하게 했다"는 사실만 뜻한다. "자기의 책임과 계산 아래"는 `w.ownAccount`를 판단 전제로 받는다(그 구절이 판결문에 있어야 한다).
- 경작 사실이 둘 이상이어야 8년이 되면 `[s₁, s₂].Sublist w.spells` 꼴로 적는다(시간 순서, 서로 겹치지 않게). `Years`는 겹치는 경작 사실을 더하지 못하게 한다.

## 규칙 검토에서 고친 것 (2026-12-23)

- `Excluded`: 조특령 제66조 제4항 제1호는 "편입 후 3년 경과. 다만 각 목의 경우는 제외"이므로 편입 제외에 `¬ Relieved w`를 넣었다. 단서를 무시하고 제외를 증명하던 것을 막는다.
- `Relieved`: 한 덩어리 평가 술어(`largeProjectDelay` 등)를 가·나·다목의 요건대로 나누었다. 가목·나목에 공통인 "개발사업의 시행으로 인하여 편입"(`zonedByProject`)이 부정되면 두 목이 함께 부정된다(`not_relieved_of_not_by_project`).
- `Exempt w`(결론 전체)를 더하고 `Requisite w`를 `weak_goals`로 옮겼다.
- `Tiller.hired`에 숨어 있던 "자기의 책임과 계산 아래" 판단을 `ownAccount`로 꺼냈다.
- `Years`: 겹치는 경작 사실을 두 번 세지 못하게 `Pairwise` 조건을 넣었다.
- `cit59`: 판결문이 인용한 문언("8년 이상 계속하여")대로 끊기지 않은 경작 사실 하나가 8년 이상일 것(`Unbroken`)으로 바꾸었다. 통산으로 푼 시행령 문언은 소득세법 쪽에만 있다.
- `FarmlandAt`: 계약일 기준 법리(90누4662, 92누18849)는 (라)목과 법인세법에만, 일시적 휴경 법리(97누706)는 (라)목에만 쓴다. 조특법은 제66조 제5항 제1호의 요건(`buyerAltered`)이 있을 때만 계약일 기준.
- `FarmTaxable`: "농작물 재배 토지는 농지세 부과대상" 법리는 농업소득세로 바뀐 2001년 이후 조특법 양도분에 쓰지 않는다.
- `HomeOk`(`rsta55`): 20km는 제14869호 전 판본에서만. `ZoneExcluded`(`rsta55`): `Locale.city`일 때만.
- 법리 출처는 판결문에서 모두 확인했다(지운 것 없음).

## 시범 3건

| 사건 | 결론 | 목표 | 판단 전제 |
|---|---|---|---|
| 86누204 | qualifies | `Exempt w` (8년 자경, 환지처분 뒤 1년 내 양도, 1983년 양도분에는 제외 사유 없음) | 0 |
| 92누11893 | notQualifies | `¬ Requisite w` (인정된 경작 기간 합이 8년 미만) | 0 |
| 2013두9410 | notQualifies | `Excluded w` (시 지역, 편입 뒤 3년 경과, 단서 불해당) | 1 (`¬ w.zonedByProject`) |
- `HomeOk`(`pit5d`): 거리는 1991년 양도분 8km(대통령령 제13194호, `Km8Era`), 1992년 양도분 20km(제13540호)를 인정한다. 판본 표기가 있어도 양도일이 있으면 1992년이어야 한다(`Km20Era`). 1993~1994년 양도분(제13802호·제14083호)은 거리를 농지임대차관리법 시행령에 맡기는데 그 원문이 없어 `leaseDistance`(판단)로 남긴다. 판단이 없으면 `HomeOk`도 `¬ HomeOk`도 증명되지 않는다. 양도일과 판본 표기가 모두 없는 경우의 `.km`도 같다(`Pit5dDistance`). 거리가 인정되지 않은 `.elsewhere`는 지금처럼 불성립이다.

## 2027-01 규칙 추가

`rule_gap` 미증명 2건을 다시 보고 1건을 증명했다.

- `FirstDesignated`·`ExcludedByFirstDesignation`(환지예정지 지정일): 환지 관련 처분을 `replotActs`에 있는 대로 적고, 농지 외의 토지로 환지예정지를 지정한 처분 가운데 가장 이른 날을 지정일로 고른다. 근거는 2005두3899 s8 하나뿐이다(그 판결 자신의 법리). 2005두3899-1에 썼다. 전에는 답을 `provisional` 필드의 뜻에 넣어야 해서 증명으로 세지 않았다.
- 판결의 "특별한 사정이 없는 한"은 규칙에 요건으로 넣지 않았다. 그래서 `ExcludedByFirstDesignation`은 그 사정이 없다는 것을 말하지 않는 약한 목표로 둔다.
- 남긴 것: 2016두43725(조특법 제68조 제2항). 2분의 1 이상 자기 노동력으로 경작했는지에 대한 증명 부족 판단이 결론을 정한다.
