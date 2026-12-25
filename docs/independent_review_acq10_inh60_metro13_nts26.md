# 독립 검토: acq10·inh60·metro13·nts26 (302bec0f..9ac02a23)

2026-12-25, 비교 기준 9ac02a23. 증명 수는 검토 전후 모두 25·42·45·29다. 사람 검토 전이다.

## A. 앞 작업의 변경

| 항목 | 판정 | 근거 |
|---|---|---|
| acq10 `ActualBaseOk`/`Barred`, `DefaultBaseOk`/`Barred` 충돌 제거(제5항 괄호·단순교환) | 고침 | 괄호 문언(법 제2593·3174·4028·4415·4794호 판)과 2013두11680 s25는 맞다. 다만 `DefaultBaseBarred`가 제6항 단서(증서 가액 < 시가표준액이면 시가표준액)를 보지 않아, 그 적법한 과세를 위법으로 증명했다(Lean 재현). 제6항 증서만으로는 서지 않게 했다. 괄호를 제6항 증서에까지 적용하는 것은 아래 "사람이 정할 것". |
| acq10 83누316-1·87누953-1 증명 재작성 | 맞음 | `cause = construction`(83누316 a10: 건축허가·착공·가사용승인)은 인정사실과 맞다. 제외 사유 부정은 취득 원인과 법 버전에서 계산된다. |
| acq10 2007두17373-1 `¬ w.otherObject` | 맞음 | a28이 "취득과 관련된 비용이 아니라는 원고의 주장은 이유 없다"고 판단했고 s10이 수긍했다. 다만 목표의 뒤 연언은 전제를 되풀이할 뿐이다. |
| acq10 87누836-1 `DeedKind`, 부분 범위 1982-01-01~1985-08-25 | 고침 | 제4호의 1982년·1985년 판 문언과 범위는 맞다. 제2호 공정증서(1980년 판부터)에도 `oldDecreeDoc`을 요구한 것은 문언보다 좁아 고쳤다. f7 `deedSubmitted = some false`는 "공사도급계약서는 매매계약서가 아니다"(s17 해석, s19 수긍)에 기대어 애매(유지). |
| inh60 2016두63439-1 `¬ CorpPriceExempt` | 맞음 | 2012-04 판 소득령 제167조 ⑥, 법인령 제89조 ①(종가)과 s9·s22·s25·s26에 맞다. 단서(부정한 방법)와 양수 방향은 어휘에 없다. |
| inh60 2016두43411-1 `¬ reasonableTrade` | 맞음 | s90 원심 판단을 s91이 수긍. |
| inh60 2008두4770-1 `¬ reasonableTrade` | 맞음 | s13 원심 판단을 s14가 수긍. |
| metro13 82누498-1 `¬ Exempt` | 맞음 | s17: 제9702호 시행 전에는 시장업종이 제외 업종이 아니다. |
| metro13 `OutsideHousingUse` 하한(제11399호) | 맞음 | 1984-04-06 판에서 주택건설사업이 제101조 ① 제5호에 들어온다. |
| metro13 97누7899-2 부분 증명 재작성 | 맞음 | 하한은 `decreeBefore = 14447`·취득일 1993-12-28로 채워진다. |
| nts26 2001두9776-1 (`filing`이 허가구역 양도소득세를 뺌) | 맞음 | s8의 원칙(다음 해 6. 1.)과 허가 전 무효의 예외 구조에 맞다. |
| nts26 2007두1415-1 (`optionUnfiled` 삭제, `FilingExcused`) | 맞음 | 무신고 7년은 s29-s30. 을종 한정은 사람 결정. |
| nts26 제2차 납세의무의 `shifted` 제외 | 맞음·고침 | 2006두11750 s19, 2010두13234 s9(성립일부터 5년). 같은 겹침이 `listedPenalty`(10년)에 남아 있어 함께 닫았다. |
| nts26 2013두22109-1 내림(a2 `¬ FraudEvasion` 삭제) | 맞음 | 부정행위는 다툼이 아니었고 전제를 "5년 적용"이라는 결론에서 거꾸로 뽑았다. |
| nts26 `permitValidYear = none`·`optionOn` 전제 추가와 증명 수정 | 맞음 | `whole` 전제와 s31의 행사일. 29건 컴파일. 각 `whole` 전제를 판결문 전체에서 다시 읽지는 않았다. |

