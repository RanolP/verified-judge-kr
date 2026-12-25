# 독립 검토: nts39 형식상 등재 무한책임사원 (46c51f25)

대상: `46c51f2581bf29918b96ab4ed7d1f9029f4dbea5` (부모 `7c2f47fa`). 이 커밋은 검토 시점의 작업 브랜치에 병합되어 있지 않다.
규칙과 대장은 고치지 않았다. 검토자는 에이전트이며 사람 검토가 아니다.

## 판정 요약

| 항목 | 판정 |
| --- | --- |
| 1. 등기 사실과 형식상 등재 평가의 분리 | 통과(단서 있음) |
| 2. 법리의 근거와 법률 제17650호 뒤 적용 | 결론은 지지, 근거 표시는 고칠 것. 시점 조건은 불필요 |
| 3. 반례 | 원문 사건의 결론이 뒤집히는 것은 없음. 가상 세계에서 두 가지 위험 |
| 4. 다른 증명의 `role` 전제 | 원문과 반대되는 것은 찾지 못함 |

## 1. 판결 원문이 둘을 따로 말하는가 — 통과(단서 있음)

- 등기 사실: s9에서 원심이 "…각 납세의무 성립일은 물론 현재에 이르기까지도 원고가 위 소외회사의 무한책임사원으로 등기되어 있는 사실…이 인정되기는 하나"라고 인정한다. `findings`의 f1은 이 범위를 넘지 않는다.
- 평가: s9 "그 인정사실에 의하면 원고는 … 지분을 양도하여 그 출자를 회수하고 사실상 퇴사하여 … 운영에 관여한 바 없었다 할 것이므로". 사실에서 끌어낸 판단이라 `assessments`로 둔 것은 맞다.
- 목표(`¬ Liable39 w`)를 받아 적은 것은 아니다. 인용은 "…원고가 위 소외회사의 무한책임사원임을 전제로 … 위법" 앞에서 끝난다.
- 단서 1: "형식상 등재"라는 말은 s9의 적용 부분에 없다. s8의 일반 법리("단지 형식상으로 법인의 등기부상 무한책임사원으로 등재되어 있다는 사유만으로")에만 있다. s9의 양도·퇴사·불관여를 `formalPartner`로 묶은 것은 옮긴이의 대응이다. s8에 비추어 무리는 없다고 본다.
- 단서 2: `formalPartner` 하나가 결론을 정하므로 이 정리는 법원의 핵심 판단을 전제로 받는 얇은 증명이다. 지분 양도와 1986.1.5. 임시총회 동의는 s9의 "…결의를 한 사실"로 따로 인정되어 있어 `findings`에 더 옮길 수 있다(선택).

## 2. 법리의 근거 — 결론은 지지, 표시는 고칠 것

- 90누4235 s8은 제1호에 관하여 직접 말한다: "성립일 현재 실질적으로 무한책임사원으로서 그 법인의 운영에 관여할 수 있는 위치에 있음을 요하고, 단지 형식상으로 … 등재되어 있다는 사유만으로 곧 … 납세의무를 부과시킬 수 없다".
- 89누1414와 88누9909는 무한책임사원 사건이 아니다. 둘 다 "국세기본법 제39조 제2호에 의하여 법인의 주주에게/주주에 대하여"로 시작하는 과점주주 사건이다. 90누4235가 "등 참조"로 끌어 쓴 것이므로 유추의 출처다.
- 고칠 방향: `Rules.lean`의 `unlimited` 설명과 `rules.json`의 `formal_partner` 출처에서 제1호의 직접 근거는 90누4235뿐이라고 적는다. 두 판결은 "과점주주에 관한 같은 법리(90누4235가 참조)"로 구분하거나 출처에서 뺀다.
- 법률 제17650호: 직전 제1호는 "무한책임사원", 개정 뒤는 "무한책임사원으로서 … 가. 합명회사의 사원 나. 합자회사의 무한책임사원"이다. 대상 사원이 달라졌다고 볼 문언이 없다. 바뀐 "지배적인 영향력" 요건은 제2호의 것이다. 따라서 시점 조건은 필요 없다고 본다.
- 한계: 제17650호 뒤에 이 법리를 제1호에 적용한 판결은 찾지 못했다. 위 판단은 문언 비교에서 나온 해석이다. `ledger_gaps.txt`의 "확인하지 않았다"는 문구는 이 결과로 바꿀 수 있다.
- 검색 범위: precedent-kr의 `세무`·`일반행정`·`민사`에서 "무한책임사원"과 "제2차"가 있고 "형식상|실질적으로|명의" 중 하나가 있는 파일 13건. 90누4235 외에 87다카684는 열지 않았고, 나머지는 해당 낱말 주변만 봤다.

