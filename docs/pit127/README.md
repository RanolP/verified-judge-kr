# 원천징수의무: 대상 소득, 지급자, 지급(의제) (소득세법 §127, 법인세법 §73·§98, 구법 대응 조문)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/pit127/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/Withholding/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/PIT/Withholding/Cases/C*.lean` | 판결 하나에 파일 하나(50개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/PIT/Withholding/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/pit127/ledger/<사건번호>.json` | 문장 대장(50건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/pit127/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/pit127/ledger_summary.json` | 집계 |
| `docs/pit127/rules_notes.md` | 규칙 설계 기록 |
| `docs/pit127/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/pit127/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 27 | 23/27 | 9 | 5 | 4 | 18 | 0 |
| 검증용 | 44 | 33/44 | 16 | 11 | 5 | 28 | 0 |
| hold-out | 15 | 11/15 | 11 | 10 | 1 | 4 | 0 |

## 이전 구조의 기록

아래는 지운 파일(옛 `Withholding*.lean`, `scripts/pit127/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/PIT/Withholding.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/PIT/WithholdingLaws.lean` | 예시 |
| `VerifiedJudgeKr/PIT/WithholdingCalibration.lean` | 보정용 판례 |
| `WithholdingValidation.lean`, `WithholdingHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/pit127/tsv_from_extract.py`, 생성 `scripts/pit127/gen.sh`.
소득처분 자체(누구에게 무엇으로)는 `docs/cit67`, 소득 구분은 `docs/pit20`이 다룬다.

### 선별

참조조문에 소득세법 제127조(구 제142조)·법인세법 제73조·제98조(구 제59조 등)가 있는 세무 대법원 판결(사건번호 중복 제거).
보정용 2000~2014년 29건, 검증용 2015년 이후 31건, hold-out 2000년 전 45건(규칙 고정 후 추출).

### 규칙

징수처분 적법 = 원천징수 대상 소득 ∧ 원고가 지급자 ∧ 지급(또는 지급 의제).
- `literal`: 판결이 적지 않은 요건은 다툼 없음.
- `calibrated`: 지급자 여부(위임·대리 지급, 실질귀속자)는 판결이 확정하지 않았으면 판단 유보. 보정용에서 지급 위임 사건 2건(2010두21952, 2010두27479)이 이 유형이다.
- 대상 소득 목록, 소득처분 지급 의제일, 법인세 원천징수 세율의 시기별 변화는 `versions.md` §7에 정리했다.
  추출은 '대상 소득인가'를 판결의 판단으로 입력받으므로 날짜 조건으로 두지 않았다(가정). 세율·세액 계산은 다루지 않는다.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 27 | 21 | 22 |
| 검증용(2015~, 규칙 고정 후) | 44 | 32 | 32 |
| hold-out(2000 전, 규칙 고정 후) | 15 | 10 | 11 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`.

실패는 `scripts/pit127/*_fail.txt`(고정 후 고치지 않음). 외국 단체의 법인성 심리 환송(2011두4411, 2011두7311), 감면 대상 채권(2006두7904),
원천징수세액 상당액 gross-up(2008두9959)은 모형 밖이다.

검증용 실패 12건 중 11건은 외국법인 소득의 실질귀속자·조세조약 제한세율(론스타, TMW, SICAV, 사용료 등) 사안이다.
규칙은 `ownerOk`를 입력만 받고 판단에 쓰지 않아(보정용에 사례가 적었다) 이 유형을 재현하지 못한다. 2015년 이후 원천징수 분쟁의 중심이
국제거래로 옮겨 간 것을 보정용이 반영하지 못한 표본 편향이다. hold-out 실패는 납세고지 방식(83누686), 실제 지급액(85누451), 지급 증명 심리미진(86누33).
