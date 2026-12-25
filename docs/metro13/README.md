# 대도시 내 법인 부동산 취득 중과 (구 지방세법 §138①·§112③, 지방세법 §13①②)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/metro13/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/LocalTax/Metro/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/LocalTax/Metro/Cases/C*.lean` | 판결 하나에 파일 하나(99개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/LocalTax/Metro/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/metro13/ledger/<사건번호>.json` | 문장 대장(99건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/metro13/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/metro13/ledger_summary.json` | 집계 |
| `docs/metro13/rules_notes.md` | 규칙 설계 기록 |
| `docs/metro13/ledger_gaps.txt` | 어휘·규칙 공백 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 35 | 32/35 | 14 | 4 | 13 | 21 | 17 |
| 검증용 | 3 | 3/3 | 3 | 1 | 4 | 0 | 0 |
| hold-out | 72 | 63/72 | 23 | 1 | 28 | 49 | 31 |

## 이전 구조의 기록

아래는 지운 파일(옛 `Metro*.lean`, `scripts/metro13/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/LocalTax/Metro.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/LocalTax/MetroLaws.lean` | 일반 성질(합병 예외, 휴면법인, 제외 업종, literal과 calibrated 차이) |
| `VerifiedJudgeKr/LocalTax/MetroCalibration.lean` | 보정용 판례 |
| `MetroValidation.lean`, `MetroHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 변환 `scripts/metro13/tsv_from_extract.py`, 생성 `scripts/metro13/gen.sh`.

### 선별

참조조문에 구 지방세법 제138조를 들었거나, 제112조·제13조를 들고 판시사항에 대도시·과밀억제·본점·지점이 나오는 세무 대법원 판결.
보정용 2000~2014년 29건, 검증용 2015년 이후 2건, hold-out 2000년 전 79건(규칙 고정 후 추출).

### 규칙

- 공통: 대도시 안 부동산, 설립·지점 설치·본점 전입(또는 본점 신·증축)이 요건대로 있을 것, 제외 업종 직접 사용이 아닐 것(정당한 사유 있으면 예외 유지), 합병 예외 아님.
- 휴면법인 인수는 2010. 1. 1.(법 제9924호)부터 설립에 포함.
- `literal`: 설립 등에 따른 등기 또는 그 이후 5년 이내 '일체의' 등기(1985~2010 시행령 제102조②, 2011~ 제13조②).
- `calibrated`: 5년 이내이면서 그 설립·설치·전입과 관련된 등기(2003두7620, 2001두10974, 99두1618).
- 본점 신·증축 취득세 중과는 본점 사업용 부분만(2000두222).

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 35 | 28 | 33 |
| 검증용(2015~, 규칙 고정 후) | 3 | 3 | 3 |
| hold-out(2000 전, 규칙 고정 후) | 72 | 55 | 68 |

hold-out의 literal 실패 17건 중 13건은 5년 이내지만 설립·지점과 관련 없는 등기다. calibrated의 관련성 요건(2000~2014 판례에서 보정)이
1980년대 사건에도 그대로 맞았다. calibrated 실패 4건 중 3건은 심리미진 환송, 1건은 공장 관련 등기.

### 한계

- 공유물 분할 등 거래 유형, 추징 사유(1년 내 미사용·2년 내 매각)의 시점 계산은 입력이 아니다.
- 1977년 전(구 등록세법)은 자료가 없다.
