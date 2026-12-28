# 고용보험 급여와 부정수급 제재 (empins70)

고용보험법 제35조·제40조·제58조·제61조·제62조·제70조·제73조·제107조와 시행령·시행규칙의 부정수급 제재를 명제로 옮기고, 판결의 결론이 인정사실과 규칙에서 나오는지 본다.
구조와 옮기는 규칙은 `docs/ledger_guide.md`를 따른다. **명제는 에이전트가 옮겼고 사람 검토 전이다.**

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Labor/EmploymentInsurance/Rules.lean` | 어휘(`World`)와 규칙, 날짜 경계·침묵·반례 시험 |
| `VerifiedJudgeKr/Labor/EmploymentInsurance/Cases/C*.lean` | 판결 하나에 파일 하나. `scripts/ledger/build.py`가 대장에서 만든다 |
| `docs/empins70/ledger/` | 문장 대장 |
| `docs/empins70/rules_notes.md` | 규칙 설계와 고친 기록, 확신이 낮은 해석, 사람이 정할 것, 뺀 판결 |

## 결과

판결 37건, 쟁점 48개. 보정용은 규칙을 정하기 전에 읽은 판결, 검증용은 규칙을 정한 뒤 읽은 판결이다.

| 세트 | 쟁점 | 증명됨 | 그중 약한 목표 | 그중 같은 판결의 법리 | 판단 전제 없이 | 받은 판단 전제 수 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 29 | 11 | 6 | 10 | 11 | 0 | 18 | 17 |
| 검증용 | 19 | 1 | 0 | 0 | 1 | 0 | 18 | 12 |

미증명 가운데 20개는 다툰 점에 대한 법원의 결론을 전제로 받아야만 증명돼 순환이라 두었다. 부분 증명에는 빠진 전제를 가정으로 둔 조건부 명제가 있다.

### 증명된 쟁점

| 쟁점 | 세트 | 목표 | 세기 | 같은 판결의 법리 |
|---|---|---|---|---|
| 2003구합8144-1 | 검증용 | `NoGround w` | 결론 | - |
| 2004두6105-1 | 보정용 | `Fraud w` | 약한 목표 | inflated_no_entitlement |
| 2007구합48155-1 | 보정용 | `FiledLate w` | 약한 목표 | leave_until_one |
| 2009두4272-1 | 보정용 | `Addressee w` | 약한 목표 | lent_name |
| 2012두16565-1 | 보정용 | `Ground w` | 약한 목표 | ban_refund_2008 |
| 2012두16565-2 | 보정용 | `NoGround w` | 결론 | ban_refund_2008 |
| 2015두51651-1 | 보정용 | `NoGround w` | 결론 | fraud_def, strict_fraud |
| 2016구단60150-1 | 보정용 | `NoGround w` | 결론 | - |
| 2018두63143-1 | 보정용 | `Unqualified w` | 약한 목표 | unemployed_required |
| 2019누12509-1 | 보정용 | `NoGround w` | 결론 | aggregate30 |
| 2024두48893-1 | 보정용 | `Ground w` | 약한 목표 | continuous_month, fraud_amount_only |
| 2026구합50114-1 | 보정용 | `NoGround w` | 결론 | accrual30 |

`Ground w`는 처분사유가 있고 법이 정한 범위 안이라는 것만 말한다. 재량권 일탈·남용이나 신뢰보호, 소멸시효 같은 다른 사유가 없다는 뜻이 아니다.
