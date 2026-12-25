# 실질과세 (국세기본법 §14)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/nts14/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/NTS/Substance/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/NTS/Substance/Cases/C*.lean` | 판결 하나에 파일 하나(106개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/NTS/Substance/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/nts14/ledger/<사건번호>.json` | 문장 대장(106건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/nts14/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/nts14/ledger_summary.json` | 집계 |
| `docs/nts14/rules_notes.md` | 규칙 설계 기록 |
| `docs/nts14/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/nts14/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 29 | 24/29 | 5 | 4 | 1 | 24 | 0 |
| 검증용 | 50 | 46/50 | 1 | 0 | 1 | 49 | 0 |
| hold-out | 46 | 38/46 | 24 | 20 | 4 | 22 | 0 |

## 이전 구조의 기록

아래는 지운 파일(옛 `Substance*.lean`, `scripts/nts14/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/NTS/Substance.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/NTS/SubstanceLaws.lean` | 예시(괴리, 다단계 재구성 시기, 조세회피 목적) |
| `VerifiedJudgeKr/NTS/SubstanceCalibration.lean` | 보정용 판례 |
| `SubstanceValidation.lean`, `SubstanceHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/nts14/tsv_from_extract.py`, 생성 `scripts/nts14/gen.sh`.
명의신탁 증여의제는 `docs/gift45`, 부당행위계산 부인은 `docs/cit52`가 다룬다.

### 선별

참조조문에 국세기본법 제14조가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 27건, 검증용 2015년 이후 43건,
hold-out 2000년 전 77건 중 45건 무작위(seed 14) 추출(규칙 고정 후).

### 규칙

- 과세관청이 실질에 따라 과세(`bySubstance = true`): 적법 = 형식·실질 괴리 ∧ 법적 근거.
  법적 근거: 다단계·우회 거래 재구성(`multistep`)은 제14조 제3항 시행(2008. 1. 1., 법률 제8830호, 부칙 적용례 없음) 후 거래이거나 개별 세법 특별 규정이 있어야 한다.
  귀속(①)·거래내용(②)은 1975년 제정 때부터 있다.
- 과세관청이 형식대로 과세(`bySubstance = false`): 적법 = 괴리 없음.
- `calibrated`는 조세회피 목적(`avoidance`)도 요구한다(2008두8499 전원합의체 법리). 보정용에서는 이것으로 갈리는 사례가 없어 두 규칙의 결과가 같다.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 29 | 24 | 24 |
| 검증용(2015~, 규칙 고정 후) | 50 | 42 | 43 |
| hold-out(2000 전, 규칙 고정 후) | 46 | 38 | 38 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`.

실패는 `scripts/nts14/*_fail.txt`(고정 후 고치지 않음). 4건은 외국 단체 성격·실질귀속 심리미진 환송(`undetermined`),
1건은 개별 세법이 형식을 따르도록 정한 사안(2005두8030-2)이다.

고정 후 평가:
- 검증용에서 `calibrated`(조세회피 목적 요구)가 TMW 사건 2건을 더 맞히고 1건(2013두21373, 양수인 쪽 조세회피 목적 없음에도 실질과세)을 새로 틀렸다.
- 2010두1385(1999년 2단계 매매): 제14조 제3항 시행 전이라도 가장행위면 하나의 거래로 본다. 규칙의 날짜 조건(`multistepFrom`)은 가장행위와
  경제적 실질에 따른 재구성을 구분하지 못한다.
- 외국 투자단체의 법인성·실질귀속(론스타 상위투자자, 조세피난처 SPC 심리미진)은 `gap`만으로 갈리지 않는다.
- hold-out 실패 8건 중 6건은 기준시가 과세를 실지거래가액 한도로 제한한 1980~90년대 심리미진 환송(`undetermined`)으로, 모형 밖이다.
