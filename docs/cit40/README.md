# 손익 귀속시기 (법인세법 §40·§43, 구 법인세법 §17, 시행령 §68~§71)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/cit40/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/CIT/Timing/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/CIT/Timing/Cases/C*.lean` | 판결 하나에 파일 하나(74개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/CIT/Timing/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/cit40/ledger/<사건번호>.json` | 문장 대장(74건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/cit40/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/cit40/ledger_summary.json` | 집계 |
| `docs/cit40/rules_notes.md` | 규칙 설계 기록 |
| `docs/cit40/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/cit40/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 35 | 30/35 | 1 | 0 | 1 | 34 | 2 |
| 검증용 | 18 | 15/18 | 0 | 0 | 0 | 18 | 3 |
| hold-out | 35 | 34/35 | 2 | 1 | 1 | 33 | 5 |

## 이전 구조의 기록

아래는 지운 파일(옛 `Timing*.lean`, `scripts/cit40/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/CIT/Timing.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/CIT/TimingLaws.lean` | 예시 |
| `VerifiedJudgeKr/CIT/TimingCalibration.lean` | 보정용 판례 |
| `TimingValidation.lean`, `TimingHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/cit40/tsv_from_extract.py`, 생성 `scripts/cit40/gen.sh`.

### 선별

참조조문에 법인세법 제40조·제43조(구 제17조)가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 39건, 검증용 2015년 이후 24건,
hold-out 2000년 전 34건(규칙 고정 후 추출).

추출 관례: 첫 추출(v1)에서 손금 부인 사안의 사실 필드가 납세자 주장 연도를 가리키는 것과 과세관청 귀속 연도를 가리키는 것이 섞여,
규칙 고정 전에 `perspective` 필드를 추가하고 보정용을 다시 추출했다(v2만 사용).

### 규칙

그 연도가 귀속 연도로 맞는가(`yearOk`) = 권리 확정 ∧ 시행령 귀속시기. 과세관청 귀속 연도면 맞을 때 적법, 납세자 주장 연도면 틀릴 때 적법.
- `calibrated`: 기업회계기준·관행을 존중할 사안(`accounting = true`)이면 납세자 회계처리 연도가 귀속 연도(과세관청의 다른 연도 귀속은 위법).
  납세자 주장 연도에 장부 계상이 없어 존중할 수 없으면(`accounting = false`, 결산조정 대손 등) 그 연도 손금은 부인된다.
- 시행령 귀속시기 규정의 시기별 변화(`versions.md`)는 추출이 '시행령 귀속시기에 맞는가'를 판단으로 입력받으므로 날짜 조건으로 두지 않았다(가정).
- 후발적 사유(`laterEvent`)는 보정용에서 적법·위법·미정이 섞여 규칙에 넣지 않았다.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 35 | 28 | 30 |
| 검증용(2015~, 규칙 고정 후) | 18 | 17 | 15 |
| hold-out(2000 전, 규칙 고정 후) | 35 | 32 | 33 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`.

실패는 `scripts/cit40/*_fail.txt`(고정 후 고치지 않음). 후발적 사유(가격 인하·계약 해제) 4건, 익금·손금 동액 산입으로 과세표준 불변(2004두8170)은 모형 밖이다.

고정 후 평가: `calibrated`의 회계처리 보정은 hold-out에서 1건(91누1684, 장부 계상 없는 대손의 부인)을 더 맞혔지만, 검증용에서 2건을 새로 틀렸다
(2014두44847 신계약비: 회계처리와 달리 세법상 이연이 적법; 2017두169: 장부 계상이 없어도 손금 귀속을 인정).
`accounting` 필드가 '회계처리를 존중할 사안인가'와 '회계처리가 그 연도를 가리키는가'를 구분하지 못하는 추출 설계의 한계로 보인다. 일관된 개선이라고 주장하지 않는다.
