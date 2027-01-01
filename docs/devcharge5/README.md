# 개발부담금·학교용지부담금 (devcharge5)

개발이익 환수에 관한 법률 제5조~제14조(대상 사업, 납부 의무자, 부과 시점, 개시시점 지가, 개발비용, 결정·부과)와 학교용지 확보 등에 관한 특례법 제5조(부과 대상, 제외)를 Lean 4로 옮기고 판결 90건으로 검증한다. 처음부터 새 구조로 만든 영역이라 옛 TSV와 옛 재현 수치가 없다. 옮기는 규칙은 `docs/ledger_guide.md`.

| 파일 | 내용 |
|---|---|
| `VerifiedJudgeKr/Admin/DevCharge/Rules.lean` | 원자 사실의 어휘(`World`)와 규칙, 날짜 경계와 반례 |
| `VerifiedJudgeKr/Admin/DevCharge/Cases/C*.lean` | 판결 하나에 파일 하나(90개). `scripts/ledger/build.py`가 대장에서 만든다 |
| `docs/devcharge5/ledger/<사건번호>.json` | 문장 대장: 판결문의 문장과 분류, 쟁점별 명제 |
| `docs/devcharge5/rules.json` | 허용 목표, 약한 목표, 평가적 술어, 판례 법리와 출처 판결 |
| `docs/devcharge5/versions.md` | 조문 버전과 시행일을 무엇으로 확인했는지, 보지 못한 것 |
| `docs/devcharge5/rules_notes.md` | 규칙 설계 기록, 검토로 고친 것, 확신이 낮은 해석 |
| `docs/devcharge5/ledger_gaps.txt` | 어휘·규칙 공백 |

**명제는 에이전트가 옮겼고 사람 검토 전이다.**

## 다루지 않는 것

토지보상·환매, 재건축 조합, 세금, 가산금·체납처분, 처분의 당연무효, 표준지 선정과 비준율, 부담금 액수의 계산.
헌법재판소 결정 원문은 자료에 없어 판결문의 인용으로만 다뤘다.

## 결과 (사후 검증)

이 절의 수와 표는 2027-01의 하급심 보강·규칙 추가·강도 점검 전의 것이다. 지금의 증명과 약점은 `python3 scripts/ledger/strength.py --list devcharge5`로 본다.

| 세트 | 쟁점 | 증명됨 | 그중 약한 목표 | 그중 같은 판결의 법리 | 판단 전제 없이 | 미증명 | 그중 부분 증명 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 보정용 | 50 | 22 | 13 | 22 | 19 | 28 | 11 |
| 검증용 | 47 | 12 | 7 | 4 | 11 | 35 | 14 |

보정용은 규칙의 법리 출처로 든 판결이고 검증용은 나머지다. 검증용도 규칙을 쓰기 전에 판시사항이나 판결요지를 본 것이 있어 독립된 시험이 아니다.

증명된 34개 가운데 26개는 그 판결 자신이 세운 법리를 썼다. 이런 증명은 규칙이 그 판결을 옳게 옮겼다는 것만 보이고, 법리 없이 조문에서 결론이 나온다는 뜻은 아니다.
강한 목표이면서 같은 판결의 법리를 쓰지 않은 것은 2개다(93누21071-2, 96누12337-1).

### 증명한 쟁점

| 쟁점 | 목표 | 세기 | 같은 판결의 법리 | 판단 전제 수 |
|---|---|---|---|---:|
| 2001두4627-1 | `ActualPriceBase w` | 강 | price_unconstitutional | 1 |
| 2007두20263-1 | `KindMet w ∧ SizeMet w` | 약 | permit_area | 1 |
| 2007두24920-1 | `BelowAlone w` | 약 |  | 0 |
| 2012두26166-1 | `LiableByPosition w` | 약 | trustee_owner | 0 |
| 2013두14696-1 | `LiableByPosition w` | 약 | trustee_owner | 0 |
| 2014두40531-1 | `¬ SchoolLevy w` | 강 | no_deeming | 0 |
| 2014두47686-1 | `¬ SchoolLevy w` | 강 | no_deeming | 0 |
| 2015두37815-1 | `¬ SchoolLevy w` | 강 | no_deeming | 0 |
| 2017두30122-1 | `¬ SchoolLevy w` | 강 | cash_out | 0 |
| 2023다252551-1 | `CountWrong w` | 약 | actual_residents | 0 |
| 2023두48445-1 | `¬ MustSubtractExisting w` | 약 | exhaustive_exclusions | 0 |
| 2025두35759-1 | `LiableByPosition w` | 약 | borrow_includes_superficies | 0 |
| 92누19354-1 | `NotLiableByPosition w` | 약 | gain_accrues | 0 |
| 93누10521-1 | `NotLiableByPosition w` | 약 |  | 0 |
| 93누13278-1 | `¬ Liable w` | 강 | member_not_liable | 0 |
| 93누20337-1 | `Covered w` | 강 | joint_total | 0 |
| 93누21071-1 | `EndSupported w` | 약 |  | 0 |
| 93누21071-2 | `DirectoryBreachOnly w` | 강 |  | 0 |
| 93누24209-1 | `EndSupported w` | 약 |  | 0 |
| 93누2940-1 | `NotLiableByPosition w` | 약 | gain_accrues | 0 |
| 93누4069-1 | `¬ EndsEarlyBy w .sale` | 약 | sale_before_approval | 0 |
| 93누7495-1 | `EndSupported w` | 약 | build_start | 1 |
| 93누7518-1 | `ActualPriceBase w` | 강 | price_old_decree_void | 0 |
| 96누12337-1 | `Covered w` | 강 |  | 0 |
| 97누1075-1 | `¬ Covered w` | 강 | used_before_act | 0 |
| 97누1211-1 | `DirectoryBreachOnly w` | 강 | directory_period | 0 |
| 97누17902-1 | `BelowAlone w` | 약 | first_permit | 1 |
| 97누2153-1 | `KindMet w` | 약 |  | 0 |
| 97누2153-2 | `¬ EndsEarlyBy w .tempUse` | 약 |  | 0 |
| 97누9147-1 | `¬ EndsEarlyBy w .sale` | 약 | member_supply_not_sale | 0 |
| 98두17326-1 | `BelowAlone w` | 약 | changed_area | 0 |
| 98두18619-1 | `KindMet w` | 약 | no_physical_work | 0 |
| 98두5859-1 | `ActualPriceBase w` | 강 | price_unconstitutional | 0 |
| 98두7565-1 | `ActualPriceBase w` | 강 | price_unconstitutional | 0 |

### 미증명 63개

- 판결문에 필요한 사실·판단 구절이 없음 24, 규칙에 법리가 없거나 순환 26, 법원이 결론을 내지 않음 12, 어휘 없음 1.
- 다툰 점에 대한 법원의 평가를 전제로 받아야 결론이 나와 순환으로 둔 것: 2000두2167-1, 2002두8411-1, 2006두13473-1, 2006두8020-1, 2006두8020-2, 2010두18734-1, 2010두23774-1, 2011두17318-1, 2012두18783-1, 2014두2737-1, 2014두43349-1, 2016두40863-1, 2020두49041-1, 2021두45534-1, 2022두32900-1, 2023두48445-2, 94누3759-1, 94누4981-1, 95누4285-1, 97누19328-1, 98두2881-1, 98두5903-2, 99두4563-2.

이 영역은 다툰 점이 대부분 평가(연접인지, 사실상 개발이 끝났는지, 정상적인 거래가격인지, 이익이 실질적으로 귀속됐는지)라서 미증명이 많다.
