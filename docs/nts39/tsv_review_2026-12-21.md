# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 125: 문제 없음 37, 경미(결과 영향 없음, 관례 문제) 72, 정정 필요 16.
- 반영 16행, 보류 0행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/nts39/holdout.tsv` | 90/102 (71) | 93/102 (72) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2004두3656-3 | nominalOnly: none → nominalOnly := some false; actualControl: none → actualControl := some true; shareholderAtDate: none → shareholderAtDate := some true | 원고등은 명목상의 주주에 불과할 뿐 실제 주주가 아니라는 취지의 원고등의 주장에 대하여는…배척 |
| calibration | 2005두8498-1 | groupRatio: none → groupRatio := some 10000; actualControl: none → actualControl := some true; shareholderAtDate: none → shareholderAtDate := some true | 남편인 소외 1은…나머지 주식들(1998. 12. 31. 당시 합계 100분의 51)의 실제 소유자 |
| calibration | 99두9346-1 | groupRatio: none → groupRatio := some 7000 | 원고가 소외 삼미전자공업 주식회사…의 발행주식총수의 70%를 소유하고 있으면서 |
| calibration | 2000두1850-1 | groupRatio: none → groupRatio := some 3000; ownRatio: none → ownRatio := some 3000 | 소외 2가 5,100주, 원고가 3,000주, 소외 3이 1,900주의 주식을 각 소유하는 것으로 명의개서 |
| calibration | 2001두5354-1 | groupRatio: none → groupRatio := some 5300 | 그 때 비로소 한효개발의 주식 53%를 소유한 과점주주로 되었고 |
| calibration | 2002두4723-1 | groupRatio: none → groupRatio := some 5100 | 발행주식총액 중 51%에 대한 실질적인 소유자로서…51% 이상의 주식에 관한 권리를 실질적으로 행사 |
| holdout | 97누5930-1 | groupRatio: none → groupRatio := some 7273 | 총발행주식 22,000주 중 원고 2가 8,000주(36.36%), …원고 1과 …원고 3이 각 4,000주(각 18.18%) |
| holdout | 80누223-2 | groupRatio: none → groupRatio := some 4667; ownRatio: none → ownRatio := some 3333 | 총 주식 30,000주 … 중 원고가 10,000주, 원고의 처인 소외 1이 4,000주 … 1977.3.21 위 소외 2가 그 소유주식 전부를 타에 처분 |
| holdout | 83누503-1 | groupRatio: none → groupRatio := some 3915 | 금 2,810,042,500원으로 증자하기까지 … 원고들은 1,100,000,000원에 상당하는 주식을 소유하고 … 최종증자 당시 자본금에 대한 원고들의 소유주식액은 51퍼센트에  |
| holdout | 86누6-1 | shareholderAtDate: shareholderAtDate := some false → shareholderAtDate := none | 처남인 원고를 주주명부상의 형식상 주주로 등재하고 ... 권한을 행사하거나 회사경영에 참여한 바 없는 사실을 인정 |
| holdout | 86누105-1 | shareholderAtDate: shareholderAtDate := some false → shareholderAtDate := none | 주주명부에 형식상 주주로서 등재되어 있었으나 사실은 원고들은 주금을 납입하거나 회사운영에 관여하는등 주주로서의 권리를 행사한 사실이 없었고 |
| holdout | 86누146-1 | groupRatio: (없음) → groupRatio := some 4000 | 각 20퍼센트씩 출자한 유한책임사원 ... 원고 이종태와 원고 김수웅 사이에만 위와 같은 특수관계가 있을 뿐 |
| holdout | 86누747-2 | date: 19870224 → date := 19820630 | 이 사건 국세납세의무 성립일인 1982.6.30(1982년도 제1기 부가가치세) 또는 같은해 12.31 |
| holdout | 88누9268-1 | groupRatio: none → groupRatio := some 5200; ownRatio: none → ownRatio := some 5200 | 총발행주식 250,000주 중 과반수에 해당하는 130,000주 |
| holdout | 89누8262-1 | groupRatio: none → groupRatio := some 10000 | 원고가 ... 15퍼센트를 그 동서인 소외 1이 65퍼센트를, 소외 1의 처 소외 2와 원고의 동서 소외 3이 각각 10퍼센트 |
| holdout | 94누7997-1 | actualControl: none → actualControl := some true | 원고들은 이 사건 납세의무성립일 현재 소외 회사의 주주로서 위 소외 회사의 운영을 실질적으로 지배할 수 있는 위치에 있었다고 인정 |
