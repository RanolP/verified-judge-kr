# 신주발행무효·합병·분할 (corpnull429)

상법 제418조·제429조·제513조의2·제516조(전환사채 유추)·제527조의5·제529조·제530조의9·제530조의11과 제335조·제337조. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Civil/CorpNullity/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙, 날짜 경계와 반례 |
| `VerifiedJudgeKr/Civil/CorpNullity/Cases/C*.lean` | 판결 하나에 파일 하나(91개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `docs/corpnull429/ledger/<사건번호>.json` | 문장 대장: 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/corpnull429/rules.json` | 허용 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/corpnull429/rules_notes.md` | 해석을 고른 곳, 규칙을 고친 기록 |
| `docs/corpnull429/versions.md` | 개정 시행일과 확인한 범위 |
| `docs/corpnull429/ledger_gaps.txt` | 어휘·규칙 공백, 법원과 어긋난 쟁점 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.** 옛 구조가 없는 새 영역이라 "옛 재현" 수치는 없다.

## 결과

| 세트 | 판결 | 쟁점 | 증명됨 | 그중 그 판결 자신의 법리 | 미증명 | 그중 부분 증명 | 그중 순환 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 26 | 49 | 12 | 9 | 37 | 19 | 22 |
| 검증용 | 30 | 46 | 8 | 4 | 38 | 14 | 5 |
| hold-out | 35 | 60 | 7 | 0 | 53 | 19 | 31 |
| 합계 | 91 | 155 | 27 | 13 | 128 | 52 | 58 |

- 증명된 쟁점은 모두 법원의 판단 전제(`Assessments`) 없이 인정사실만으로 증명했다.
- 증명되는 것은 주로 날짜로 정해지는 쟁점이다(제소기간, 새 무효사유, 6월 경과, 확정일자의 앞뒤, 시효). 신주발행이 무효인지, 경영상 목적이 있는지, 알고 있는 채권자인지는 법원이 여러 사정을 종합해 평가하고 당사자가 다툰 점이라 순환으로 두었다.
- 분할의 연대책임은 채권자가 분할을 미리 알아 손해를 입을 우려가 없는 경우(`noSurprise`)가 아니라는 말이 판결문에 없으면 증명하지 않았다.

### 세트

보정용은 규칙을 쓰기 전에 읽은 대법원 판결, 검증용은 규칙을 쓴 뒤 읽은 대법원 판결, hold-out은 규칙을 쓴 뒤 읽은 하급심 판결이다. 다만 독립된 표본은 아니다.

- 규칙은 첫 판결 62건을 옮긴 뒤 독립 검토와 판결에서 드러난 빈칸으로 한 번 고쳤다. 그중 2009다88631(보정용), 2007다73321·87다카2316(검증용), 2005나1484(hold-out)는 고친 규칙으로 증명되었다.
- hold-out 가운데 여럿은 같은 사건의 대법원 판결이 다른 세트에 있다(2019가합582601, 2021나16092, 2010나3904, 2015나63229, 2014가단118718, 2006가합81672, 2013나31696, 2016나2070346, 2011나2626, 2007나65674, 2007가합3117, 2006가합252).

### 증명된 쟁점

| 쟁점 | 목표 | 그 판결 자신의 법리 |
|---|---|---|
| 2000다37326-1 | `GroundBarred w` | bond_analogy, new_ground_barred |
| 2000다69927-1 | `¬ MayExercise w` |  |
| 2000두1850-1 | `TransferOk w` | cure_after_six |
| 2003다9636-3 | `Timely w` | bond_analogy, nonexistence_no_period |
| 2005나1484-1 | `SplitLiable w` |  |
| 2007다73321-1 | `SplitLiable w` | contract_before_split |
| 2008다37193-1 | `w.form = some .nullity ∧ ¬ Standing w` |  |
| 2009다88631-1 | `Loses w` | order_at_time |
| 2009다95769-1 | `SplitLiable w` | clause_required |
| 2010다49380-1 | `GroundBarred w` | new_ground_barred |
| 2010다49380-2 | `¬ InfringesPreemption w` | pro_rata_test |
| 2011다62076_62083-1 | `¬ HoldsShares w` |  |
| 2015다248342-1 | `MayExercise w` | register_only |
| 2016나2070346-1 | `Prior w` |  |
| 2017나23555-1 | `TransferOk w` |  |
| 2017다213197-2 | `NotPrescribed w` | same_prescription |
| 2017다221501-2 | `Prior w` | dated_certificate |
| 2021나16092-1 | `Standing w` |  |
| 2021나2016551-1 | `HoldsShares w` |  |
| 2021다201054-1 | `Timely w` | exercise_period |
| 2021다238711-1 | `HoldsShares w` |  |
| 2022다282746-1 | `MayExercise w` |  |
| 87다카2316-1 | `¬ HoldsShares w` | era_limit |
| 90나28097-1 | `Timely w` |  |
| 90나28097-2 | `HoldsShares w` |  |
| 93다8719-1 | `¬ TransferOk w` |  |
| 94다25735-2 | `MayExercise w` |  |

### 읽었으나 범위 안의 쟁점이 없어 뺀 판결

2018다292975, 92다16386, 2016다240338, 2004다27686, 2001다44352, 84가합1013, 2008다63949, 2008나15225, 2001거7, 2017다3222, 2015나30505.