## 3. 반례 — 임시 폴더에서 컴파일

46c51f25의 `Basic.lean`·`Rules.lean`·nts39 사건 파일 108개를 임시 폴더에 꺼내 Lean 4.15.0으로 컴파일했다. 108개 모두 종료 코드 0, 출력 없음.

- 막히는 기존 결론: 트리 안에서 `Obligor39.unlimited`로 책임을 세우는 사건 증명은 없다(`git grep` 결과 `formalPartner`를 쓰는 사건은 90누4235뿐이고, 그 밖에 `unlimited`가 나오는 곳은 2011두9287이 `cases h`로 이 생성자를 배제하는 한 줄이다). 따라서 지금 막히는 것은 없다.
- 새 요건의 효과: `role = .unlimitedPartner`만으로는 더 이상 서지 않는다(`registration_alone_insufficient`). `formalPartner`를 거짓으로 둔 모델에서는 선다(`c_stands`). 앞으로 제1호 인용 사건은 `¬ w.formalPartner` 전제를 따로 받아야 하는데, 판결이 이를 말하지 않는 경우가 있을 수 있다.
- 제2호에는 효과가 없다(`d_no_effect`).

가상 세계 두 가지(해당하는 판결은 없음):

- **A.** 합자회사에서 유한책임사원으로 책임을 바꿨으나 등기 전인 자. 지분 60%, 지배적 영향력, 2022년 성립. 새 설명대로 `role := .unlimitedPartner`, `formalPartner := True`로 적으면 `¬ Obligor39`가 증명된다(`a_blocked`). 실제 지위 `.limitedPartner`로 적으면 `Obligor39`가 증명된다(`a_actual`). 형식상 등재라는 사정이 제2호까지 지운다.
- **B.** 등기하지 않은 실질 무한책임사원. "`role`에는 등기된 지위"를 따라 `.other`로 적으면 `¬ Obligor39`가 증명된다(`b_blocked`). 그런데 s8은 국가가 상법 제37조의 제3자가 아니라고 하고, 89누3748·89누7979의 대장은 등기 언급 없이 실제 퇴사를 `.other`로 적는다.

고칠 방향: `role`에는 법원이 인정한 실제 지위를 적고, "무한책임사원으로 등기됨"은 별도 필드로 두어 `formalPartner`와 함께 제1호에서만 쓴다. 최소한으로 고친다면 `unlimited` 설명에 "실제 지위가 인정되면 `role`에는 그 지위를 적는다"를 더한다. 90누4235-1의 결론은 어느 쪽에서도 유지할 수 있다.

B의 실체 판단(등기 없는 사원에게 제1호를 적용할 수 있는지)은 직접 판결이 없어 사람이 정할 일이다.

## 4. 다른 증명의 `role` 사실 — 원문과 반대되는 것 없음

46c51f25의 대장 108건 중 `role` 전제가 있는 73건의 판결 이유 전문을 읽고, 전제와 대조했다.

- `.shareholder`가 아닌 전제: 86누146(`.limitedPartner`, 유한책임사원), 86누167-2(`.other`, 그 사업연도에 주주가 아님), 89누3748·89누7979(`.other`, 성립일 전 퇴사), 2019두60226(`.coopMember`, 영어조합법인 출자자), 90누4235(`.unlimitedPartner`). 모두 원문과 맞는다.
- 법원이 "주주가 아니다"라고 한 여러 사건도 `role = .shareholder`다. `Role`의 설명이 "가졌다고 과세관청이 본" 지위이고, 주주가 아니라는 판단은 `holders`(본인 없음 또는 `registered`)와 `nominal`로 따로 받으므로 반대 전제로 보지 않았다.
- 다만 `role`의 뜻이 세 가지로 쓰인다: 과세관청이 본 지위(`Role` 설명), 성립일 현재 사실(`World` 주석, 89누3748의 `.other`), 등기된 지위(이번 `unlimited` 설명). 하나로 정해 적는 것이 좋다.

## 못 본 것

- 대장에 `role` 전제가 없는 35건의 판결문(뒤에 읽었다. 5번).
- 4번에서 `holders`·`nominal` 등 `role` 밖의 전제가 원문과 맞는지.
- 89누1414·88누9909·90누4235의 원심 판결.
- 커밋의 `docs/hidden_field_conflicts_tax.md`, `docs/nts39/README.md`, `ledger_summary.json` 내용. `build.py`를 다시 돌려 생성 파일이 대장과 같은지도 확인하지 않았다.
- 전체 `lake build`(지시에 따라 하지 않음).

## 5. `role` 전제가 없는 35건 (추가 검토)