## B. 남은 관찰

| 항목 | 판정 | 근거 |
|---|---|---|
| `CostLawful ∧ CostUnlawful` | 고침(일부) | 시행령이 이름을 들어 뺀 비용(`NamedOut`)은 조문이 분명해 두 술어가 `¬ NamedOut`을 요구한다. `otherObject`·`forSale`·`equivOut`과의 동시 성립은 남는다. `¬ CostOut` 전체를 요구하면 내려가는 증명은 **2007두17373-1 하나**다(`CostLawful`을 목표로 한 유일한 증명). `¬ forSale`을 말하는 문장이 없어서다. |
| `NotUsedInTime`의 기산일(metro13) | 고침 | 93누22135 s11: 등기가 지점 설치보다 앞서면 지점설치일부터 센다. 재현: 1991-11-18 등기, 1992-11-25까지 미사용이면 `NotUsedInTime`이 섰다. `GraceStart`를 두었다(구 체계의 지점 설치만). 내려간 증명 없음. |
| `JudgmentOk`의 1984·1985년 화해 판결 | 고침 | "화해·포기 또는 인락에 의한 것은 제외"는 제9702호(1980-01-01) 판부터 제1호 문언이다(1982·1985년 판 확인). 조문으로 끌어낸다. 의제자백은 1991년 전에는 제외 문언이 없어 1980년부터 판결문으로 본다. 1980년 전 판은 1970~1979년 시행령에서 정의를 찾지 못해 판단 전제로 둔다. |
| inh60 `Misapplied ∧ Lawful` | 애매(유지) | 재현됨(`suppApplied := True`인 비상장·환입액 가산). `Lawful`은 본문 요건만 담고 위법 사유는 `Excluded`·`Misapplied`로 따로 두는 설계다. 고치는 쪽: 2011두22280의 법리상 적법일 수 없다. `¬ Misapplied`를 넣어 시험하니 상장·기타 재산 5건은 인정사실로 채워지고, 부분 증명 2건(2005두5574, 94누14896)은 가산·담보 적용이 없었다는 문장이 없어 내려간다. 증명 수는 그대로다. 앞 검토의 "`Lawful` 3건에 부정 전제가 필요"는 상장주식이라 사실에서 채워진다. |

## C. 반대 결론 시험

### 시험한 것
1. 목표가 `¬ P`인 쟁점(및 `¬ HardToAssess`, `HardToAssess`처럼 부정이 곧 반대인 쟁점): 대장의 `consistent`가 전제의 모델을 주므로 같은 전제에서 `P`(또는 그 부정)가 따라 나올 수 없다. 별도 증명은 하지 않았다.
2. 다른 술어가 반대 결론을 내는 41쟁점(acq10 25, metro13, inh60의 `Lawful`·`Misapplied`): 대장 전제를 모두 만족하면서 반대 술어가 거짓인 세계를 쟁점마다 만들어 컴파일했다(41/41). 반대 술어는 아래와 같다.
   - acq10: `ActualBaseOk`↔`ActualBaseBarred`, `ShareholderOk`·`StdYearOk`·`InstallmentOk`↔각 `Barred`, `ActualBarredOn`→`ActualBaseOk`, `DefaultKeptOn`→`DefaultBaseBarred`, `CostUnlawful`·`CostBarredOn`→`CostLawful`, `CostGrounded`·`CostLawful`→`CostUnlawful`. `CostGrounded`·`CostLawful` 쟁점은 `costBeforeAcq = some true`를 더한 세계를 썼다(최소 모델은 이 값이 없어 `¬ CostIn`이 선다).
   - metro13: `Heavy`→`Excepted`, `ExemptUse`→`Recaptured ∨ OutsideHousingUse`.
   - inh60: `Lawful`→`Excluded ∨ Misapplied ∨ CorpPriceExempt`, `Misapplied`→`Lawful`.
