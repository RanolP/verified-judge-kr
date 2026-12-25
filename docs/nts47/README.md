# 가산세 부과 요건: 의무 위반, 부정행위 중가산세, 고지서 구분 기재 (국세기본법 §47~§47의5, 구 개별세법)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/nts47/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/NTS/PenaltyKind/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/NTS/PenaltyKind/Cases/C*.lean` | 판결 하나에 파일 하나(45개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/NTS/PenaltyKind/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/nts47/ledger/<사건번호>.json` | 문장 대장(45건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/nts47/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/nts47/ledger_summary.json` | 집계 |
| `docs/nts47/rules_notes.md` | 규칙 설계 기록 |
| `docs/nts47/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/nts47/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 10 | 10/10 | 6 | 1 | 5 | 4 | 1 |
| 검증용 | 44 | 35/44 | 21 | 11 | 12 | 23 | 0 |
| hold-out | 16 | 12/16 | 3 | 3 | 0 | 13 | 1 |

## 이전 구조의 기록

아래는 지운 파일(옛 `PenaltyKind*.lean`, `scripts/nts47/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/NTS/PenaltyKind.lean` | 규칙(`literal`, `calibrated`; 현재 같음) |
| `VerifiedJudgeKr/NTS/PenaltyKindLaws.lean` | 예시(의무 위반, 부정행위, 고지서) |
| `VerifiedJudgeKr/NTS/PenaltyKindCalibration.lean` | 보정용 판례 |
| `PenaltyKindValidation.lean`, `PenaltyKindHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/nts47/tsv_from_extract.py`, 생성 `scripts/nts47/gen.sh`.
감면의 '정당한 사유'는 `docs/nts48`이 다룬다.

### 선별

참조조문에 국세기본법 제47조~제47조의5가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 32건, 검증용 2015년 이후 29건,
hold-out 2000년 전 23건(규칙 고정 후 추출). 부과 요건 쟁점만 쓴다(정당한 사유만 다룬 쟁점은 제외).

### 규칙

가산세 적법 = 신고·납부 의무 위반 ∧ 고지서에 가산세 종류·산출근거 구분 기재 ∧ (중가산세이면 부정행위 인정).
- 중가산세의 시기·세목별 근거(법인세 1980~1993 일부 30·20%, 1999~ 부당과소 20%·30%; 소득세 2005~ 20%; 2007~ 국세기본법 40%,
  2015~ 국제거래 60%)와 부정행위 정의의 시기별 차이는 `versions.md`에 정리했다. 추출에 세목 필드가 없어 날짜 조건으로 두지 않았다(가정).

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 10 | 10 | 10 |
| 검증용(2015~, 규칙 고정 후) | 44 | 35 | 35 |
| hold-out(2000 전, 규칙 고정 후) | 16 | 12 | 12 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`. 실패는 `scripts/nts47/*_fail.txt`(고정 후 고치지 않음).
실패 유형:
- 부정행위 여부 심리미진 환송(`undetermined`, 3건).
- 영세율 과세표준 부정과소신고 가산세의 산정(2024두57262), 제척기간 경과로 일부 소멸(2017두65159), 본세 확정 전 가산세(2023두41055),
  본세 위법에 따른 가산세 취소(2025두33285, 95누15704), 법인세 면제 법인의 가산세(79누289, 79누78).
  가산세와 본세·제척기간의 관계, 시행령 예외사유(2015두59259)는 모형 밖이다.

보정용 표본이 10건뿐이라 규칙을 보정했다기보다 법리 구조를 옮겨 적은 것에 가깝다.
