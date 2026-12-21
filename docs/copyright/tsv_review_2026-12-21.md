# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 215: 문제 없음 142, 경미(결과 영향 없음, 관례 문제) 46, 정정 필요 27.
- 반영 25행, 보류 2행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/copyright/calibration.tsv` | 127/127 (122) | 126/127 (121) |
| `scripts/copyright/validation.tsv` | 78/88 (78) | 84/88 (82) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2005도872-4 | digitalOnly: (없음, 기본값 false) → digitalOnly := true | 위 공소외 1 등의 이러한 행위는 음반을 복제한 음악 MP3 파일을 유형물의 일종인 컴퓨터 하드디스크에 전자적으로 저장하여 고정하는 것일 뿐 |
| calibration | 2001도3115-1 | similar: (기본값 some true) → similar := none; expect: infringe → undetermined | 원심은, 피고인이 출판한 저작물이 공소외 2 출판의 저작물 중 상당한 양을 복제한 것인지에 대하여는 살펴보지도 아니한 채 |
| calibration | 2009다80637-2 | link: (없음, 기본 false) → link := true | 피고 회사가 이 사건 이미지를 그와 같은 방식으로 이용하였다고 볼 수 없음은 앞서 살핀 바와 같다 |
| calibration | 2009다80637-3 | useAct: some false → (삭제, 기본 some true) | 피고 오인규가 무단으로 복제·전송한 이 사건 이미지 |
| calibration | 2010다57497-5 | link: true → (삭제, 기본 false) | 위 피고는 링크의 직접적인 행위 주체가 아니라 인터넷 이용자들이 개인 블로그 등에 걸어 놓은 링크의 대상 사이트의 운영자의 지위에 있을 뿐이므로 |
| calibration | 2010다70520-1 | expect: noInfringe → undetermined; original: some false → original := none; similar: some false → similar := none | 창작성이 있는지를 구체적으로 검토하지 아니한 채 ... 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다 |
| calibration | 2010도8467-2 | original: some false → similar := none; expect: noInfringe → undetermined | 심볼파일들 중 상당 부분과 심볼 라이브러리는 창작성이 있다고 보기 어렵다. 따라서 ... 먼저 엘콘플랜 프로그램의 심볼파일들 중 창작성 있는 부분을 가린 다음 ... 실질적 유사성 |
| calibration | 2005도872-1 | digitalOnly: (없음, 기본값 false) → digitalOnly := true | MP3 파일을 … 하드디스크에 전자적으로 저장하는 행위는 … ‘유형물로 다시 제작하는 것’에는 해당하지 않고 … ‘유형물에 고정하는 것’에 해당 |
| calibration | 2002도965-1 | actDate: none → actDate := some 19990526 | 1999. 5. 26. 위 도면 캐드 파일과 함께 프린트한 도면 53장(…)을 피고인 3에게 주어 |
| calibration | 2002도965-2 | actDate: none → actDate := some 19990526 | 1999. 5. 26. 위 도면 캐드 파일과 함께 프린트한 도면 53장(…)을 피고인 3에게 주어 |
| calibration | 2002도965-3 | actDate: none → actDate := some 19990526 | 1999. 5. 26. 위 도면 캐드 파일과 함께 프린트한 도면 53장(…)을 피고인 3에게 주어 |
| validation | 2011다101148-2 | useAct: (기본값 some true) → useAct := some false | 그러한 변경만으로는 음악저작물을 노래반주기에 이용할 때 일반적으로 통용되는 범위를 초과하여 이 사건 음악저작물을 변경하였다고 보기 어렵다 |
| validation | 2011다101148-5 | useAct: (기본값 some true) → useAct := some false | 피고 금영이 이용허락을 받지 아니한 채 이 사건 음악저작물의 미리듣기 서비스를 제공하였다고 하더라도 이것이 원고의 동일성유지권을 침해한 것이라고 볼 수는 없다 |
| validation | 2016다271608-2 | useAct: useAct := some false → (useAct := some false 삭제), accessoryDuty := some false; accessoryDuty: (기본값 some true) → accessoryDuty := some false | 피고는 … 게시물을 삭제하고 … 차단하는 등의 조치를 할 의무를 부담한다고 보기 어렵다 |
| validation | 2015도16701-1 | link: false (기본값, useAct := some false로 결론만 입력) → criminal := true, act := .other, link := true | 이러한 법리는 이른바 모바일 애플리케이션에서 인터넷 링크와 유사하게 제3자가 관리·운영하는 모바일 웹페이지로 이동하도록 연결하는 경우에도 마찬가지 |
| validation | 2017도19025-1 | link: false (기본값, useAct := some false로 결론만 입력) → criminal := true, act := .transmit, link := true | 링크는 … 웹 위치 정보 또는 경로를 나타낸 것에 지나지 않는다 … 링크를 설정한 행위는 전송에 해당하지 않는다 |
| validation | 2022도2827-1 | expect: noInfringe → undetermined; owner: some true (기본값) → owner := none | 국적에 해당하는 외국 국가를 확정한 후 … 보호기간이 만료되었는지 여부에 대하여 심리할 필요가 있다 |
| validation | 2012다109798-2 | useAct: some true (기본값) → useAct := some false | 녹음파일로 저장하였다가 … 휴대용 저장장치에 저장하는 것은 이용자의 복제행위에 의한 것이라고 보고 … 원고의 주장을 배척 … 원심의 판단은 정당 |
| validation | 2012다109798-4 | useAct: some true (기본값) → useAct := some false | 그러한 변경만으로는 음악저작물을 노래반주기에 이용할 때 일반적으로 통용되는 범위를 초과하여 … 변경하였다고 보기 어렵다 |
| validation | 2012다109798-5 | useAct: some true (기본값) → useAct := some false | 미리보기로 제공되는 부분이 이 사건 음악저작물의 전부라고 오인할 염려가 없고 … 동일성유지권을 침해한 것이 아니라 |
| validation | 2017다222757-1 | link: false (기본값, useAct := some false로 결론만 입력) → act := .transmit, link := true | 링크를 하는 행위는 저작권법이 규정하는 전송에 해당하지 아니한다 |
| validation | 2021다216872-5 | accessoryDuty: (기본값 some true) → accessoryDuty := some false | 피고 제천시가 이 사건 3 노래비에 관한 저작권 침해행위에 가담·방조하였다고 볼 수 없다고 판단 |
| validation | 2016도8040-1 | link: (기본값 false) → link := true; act: (기본값 .reproduce) → act := .transmit | 총 636회에 걸쳐 위 영상저작물로 연결되는 링크를 자신이 개설하여 운영하는 이 사건 사이트에 게시 |
| validation | 2014다49180-3 | similar: (기본값 some true) → similar := none; expect: infringe → undetermined | 실질적 유사성이 인정된다고 볼 여지가 있다 … 필요한 심리를 다하지 아니하여 … 파기하고 … 환송 |
| validation | 2020다240304-2 | act: (기본값 .reproduce) → act := .moral | 피고들에 의한 이 사건 설계도서에 관한 원고의 저작인격권 침해를 부정한 원심의 결론은 정당하고 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| calibration | 2007도10735-2 | expect: infringe → overrides.json skip에 추가: "기술적 보호조치 무력화죄(침해 아님)" | 행 제외·유형 변경 제안이라 보류 |
| validation | 2019다283725-2 | expect: noInfringe (facts: criminal := false) → skip (holding other: 신탁관리단체 분배규정 효력 쟁점, 침해 요건 아님) | 행 제외·유형 변경 제안이라 보류 |
