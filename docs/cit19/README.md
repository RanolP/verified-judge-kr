# 법인세 손금 (법인세법 §19, 구 법인세법 §9, 손금불산입 규정)

## 구조: 판결문 문장 → 명제 → theorem

옛 구조(`by decide`로 규칙 출력과 판결을 비교)의 Lean 파일과 `scripts/cit19/`를 지우고 다음으로 바꿨다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/CIT/Deduction/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙 |
| `VerifiedJudgeKr/CIT/Deduction/Cases/C*.lean` | 판결 하나에 파일 하나(54개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `VerifiedJudgeKr/CIT/Deduction/Cases.lean` | 판결 파일 전부를 import한다. 루트 `VerifiedJudgeKr.lean`에 연결돼 `lake build`가 확인한다 |
| `docs/cit19/ledger/<사건번호>.json` | 문장 대장(54건): 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/cit19/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/cit19/ledger_summary.json` | 집계 |
| `docs/cit19/rules_notes.md` | 규칙 설계 기록 |
| `docs/cit19/ledger_gaps.txt` | 어휘·규칙 공백 |
| `docs/cit19/review_notes.md` | 검토 기록 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

### 결과 (사후 검증)

판결을 이미 본 뒤의 수치다. "옛 재현"은 입력한 판단값에 옛 규칙을 적용한 출력이 판결과 같은 쟁점 수이고, "증명됨"은 판결문 구절에서 옮긴 전제로 결론을 증명한 쟁점 수여서 재는 것이 다르다.

| 세트 | 쟁점 | 옛 재현 | 증명됨 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 43 | 43/43 | 16 | 16 | 0 | 27 | 9 |
| 검증용 | 11 | 11/11 | 3 | 3 | 0 | 8 | 1 |
| hold-out | 20 | 16/20 | 11 | 11 | 0 | 9 | 5 |

## 이전 구조의 기록

아래는 지운 파일(옛 `Deduction*.lean`, `scripts/cit19/` 등)에 관한 기록이다. 거기 적힌 파일 경로와 수치는 현재 코드의 것이 아니다.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/CIT/Deduction.lean` | 규칙(`literal`, `calibrated`) |
| `VerifiedJudgeKr/CIT/DeductionLaws.lean` | 예시(사업관련성, 실제 지출, 손금불산입, 위법 지출, 통상성 시행) |
| `VerifiedJudgeKr/CIT/DeductionCalibration.lean` | 보정용 판례 |
| `DeductionValidation.lean`, `DeductionHoldout.lean` | 검증용·hold-out 판례 (규칙 고정 후) |

버전표 `versions.md`, 추출 프롬프트 `extract_prompt.md`, 보정용 추출 `cal_extract.json`, 변환 `scripts/cit19/tsv_from_extract.py`, 생성 `scripts/cit19/gen.sh`.

### 선별

참조조문에 법인세법 제19조 또는 구 법인세법 제9조가 있는 세무 대법원 판결(사건번호 중복 제거). 보정용 2000~2014년 50건,
검증용 2015년 이후 11건, hold-out 2000년 전 82건 중 50건(고르게 뽑음, 규칙 고정 후 추출). 손금 산입 여부 쟁점만 쓴다.

### 규칙

손금 = 사업 관련 ∧ 통상성 ∧ 실제 지출(손실 확정) ∧ 손금불산입 규정 비해당 ∧ 사회질서에 심히 반하지 않음.
- `literal`: 통상성('일반적으로 인정되는 통상적인 것이거나 수익과 직접 관련된 것')은 1999. 1. 1. 이후 개시 사업연도부터 요건.
  그 전 구 법인세법 제9조는 순자산 감소만 요구했다.
- `calibrated`: 통상성을 늘 요건으로 본다.
- 개별 손금불산입 규정(접대비 한도·증빙 기준, 임원 보수, 업무무관, 지급이자 등, `versions.md`)은 판결의 판단(`disallowed`)으로 받는다.

### 결과

| 집합 | 쟁점 | `literal` 재현 | `calibrated` 재현 |
|---|---|---|---|
| 보정용(2000~2014) | 43 | 41 | 41 |
| 검증용(2015~, 규칙 고정 후) | 11 | 11 | 11 |
| hold-out(2000 전, 규칙 고정 후) | 20 | 16 | 16 |

검증용·hold-out 추출은 `val_extract.json`, `ho_extract.json`. 실패는 `scripts/cit19/*_fail.txt`(고정 후 고치지 않음).
hold-out에는 1999년 전 사업연도만 있다. 그런데도 통상성 요건을 둔 `calibrated`와 두지 않은 `literal`의 결과가 같다.
통상성이 결론을 가른 구법 사건이 표본에 없었다(구법 하 법원이 통상성을 따졌는지는 판단할 수 없다).
hold-out 실패는 자기 행사 경비를 기부금으로 주장(83누4), 앞선 처분으로 낸 세금(84누34), 남이 부담할 지연이자(88누6412),
대응비용 미입증 환송(90누10179)이다. 추출 필드가 이 이유들을 담지 못했다.

보정용 실패: 2005두12251-2(입증 부족), 2013두673-1(자본거래).