2번의 출처 표시는 이 브랜치에 46c51f25를 cherry-pick한 뒤 고쳤다(`Rules.lean` 설명, `rules.json` 출처).

대장의 `meta`·`procedure`를 뺀 문장 전부(판결 이유)를 35건 39쟁점에 대해 읽었다. 못 읽은 사건 번호는 없다.

- **결론이 법원과 다른 증명은 찾지 못했다.** 증명 23쟁점의 목표는 법원 결론과 같은 방향이다.
- 증명 23쟁점은 모두 제41조(사업양수인)다. `Liable41`·`Scope41`은 `role`을 쓰지 않으므로 지위 전제가 빠진 것이 아니다.
- 사원·주주 지위가 걸리는데 전제에 없는 것은 미증명 3쟁점이다: 90누1083-1, 91누1721-2, 95누13203-1. 판결 이유에 보유 비율이 없어 `role`을 더해도 `Majority`는 서지 않는다.

| 쟁점 | 상태 | 판정 |
| --- | --- | --- |
| 2010두3428-1 | 증명(`Scope41`, 요건 일부) | 책임 인정과 같은 방향. 지위 무관 |
| 2010두3428-2, 80누150-3, 80누500-1, 82누192-2, 90누1892-3 | 증명(`¬ Liable41`) | 법원과 같음. 지위 무관 |
| 82누291-1, 82누292-1, 82누553-1, 84누296-1, 84누513-1, 84누560-1, 84누609-1, 84누674-1, 85누662-1, 85누893-1, 86누255-1, 86누397-1, 86누605-1, 87누36-2, 88누1653-1, 89누6327-1 | 증명(`¬ Liable41`) | 법원과 같음. 지위 무관. 포괄 승계 부정을 판단 전제로 받는다 |
| 85누392-1 | 증명(`¬ Liable41`) | 법원과 같음. 지위 무관. 아래 참고 |
| 90누1083-1 | 미증명(`rule_gap`) | 과점주주 지위를 전제로 책임 범위만 판단. `role` 없음 |
| 91누1721-2 | 미증명(`no_facts`) | 형식상 주주 주장 배척. `role`·`holders` 없음 |
| 95누13203-1 | 미증명(`no_facts`) | 형식상 주주 주장 배척. `role`·`holders` 없음 |
| 2003두13083-1 | 미증명(`rule_gap`) | 쟁점은 적용 법령. 지위는 다툼이 아님 |
| 95누14756-2 | 미증명(`no_facts`) | 쟁점은 징수부족액. 판결 이유에 지위가 나오지 않음 |
| 2000두4095-1, 78누107-1, 80누150-1, 82누192-1, 90누1892-1, 95누15704-1, 97누17469-1 | 미증명 | 사업양수인 쟁점. 지위 무관 |
| 81누134-1, 82누311-1 | 미증명(`court_undetermined`) | 파기환송. 사업양수인 쟁점, 지위 무관 |
| 88누803-1, 91누8999-1 | 미증명 | 책임 부정. 사업양수인 쟁점, 지위 무관 |

사람이 볼 것(결론은 바뀌지 않음):

- 80누500-1의 `taxKind = .officialAssessed`는 원천징수 갑종근로소득세를 적은 것이다. 판결은 "원천징수의무자인 위 소외 회사에 부과될 것"이라고 하지만 `TaxKind`에는 원천징수 값이 없다.
- 85누392-1은 원시 술어가 아닌 규칙 술어의 부정 `¬ Transferee w`를 판단 전제로 받는다. 다른 사업양수인 사건의 `¬ w.comprehensive`와 형식이 다르다(실질 차이는 6번).

## 6. 증명된 제41조 24쟁점의 전제를 문장 단위로 대조

앞에서 23쟁점이라고 적었으나 대장의 증명된 제41조 쟁점은 24개다. 92누10210-3이 `role` 전제가 있는 사건이라 빠져 있었다. 24쟁점의 전제 48개(사실 26, 평가 22)를 모두 봤다.

인용은 대장의 구절이며 48개 중 `src=whole` 1개를 뺀 47개가 판결 원문 파일에 그대로 있음을 확인했다(공백 무시). 앞뒤 문맥을 읽고 판정했다. "원심 문장(수긍)"은 원심의 인정·판단을 옮긴 문장이며 대법원이 모두 수긍했다. 파기한 원심 문장을 받은 전제는 없다. 2010두3428은 원심의 법리를 배척했지만 전제는 대법원이 스스로 적은 사실과 판단에서 나왔다.

집계: 맞음 27, 원심 문장(수긍) 19, 원문과 다름 1, 판결의 침묵에서 옮김 1, 받치는 문장 없음 0.

**결론이 틀리게 서는 증명은 찾지 못했다.**

