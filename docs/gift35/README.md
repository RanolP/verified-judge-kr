# 저가양수·고가양도에 따른 이익의 증여 (상증세법 제35조)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/gift35/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Gift/LowHigh/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/Gift/LowHigh/Cases/C*.lean` | 판결 하나에 파일 하나(24개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/Gift/LowHigh/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/gift35/ledger/<사건번호>.json` | 문장 대장(24건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/gift35/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/gift35/ledger_summary.json` | 집계 |
| `docs/gift35/rules_notes.md` | 규칙 설계 기록 |
| `docs/gift35/ledger_gaps.txt` | 어휘·규칙 공백 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 15 | 10/15 | 8 | 4 | 6 | 7 | 4 |
| 검증용 | 4 | 3/4 | 2 | 2 | 0 | 2 | 1 |
| hold-out | 8 | 8/8 | 8 | 1 | 9 | 0 | 0 |

## 이전 구조의 기록

아래는 지운 파일(옛 `LowHigh*.lean`, `scripts/gift35/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Gift/LowHigh.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/Gift/LowHighLaws.lean` | 일반 성질(2004년 전 비특수관계 비과세, 문턱 예시) |
| `VerifiedJudgeKr/Gift/LowHighCalibration.lean` | 보정용 판례 |
| `LowHighValidation.lean`, `LowHighHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 변환 `scripts/gift35/tsv_from_extract.py`, 생성 `scripts/gift35/gen.sh`.

### 규칙

- 특수관계 거래: 차액 ≥ 시가×30% 또는 ≥ 1억원(2003년까지)·3억원(2004년부터). 1997. 11. 9.까지 고가양도는 대가×30%.
- 비특수관계 거래: 2004. 1. 1. 이후 양수·양도분부터, 거래 관행상 정당한 사유 없이 차액 ≥ 시가×30%.
- 제외 재산(전환사채등, 상장주식 장내거래 등)은 `excluded`.
- `calibrated`: 시가가 입증되지 않으면 과세 불가, 비특수관계 거래의 정당한 사유 부존재는 과세관청이 증명(명시 없으면 `undetermined`).
- 가정: 1997년 전 구 상속세법 조문이 legalize-kr에 없어 1997년 규칙을 적용한다. 금액은 주당 단가일 수 있어 공제액(증여재산가액)은 모형 밖.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 15 | 9 | 9 |
| 검증용(2015~, 규칙 고정 후) | 4 | 2 | 3 |
| hold-out(2000 전, 규칙 고정 후) | 8 | 8 | 8 |

hold-out은 1997년 전 구 상속세법 사건이다. 1997년 규칙을 그대로 쓴 가정(특수관계 필수, 30%)으로 8건 모두 재현했다
(77누223: 시가 1,691원·대가 1,200원, 차액 29% 미달). 표본이 작아 가정을 확인했다고 보기는 어렵다.

### 한계

- 문턱 미달 판결이 시가·대가를 적지 않으면 판정할 수 없다(보정 실패 2건).
- 거래 유형(포괄적 교환 등 제35조 비적용 거래)은 입력이 없다.
- 시가 산정(보충적 평가, 매매사례가액) 쟁점은 대부분 `kind other`로 빠진다.