3. 함께 설 수 없는 쌍(어떤 세계에서도): `ActualBaseOk`/`Barred`, `DefaultBaseOk`/`Barred`, `StdYearOk`/`Barred`, `ShareholderOk`/`Barred`, `InstallmentOk`/`Barred`, `Expired`/`Within`. nts26은 기산일·기간의 유일성(`startsOn_unique`, `period_unique`, `not_expired_and_within`, `Rules.lean`)으로 29쟁점 전부를 덮는다. `period_unique`를 증명하다 `listedPenalty`/`secondary` 겹침 하나를 찾아 고쳤다.

### 결과: 함께 설 수 있는 갈래(증인 컴파일)
- acq10 `CostLawful ∧ CostUnlawful`(`paidAsPrice`와 `forSale`).
- inh60 `Lawful ∧ CorpPriceExempt`(상장주식·법인 상대·종가 대가), `Lawful ∧ Misapplied`.
- metro13 `Heavy ∧ Excepted`(2012두13511의 모델에 `inComplex`를 더함). `Heavy`는 본문 요건만이라는 설계다.
- nts26 `Expired ∧ RulingSpecial`은 특례가 기간 만료를 이기는 구조라 설계상 가능하다(증인은 만들지 않았다).

### 시험하지 않은 것
- 대장 전제에 임의의 사실을 더해 반대 결론이 서는지의 쟁점별 전수 탐색. 위 증인은 규칙 갈래 차원의 것이다.
- 요건 하나짜리 약한 목표(`ActualBarredOn`, `DefaultKeptOn`, `CostGrounded`, `CostBarredOn`)는 다른 사유·근거로 반대 결론이 날 수 있다(설계).
- 대장의 인용·분류를 141건 전부 다시 읽지 않았다. 원문 대조는 A에 적은 쟁점에 한했다.

## 사람이 정할 것

상태를 바꾸지 않았다.

| 쟁점 | 세는 쪽 | 세지 않는 쪽 |
|---|---|---|
| inh60 2011두22280-1 (`Misapplied`, 전제는 인정사실뿐) | 판결이 위법 사유로 든 것(환입액 가산)을 그대로 증명한다 | 다툼(가산 허용 여부)의 답이 `Misapplied` 정의에 있고, `Lawful`의 부정을 함의하지 않는다 |
| nts26 2007두1415-1 (을종 한정) | s23이 을종으로 인정했고 구 소득세법 제73조 제3항이 을종의 확정신고 생략을 막는다 | s29는 "종업원 등"이라고만 해 소득 구분을 붙이지 않는다 |
| nts26 2009두19984-1 | s13이 기산일을 직접 판단한다 | 다툼(어느 과세기간에 귀속하는가)이 `StartsOn w 20070126` 전제 하나에 들어 있다 |
| metro13 2005두166-1 (약한 목표 `ExemptUse`) | 두 판단 모두 s9의 법원 판단이다 | 목표가 두 판단 전제의 연접이라 규칙이 확인하는 것이 없다 |
| inh60 95누5301-6 (미증명) | 과세관청이 법 제9조 제4항을 적용했다(s37) | 순자산가액 산정에 적용했고 주식 담보가 없었다는 사실 문장이 없다 |
| acq10: 1989~1995년 증서(제6항)에 제5항 괄호(무상취득·교환 제외)가 미치는가(이번에 발견) | 무상취득에는 취득가격이 없고, 단순교환은 사실상의 가격을 확인할 수 없다(2013두11680) | 괄호는 제5항에만 있고 제6항 문언에는 없다. 1989~1991년 교환의 검인계약서는 문언상 제6항에 든다. 해당 증명은 없다 |