### 문제 전제와 뺐을 때의 결과 (임시 폴더, Lean 4.15.0)

- **80누500-1 f1 `w.taxKind = .officialAssessed` — 원문과 다름.** s19는 원천징수하는 갑종근로소득세를 말하고 "부과될 것"이라고 한다. `officialAssessed`는 "정부가 부과(납세고지)한 본세"다.
  - 빼면 원래 증명은 서지 않는다. `f2`만으로는 책임이 서는 모델이 있다(`c80_500_timing_needs_f1`: 신고납세, 양도일 전 신고).
  - 같은 결론은 법원의 첫째 이유인 `a1 ¬ w.comprehensive`(s15)로 선다(`c80_500_without_f1`).
  - 이후 고쳤다: `f1`을 빼고 증명을 `a1`로 바꿨다. 이 쟁점은 전에도 `a1`을 적고 있어 '판단 전제를 받은 쟁점'으로 세었으므로 증명·전제 없는 증명·판단 전제 수는 그대로고, 쓴 문장 수만 279→278이다(앞서 '전제 없는 증명에서 빠진다'고 적은 것은 틀렸다).
  - 고칠 방향(고치기 전 기록): 증명을 `a1`로 바꾼다. 시기 이유로 증명하려면 원천징수 세목의 확정 시기를 규칙에 넣어야 한다. 지금 규칙에는 원천징수 값이 없다. 사람이 정할 일이다.
- **92누10210-3 f1 `w.lawBefore = none` — 판결의 침묵.** 증명에 쓰지 않는다. 빼도 선다(`c92_10210_without_f1`).

### 평가와 결론에 가까운 전제

- 평가 22개는 모두 `assessments`에 있다. `findings`에 숨은 평가는 찾지 못했다.
- 2010두3428-1의 `a1 comprehensive`·`a2 taxOfBusiness`는 평가 술어지만 다툰 점이 아니다. 법원이 사실로 적은 구절에서 옮겼고 `assessments`로 표시돼 있다.
- **규칙 술어를 그대로 받음:** 85누392-1 `¬ Transferee w`. `¬ w.comprehensive`로 바꿔도 선다(`c85_392_with_primitive`). `a1` 없이 `f1`만으로는 서지 않는다(`c85_392_without_a1`). 2019년 전 시행령에서는 두 전제의 실질이 같으므로, 5번에서 "결론에 더 가깝다"고 적은 것은 형식의 차이로 바로잡는다. 고칠 방향: 원시 술어로 바꾼다.
- **다툰 요건 하나를 받아 그대로 결론이 됨 (`¬ w.comprehensive`, 16쟁점):** 82누291-1, 82누292-1, 82누553-1, 84누296-1, 84누513-1, 84누560-1, 84누609-1, 84누674-1, 85누662-1, 85누893-1, 86누255-1, 86누397-1, 86누605-1, 87누36-2, 88누1653-1, 89누6327-1.
- **같은 모양 (`¬ w.taxOfBusiness`, 2쟁점):** 80누150-3, 82누192-2.
  - 위 19쟁점(85누392-1 포함)은 규칙이 요건을 연결하는 한 단계만 더한다. 증명 수를 법리 검증의 수로 읽으면 안 된다.
- 84누513-1, 84누560-1, 85누893-1, 86누397-1, 87누36-2의 평가 인용은 사실을 말하는 구절이다. 같은 문장이나 판결에 평가가 있어 표에 함께 적었다. 고칠 방향: 인용을 평가 구절까지 늘린다.
  - 이후 84누513-1, 85누893-1, 87누36-2는 인용을 평가 구절까지 늘렸다(전제와 문장 번호는 그대로). 아래 표의 인용은 고치기 전 것이다.
  - 84누560-1(a1 s13, 평가는 s15)과 86누397-1(a1 s9, 평가는 s11)은 평가 구절이 다른 문장이라 한 인용에 담을 수 없어 그대로 뒀다. 86누397-1은 앞선 검토에서 근거를 결론 문장 s11에서 s9로 옮긴 것이다(대장 note).

### 전제별 표

| 쟁점 | 전제 | 성격 | 판정 | 원문 인용 (문장 번호) |
| --- | --- | --- | --- | --- |
| 2010두3428-1 | f1 `w.lawBefore = some 9911` | 사실 | 맞음 | “구 국세기본법(2010. 1. 1. 법률 제9911호로 개정되기 전의 것) 제22조, 제41조 제1항” (m1) |
| 2010두3428-1 | f2 `w.decreeBefore = some 20516` | 사실 | 맞음 | “구 국세기본법 시행령(2007. 12. 31. 대통령령 제20516호로 개정되기 전의 것) 제10조의2 제1호, 제22조” (m1) |
| 2010두3428-1 | f3 `w.transferDate = 20071115` | 사실 | 맞음 | “원고는 2007. 11. 15. 주식회사 프리머스화정(이하 ‘프리머스’라 한다)으로부터 고양시 덕양구 화정동 966-1에 있는 씨네플러스 영화관 운영사업(이하 ‘이 사건 사업’이라 한다)에 관한 권리와 의무를 포괄하여 양수한 사실” (s12) |
| 2010두3428-1 | f4 `w.taxKind = .selfReturned` | 사실 | 맞음 | “부가가치세 32,634,150원(이하 ‘이 사건 부가가치세’라 한다)을 예정신고” (s12) |
| 2010두3428-1 | f5 `w.returnDate = some 20071024` | 사실 | 맞음 | “프리머스가 2007. 10. 24. 이 사건 사업에 관하여 2007년 제2기 예정신고” (s12) |
| 2010두3428-1 | a1 `w.comprehensive` | 평가 | 맞음 | “씨네플러스 영화관 운영사업(이하 ‘이 사건 사업’이라 한다)에 관한 권리와 의무를 포괄하여 양수한 사실” (s12) |
| 2010두3428-1 | a2 `w.taxOfBusiness` | 평가 | 맞음 | “이 사건 사업에 관하여 2007년 제2기 예정신고기간(2007. 7. 1.부터 9. 30.까지)의 부가가치세” (s12) |
| 2010두3428-2 | f1 `w.lawBefore = some 9911` | 사실 | 맞음 | “구 국세기본법(2010. 1. 1. 법률 제9911호로 개정되기 전의 것) 제22조, 제41조 제1항” (m1) |
| 2010두3428-2 | f2 `w.transferDate = 20071115` | 사실 | 맞음 | “2007. 11. 15. 이 사건 사업을 양수한 원고” (s17) |
| 2010두3428-2 | f3 `w.taxKind = .penaltyTax ∨ w.taxKind = .surcharge` | 사실 | 맞음 | “이 사건 가산세 및 가산금과 중가산금에 대하여” (s17) |
| 2010두3428-2 | f4 `w.taxKind = .penaltyTax → w.assessDate = some 20071205` | 사실 | 맞음 | “이 사건 가산세에 대한 부과처분이 이루어진 2007. 12. 5.” (s17) |
| 2010두3428-2 | f5 `w.taxKind = .surcharge → w.dueDate = some 20071231` | 사실 | 맞음 | “이 사건 가산금 및 중가산금은 위 납부고지에서 정한 납부기한인 2007. 12. 31.” (s17) |
| 80누150-3 | f1 `∀ d, w.assessDate = some d → w.transferDate < d` (증명에 안 씀) | 사실 | 맞음 | “이 양도·양수 당시에 있어 양도인에게 부과 된 것도 아니고” (s22) |
| 80누150-3 | a1 `¬ w.taxOfBusiness` | 평가 | 맞음 | “또 양도인의 사업에 관한 것도 아님이 자명한 바이니” (s22) |
| 80누500-1 | f1 `w.taxKind = .officialAssessed` | 사실 | **원문과 다름** | “갑종근로소득세의 원천징수의무자인 위 소외 회사에 부과될 것임이 기록상 분명하고” (s19) |
| 80누500-1 | f2 `∀ d, w.assessDate = some d → w.transferDate < d` | 사실 | 맞음 | “원고가 주식을 양수하고 또 주정배정을 받기 이전에 위 소외 회사에 동 원천세징수 의무가 발생하였거나 부과된 바 없음이 명백하므로” (s19) |
| 80누500-1 | a1 `¬ w.comprehensive` (증명에 안 씀) | 평가 | 맞음 | “동 시행령 제22조(사업장별로 그 사업에 관한 모든 권리의무를 포괄적으로 승계한 자)의 규정취지에 비추어 위와 같은 사정으로써는 원고를 위 소외 회사의 제2차 납세의무자로서의 사업양수인으로 볼 수 없다 할 것이니” (s15) |
| 82누192-2 | f1 `w.transferDate = 19770802` (증명에 안 씀) | 사실 | 원심 문장(수긍) | “원고는 1977.8.2 소외 아성사진공업주식회사로부터 위 회사가 경영하던 경기도 시흥군 소래면 은행리 248의 15소재 감광지 필림등 제조업장의 그 제조업에 제공되는 재산전부에 해당하는 대지 2,283평 본공장 355평 및 부속건물 17평 5홉과 기계시설, 집기 비품일체를 금 82,000,000원에 양수하고” (s16) |
| 82누192-2 | f2 `¬ ∃ d, w.assessDate = some d ∧ d ≤ w.transferDate` (증명에 안 씀) | 사실 | 맞음 | “사업의 양도당시 부과될 수 없으므로 사업양도인에게 이미부과된 세금이 아님이 명백하고” (s19) |
| 82누192-2 | a1 `¬ w.taxOfBusiness` | 평가 | 맞음 | “사업양도인의 사업에 관하여 발생한 것이 아님도 당연한 것이므로” (s19) |
| 82누291-1 | a1 `¬ w.comprehensive` | 평가 | 맞음 | “원고를 소외 회사의 사업에 관한 모든 권리의무를 포괄적으로 승계한 자라고 할 수 없을 것이고” (s12) |
| 82누292-1 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “원고가 소외 회사의 사업 그 자체 또는 그 사업에 관한 모든 권리, 의무를 포괄적으로 승계한 것이 아니고” (s8) |
| 82누553-1 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “포괄적으로 그 사업에 관한 모든 권리의무를 승계한 자에 해당하지 않는다” (s12) |
| 84누296-1 | a1 `¬ w.comprehensive` | 평가 | 맞음 | “원고를 위 소외 회사의 사업에 관한 모든 권리의무를 포괄적으로 승계한 자라 할 수 없을 것이고” (s9) |
| 84누513-1 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “소외 회사의 건설공제조합 출자증권, 토목건축업 이외의 사업에 관한 권리, 이미 발생한 제세공과금, 기성공사에 대한 하자책임 및 그 이외의 일체의 채권, 채무등은 인수하지 아니한 사실” (s8). 평가를 말하는 구절: “사업을 포괄적으로 양수한 사업양수인이라 볼 수 없다고 판단” |
| 84누560-1 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “47종의 공구만을 대금 27,000,000원에 양수하고 기타 사업시설이나 인적ㆍ물적권리 등을 양수한 바 없다는 것이므로” (s13). 평가를 말하는 구절: “규정된 사업의 양수인이라고 볼 수 없는 것으로서” |
| 84누609-1 | f1 `w.transferDate = 19820327` (증명에 안 씀) | 사실 | 원심 문장(수긍) | “원고 회사는 1982.3.27 전기공사 청부업, 전기기구 제조판매업 등을 영위하던 소외 신화전설주식회사로부터 위 소외 회사의 제1종 전기공사업면허(면허번호 제195호)와 그 회사소유의 법정공구 28종을 포함한 47종의 공구일체를 대금 27,000,000원에 양수하였고” (s9) |
| 84누609-1 | a1 `¬ w.comprehensive` | 평가 | 맞음 | “원고와 소외 회사의 양도양수계약과 같이 사업의 포괄적 승계가 아닌 경우” (s15) |
| 84누674-1 | f1 `w.transferDate = 19810804` (증명에 안 씀) | 사실 | 원심 문장(수긍) | “원고는 1981.8.4 소외 주식회사 동양건재상사로부터 그 공장부지와 건물 및 기계설비만을 매수하였지” (s9) |
| 84누674-1 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “그 이외에 위 소외회사의 인적, 물적 권리의무를 포괄적으로 인수한 바는 없는 사실이 인정되므로” (s9) |
| 85누392-1 | f1 `w.transferDate = 19821122` (증명에 안 씀) | 사실 | 원심 문장(수긍) | “원고는 1982.11.22 소외 주식회사 금성제약으로부터 위 회사의 의약품제조허가와 안양공장에 설치된 기계시설등 재산을 금 220,000,000원에 평가하여 양수하고” (s12) |
| 85누392-1 | a1 `¬ Transferee w` | 평가 | 원심 문장(수긍) | “시행령 제22조 소정의 사업양수인에 해당한다고 보기에는 어렵다” (s14) |
| 85누662-1 | a1 `¬ w.comprehensive` | 평가 | 맞음 | “원고를 소외 회사의 사업에 관한 모든 권리의무를 포괄적으로 승계한 자라고 할 수 없을 것이고” (s11) |
| 85누893-1 | a1 `¬ w.comprehensive` | 평가 | 맞음 | “원심이 확정한 바와 같이 원고가 소외 홍진건업주식회사로부터 건설설비면허만을 양수받았을 뿐이고, 그외의 소외 회사의 사업에 관한 권리는 일체 승계하지 아니하였다면” (s14). 평가를 말하는 구절: “제2차 납세의무를 진다고 할 수 없을 것이다” |
| 86누255-1 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “원고가 위 박정재의 사업자체를 포괄적으로 양도받았다기 보다는 그 사업에 사용하던 영업용 재산인 시설물 일체만을 양수하였다고 봄이 상당하므로” (s14) |
| 86누397-1 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “그 이외 문화가스의 사업상 권리의무를 승계하지는 아니하였” (s9). 평가를 말하는 구절: “포괄적으로 그 사업에 관한 모든 권리의무를 승계한 자에 해당하지 않는다고 판단” |
| 86누605-1 | f1 `∀ d, w.assessDate = some d → w.transferDate < d` (증명에 안 씀) | 사실 | 원심 문장(수긍) | “양수당시에 위 소외 회사에 대하여 아직 이 사건 부가가치세가 부과된 바 없으므로” (s14) |
| 86누605-1 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “원고를 소외 회사의 사업시설과 채권, 채무등 일체의 인적, 물적, 권리와 의무를 포괄적으로 양수한 사업양수인으로 보기는 어렵다” (s14) |
| 87누36-2 | f1 `w.noticeDate = 19840510` (증명에 안 씀) | 사실 | 원심 문장(수긍) | “1984.5.10 원고를 소외 문성종합건설주식회사의 제2차 납세의무자로 지정함과 아울러 적법하게 납부고지까지 한 사실” (s10) |
| 87누36-2 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “원고가 소외 문성종합건설회사로부터 건설업면허만을 양수한데 불과하므로” (s21). 평가를 말하는 구절: “위 법조가 정하는 사업양수인으로 볼 수 없다고 판시한 조치” |
| 88누1653-1 | a1 `¬ w.comprehensive` | 평가 | 맞음 | “면허권과 노후차 8대 그리고 여섯명의 인원만으로는 위에서 본 경제적 목적을 달성할 수 있는 인적, 물적 수단의 조직적 경영단위로서 담세력이 있다고 인정되는 정도의 기업체라고 볼 수는 없으니” (s14) |
| 89누6327-1 | a1 `¬ w.comprehensive` | 평가 | 원심 문장(수긍) | “원고는 건설면허만을 양수한 것이지 위 소외회사의 사업을 포괄적으로 양수하였다고 할 수 없으므로” (s15) |
| 90누1892-3 | f1 `w.taxKind = .officialAssessed` | 사실 | 원심 문장(수긍) | “갱정처분에 의하여 증액된 16,836,480원 부분은 위 사업의 양도, 양수 후에 사업양도인에 대하여 부과된 것” (s16) |
| 90누1892-3 | f2 `∀ d, w.assessDate = some d → w.transferDate < d` | 사실 | 원심 문장(수긍) | “위 사업의 양도, 양수 후에 사업양도인에 대하여 부과된 것” (s16) |
| 92누10210-3 | f1 `w.lawBefore = none` (증명에 안 씀) | 사실 | 판결의 침묵에서 옮김 | — |
| 92누10210-3 | f2 `w.taxKind = .officialAssessed` | 사실 | 맞음 | “사업의 양도인(청우연마)에게 부과된 1988년도 제2기분 부가가치세는 1989.2.16.이후에 납부고지된 것임이 분명하므로” (s13) |
| 92누10210-3 | f3 `∃ d, w.assessDate = some d ∧ 19890216 ≤ d` (증명에 안 씀) | 사실 | 맞음 | “1988년도 제2기분 부가가치세는 1989.2.16.이후에 납부고지된 것임이 분명하므로” (s13) |
| 92누10210-3 | f4 `∀ d, w.assessDate = some d → w.transferDate < d` | 사실 | 맞음 | “위 부가가치세는 사업의 양도·양수가 있은 후에 양도인에게 부과된 것이어서” (s13) |

### 컴파일한 코드

46c51f25를 cherry-pick한 상태의 규칙. `T.lean` rc=0(경고: `c80_500_without_f1`의 `f2` 미사용).

```lean
import VerifiedJudgeKr.NTS.SecondaryLiability.Rules
open VJK.NTS.SecondaryLiability

/- 80누500-1: f1(taxKind = officialAssessed)을 뺀다. -/
-- f2와 a1만으로 같은 결론이 선다.
theorem c80_500_without_f1 (w : World)
    (f2 : ∀ d, w.assessDate = some d → w.transferDate < d) (a1 : ¬ w.comprehensive) : ¬ Liable41 w :=
  not_liable41_of_not_comprehensive w a1

-- a1까지 안 쓰면 f2만으로는 서지 않는다(신고납세로 확정된 세액).
def m500 : World := { World.base with
  taxKind := .selfReturned, returnDate := some 19990101, transferDate := 20000101, noticeDate := 20000101
  insufficient := True, comprehensive := True, taxOfBusiness := True }
theorem c80_500_timing_needs_f1 :
    (∀ d, m500.assessDate = some d → m500.transferDate < d) ∧ Liable41 m500 := by
  refine ⟨by simp [m500, World.base], trivial, ⟨⟨trivial, Or.inl ?_⟩, trivial, Or.inr ⟨?_, ?_⟩⟩⟩
  · simp [Decree2019Off, m500, World.base]
  · simp [Post1993, m500, World.base]
  · exact ⟨19990101, rfl, by decide⟩

/- 92누10210-3: f1(lawBefore = none, 판결의 침묵)을 뺀다. 원래 증명 그대로 선다. -/
theorem c92_10210_without_f1 (w : World)
    (f2 : w.taxKind = .officialAssessed)
    (f4 : ∀ d, w.assessDate = some d → w.transferDate < d) : ¬ Liable41 w := by
  apply not_liable41_of_not_timing
  intro h
  rcases h with ⟨_, d, hd, hle⟩ | ⟨_, hfx⟩
  · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (f4 d hd) hle)
  · simp only [FixedBy, f2] at hfx
    obtain ⟨d, hd, hle⟩ := hfx
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (f4 d hd) hle)

/- 85누392-1: ¬ Transferee w 를 원시 술어 ¬ comprehensive 로 바꿔도 선다. 빼면 서지 않는다. -/
theorem c85_392_with_primitive (w : World) (a1 : ¬ w.comprehensive) : ¬ Liable41 w :=
  not_liable41_of_not_comprehensive w a1
def m392 : World := { World.base with
  taxKind := .officialAssessed, assessDate := some 19820101, transferDate := 19821122, noticeDate := 19830101
  insufficient := True, comprehensive := True, taxOfBusiness := True }
theorem c85_392_without_a1 : m392.transferDate = 19821122 ∧ Liable41 m392 := by
  refine ⟨rfl, trivial, ⟨⟨trivial, Or.inl ?_⟩, trivial, Or.inl ⟨?_, ?_⟩⟩⟩
  · simp [Decree2019Off, m392, World.base]
  · simp [Pre1993, m392, World.base]
  · exact ⟨19820101, rfl, by decide⟩

#print axioms c80_500_without_f1
#print axioms c80_500_timing_needs_f1
#print axioms c92_10210_without_f1
#print axioms c85_392_with_primitive
#print axioms c85_392_without_a1
```

## 부록: 반례 코드

46c51f25의 규칙에 대해 컴파일했다. 공리는 `propext`만(`d_no_effect`는 없음).

```lean
import VerifiedJudgeKr.NTS.SecondaryLiability.Cases.C90Nu4235
open VJK.NTS.SecondaryLiability

def a : World := { World.base with
  accrualDate := 20221231, noticeDate := 20230601, primaryDue := 20230401
  role := .unlimitedPartner, formalPartner := True
  holders := [{ rel := .self, bp := 6000 }]
  dominant := True, exercises := True }

theorem a_blocked : ¬ Obligor39 a := not_obligor_of_formal_partner a rfl (show True from trivial)

theorem a_actual : Obligor39 { a with role := .limitedPartner } := by
  have hm : Majority { a with role := .limitedPartner } :=
    majority_of_self _ { rel := .self, bp := 6000 } (by simp [a]) rfl rfl
      (Or.inr ⟨by simp [Y2012, Thr50, a, World.base] , by decide⟩)
  exact .dominant2021 (by simp [Y2021, a, World.base]) ⟨Or.inr (Or.inl rfl), hm⟩ trivial

def b : World := { World.base with role := .other }
theorem b_blocked : ¬ Obligor39 b :=
  not_obligor_of_role b (by decide) (by simp [EligibleRole, b, World.base]) (by simp [b, World.base])

def c : World := { World.base with role := .unlimitedPartner }
theorem c_stands : Obligor39 c := .unlimited rfl (by simp [c, World.base])
theorem registration_alone_insufficient :
    ¬ ∀ w : World, w.role = .unlimitedPartner → Obligor39 w := by
  intro h
  exact not_obligor_of_formal_partner { c with formalPartner := True } rfl trivial (h _ rfl)

theorem d_no_effect (w : World) (h : Obligor39 w) (hr : w.role ≠ .unlimitedPartner) :
    Obligor39 { w with formalPartner := True } := by
  cases h with
  | unlimited h _ => exact absurd h hr
  | pre1993 p q => exact .pre1993 p q
  | largest1994 p q r s => exact .largest1994 p q r s
  | control1994 p q r => exact .control1994 p q r
  | household1994 p q r s => exact .household1994 p q r s
  | officer1994 p q r => exact .officer1994 p q r
  | exercise1999 p q r => exact .exercise1999 p q r
  | control1999 p q r => exact .control1999 p q r
  | family1999 p q r s => exact .family1999 p q r s
  | exercise2012 p q r => exact .exercise2012 p q r
  | dominant2021 p q r => exact .dominant2021 p q r
  | coop2025 p q r => exact .coop2025 p q r
```
