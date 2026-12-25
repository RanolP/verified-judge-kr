# 독립 검토: cit52 비상장주식 감정가액 규칙, prop107·defamation 증명

검토자는 대상 변경(`7bccabcc`, `af523495`)을 만든 에이전트가 아니다. 비교 기준은 `af523495`. 사람 검토는 아니다.

## 결과

- 결론이 바뀐 쟁점: 없음. 내린 증명: 없음.
- 증명 수(전 → 후): cit52 80 → 80, prop107 13 → 13, defamation 9 → 9.
- 비상장주식 감정가액 규칙: **동작은 유지, 근거 설명은 틀렸다.** 1999년 전에도 시행규칙 제16조의2 단서라는 비상장주식 특칙이 있었다. 규칙 주석을 고쳤고, 단서가 감정가액까지 배제하는지는 사람이 정할 일로 남긴다.
- 고친 것: `CIT52/Rules.lean` 주석, defamation 대장의 잘린 인용 2곳(2016도21547-1 a1, 2010도7497-1 f1)과 그 생성 파일, 세 영역의 `ledger_gaps.txt`.
- 앞 점검 문서(`docs/contested_exceptions_cit52.md`)는 이 작업의 수정 범위 밖이라 고치지 않았다. 그 문서의 "법령" 항목(제15970호 전에는 감정가액을 빼는 문구가 없다)은 아래 1-1로 바로잡아 읽어야 한다.

## 후속 (시행일·부칙 대조 뒤)

아래 본문의 숫자는 후속 작업 전 것이다. 바뀐 것은 이렇다.

- 증명 수: cit52 80 → 78, prop107 13, defamation 9. 2002두7005-1·-2는 대법원 판결문에 거래일이 없어 부분 증명으로 내렸다(`docs/statute_version_cit52_prop107_defamation.md`).
- 1-3의 `Denied` 시험을 다시 돌렸다: `total 30 fail 30`. 내려가는 쟁점은 1-3 목록에서 2002두7005-1·-2를 뺀 30건이다. 2013두12645-2의 `blocked`는 그대로 axiom 없이 exit 0.
- 규칙에 날짜 조건이 생겨 prop107 시험 코드의 `f15675`·`both1022`·`bothUser` 세 줄에 날짜 증명을 더했다. 결론은 같다. defamation 시험 코드는 그대로 exit 0.
- `docs/contested_exceptions_cit52.md`의 감정가액 법령 설명은 바로잡았다.

## 1부. cit52

### 1-1. `AppraisalAllowed`의 `.unlistedShare => OldDecree w`

| 주장 | 판정 |
|---|---|
| 감정가액 배제가 1998. 12. 31. 전부개정 시행령(제15970호) 제89조 제2항 제1호 단서에 처음 **시행령으로** 들어왔다 | 맞음 |
| 부칙 제4조 제1항: 제87조~제89조는 시행 후 최초 거래분부터 | 맞음 |
| 그 전 시행령(1987. 12. 31.~1998. 12. 31. 판)에 비상장주식 감정가액 배제가 없다 | 맞음. "감정" 검색에 시가 산정 방법 조문이 없다 |
| 그 전에는 배제하는 규정이 없었다(시행규칙·상속세법 준용 포함) | **틀림.** 아래 |

시행규칙 제16조의2(시가)는 1986. 3. 31. 전 판부터 1998. 8. 22. 판까지 영 제46조(부당행위계산)에 적용됐다(legalize-kr `kr/법인세법/시행규칙.md`). 본문은 시가가 불분명하면 감정가액, 감정가액이 없으면 상속세법 평가 규정 준용액에 의하게 한다. 단서는 **비상장주식은 상속세법(시행령 제5조, 1997년부터는 법 제63조) 준용 평가액에 의한다**고 정한다. 단서가 본문 전체의 예외라면 비상장주식은 감정가액 단계를 건너뛴다. 준용 범위(제5조 제2항~제6항)에 이미 비상장주식 항이 들어 있어, 단서를 둘째 단계만의 설명으로 읽으면 단서가 할 일이 없다. 1999. 5. 24. 전부개정 시행규칙에서 이 조문은 없어졌다.

대법원은 97누195(이유 1. 첫 문단)와 95누5301(이유 2. 나.)에서 이 단서를 적용했다. 다만 95누5301은 "감정가격에 관한 자료도 제출되어 있지 아니함"을 **시가가 불분명하다고 보는 단계**의 사정으로 든 뒤 단서를 적용한다. 감정가액이 있으면 시가가 불분명하지 않을 수 있다는 읽기가 가능하고, 지금 규칙의 동작은 이 읽기에 맞다.

상속세법 준용 경로: 1996년 전 상속세법·시행령은 legalize-kr `kr/`에 없어 **확인 못 함**(`kr/상속세및증여세법`의 이력은 1996. 12. 30. 전부개정부터). 단서의 감정가액 배제 여부를 직접 판단한 판결은 확인 못 함(웹 검색 1회, 판례 저장소 전문 검색은 하지 않음).

### 1-2. 영향받은 쟁점

| 쟁점 | 원문 확인 | 판정 |
|---|---|---|
| 2004두6211-2 | 대법원 판결의 해당 문단과 대장 | **유지.** 양도일 1999. 7. 13.(f5)은 부칙 제4조 제1항의 새 영 거래라 감정가액 생성자가 막힌다. 추가된 증명 줄은 그 사실을 쓴 것뿐이다 |
| 2006두8648-2(부분) | 같음 | **유지(부분).** 양도일 1999. 6. 5., `decreeBefore = 17457`. 새 영이고, 대법원도 보충적 평가를 옳다고 했다 |
| 97누195-1 | 대법원 판결 전체 | **유지·표시.** `Market w 1412`(a2)는 원심의 시가 판단이고 대법원이 다음 문단에서 "원심의 위와 같은 사실인정과 판단은 정당"하다고 받았다. 결론(저가양도 아님)이 아니라 시가 요건의 판단이다. 당사자가 다툰 요건을 법원 판단으로 채운 것이다. 이 판결은 단서를 직접 인용하므로, 단서를 규칙에 옮기면 a2 없이 보충적 평가에서 나온다. 거래는 1991년이라 단서가 적용된다 |
| 95누5301-2 `appraisals = []` | 대법원 판결 전체 | **유지.** `appraisals`의 정의는 "사실심이 채택한 감정가액"이다. "원심 변론종결까지 감정가격 자료가 제출되지 않았음이 분명"하면 사실심이 채택한 감정가액은 없다. "증거가 없다"를 반대 사실(감정가액이 존재하지 않는다)로 바꾼 것이 아니라 필드 뜻 그대로다. findings·assessments 어느 칸이든 증명 내용은 같다 |
| 2017두63887-1 | 대법원 판결의 해당 문단과 대장 | **유지·애매.** a1의 인용은 대장의 결론 인용과 같은 문장·같은 절이다. 다만 명제(`¬¬rational`)는 결론보다 낮은 요건이고, 같은 모양이 "볼 수 없다" 32건에 있어 이 한 건만 내리지 않았다. 마지막 문단의 원심 배척 문장("경제적 합리성을 무시한 비정상적인 우회행위 … 잘못된 전제")도 같은 방향의 근거다. 실제 주된 논거인 법정기부금 해당은 규칙에 없다. 앞 작업의 근거 문장 교체는 틀리지 않았으나, 결론 절을 받는 모양이 됐다 |

### 1-3. `Denied`에 단서의 부정을 넣으면

임시 사본에서 `Denied w ∧ ¬ Excepted w`를 요구했다. 증명된 `Denied` 판결 파일마다 아래 정리를 덧붙여 컴파일했다(대장의 전제 `hf.*`를 모두 `simp`에 넣는다).

```lean
theorem strict (w : World) (hf : Findings w) (ha : Assessments w) : Denied w ∧ ¬ Excepted w := by
  refine ⟨holding w hf ha, ?_⟩
  simp [Excepted, hf.f1, …]
```

```
total 32 fail 32
```

**내려가는 쟁점 32건**(증명된 `Denied` 전부): 2000구4667-1, 2000구4667-2, 2001구419-1, 2001두7268-1, 2001두7268-2, 2002두11479-2, 2002두7005-1, 2002두7005-2, 2004누2804-1, 2004두5904-1, 2004두6211-2, 2006두11224-1, 2006두125-1, 2006두15530-2, 2006두19037-2, 2007두14978-1, 2007두4049-2, 2007두5363-1, 2008두8994-1, 2008두9577-1-가, 2016두39573-1, 2016두54213-1, 2017두44084-1, 2019두38472-1, 2019두38472-2, 89누4772-1, 91누87-1, 92누114-1, 92누6211-1, 92누9012-1, 95누18697-1, 97누19229-1.

실패가 전술 탓이 아닌 이유: `Rules.lean`에서 `nonprofit`·`ownPurpose`를 쓰는 곳은 `Excepted`뿐이고, 32개 파일의 전제는 두 필드를 말하지 않는다. 그래서 두 필드를 참으로 놓은 세계가 전제를 모두 만족하면서 `Excepted`다. 단서 가운데 비영리 부분만 넣어도 32건 모두 같다. `¬ Denied` 증명은 조건이 늘어도 결론이 약해지지 않는다(증명 문구의 `intro` 모양은 고쳐야 한다). 당사자 표시에서 `nonprofit = false`를 받을 수 있게 하면 몇 건이 되살아나는지는 세지 않았다.

**2013두12645-2의 반대 결론은 막힌다.**

```lean
theorem blocked (w : World) (hf : Findings w) (ha : Assessments w) : ¬ (Denied w ∧ ¬ Excepted w) :=
  fun h => h.2 (holding w hf ha)
```

```
'VJK.CIT52.Cases.C2013Du12645.I2.blocked' does not depend on any axioms   (exit=0)
```

### 1-4. "볼 수 없다·단정하기 어렵다" 32건 중 8건

다시 판정하지 않았다. 인용 구절이 결론(부인대상 해당 여부)까지 말하는지, 요건(합리성) 절인지만 가렸다. 근거는 대장의 문장(판결문 문장 그대로)이다. 2015두56458만 대법원의 수긍 문단을 원문에서 더 확인했다.

| 쟁점 | 인용 구절의 모양 | 가름 |
|---|---|---|
| 2000두5494-2 | "… 부당행위계산에 해당한다고 볼 수도 없으므로" | 결론 문장 자체 |
| 2006두19013-3 | "… 비정상적인 거래로서 부당행위계산부인의 대상이라고 단정하기 어렵다" | 결론 문장 자체 |
| 2021두30679-2 | "… 부당행위계산 부인의 대상에 해당하지 않는다는 취지로 판단" | 결론 문장 자체 |
| 2004두3724-2 | "… 경제적 합리성이 결여된 것이라고 보기 어려우므로" | 요건 판단(결론과 같은 문장의 이유절) |
| 2007두26711-2-① | "… 비정상적인 거래라고 단정할 수 없으며" | 요건 판단 |
| 2015두56458-1 | "… 경제적 합리성이 없는 비정상적인 것이라고 볼 수 없으므로"(원심 판단, 대법원이 수긍) | 요건 판단 |
| 91누8555-1 | "합리성을 벗어난 것은 아니라 할 것이므로" | 요건 판단 |
| 99두10131-2 | "… 경제적 합리성이 결여된 비정상적인 것이라고 할 수 없고" | 요건 판단 |

## 2부. prop107·defamation

증명 수는 대장에서 다시 셌다: prop107 13건(판결 12건), defamation 9건(판결 9건). **아래 21개 판결의 대법원 판결 원문 파일을 모두 처음부터 끝까지 읽었다.** 22개 쟁점의 대장에 하급심 파일은 없다. 부분 증명은 보지 못했다.

(가) 전제가 구절만큼만 말하는가 (나) 결론을 전제로 받지 않았는가 (다) 다툰 예외·항변이 규칙·목표에 있는가 (라) 당시 법령.

### prop107

| 쟁점 | 원문 전체 | 판정 |
|---|---|---|
| 2004두8767-1 | 예 | 유지. (가)(나) 맞음. (다) 신탁 특칙 적용 여부는 `trustRegistered`에 있고 실질과세 항변은 법원이 배척. 법원은 과세대장 소유자 갈래, 증명은 사실상 소유 갈래로 간다(대장 note). (라) 2001년 구 제182조 ①·⑤ |
| 2004두8767-2 | 예 | 유지·표시. 원시취득(s12)은 상고 주장을 배척하며 든 원심 인정. (다) 경정등기 소급효 항변은 "과세기준일에 미등기"라는 법원 판단 안에서 정해지고 규칙에는 없다. (라) 맞음 |
| 2010두26223-1 | 예 | 유지. 과세기준일 범위는 조문 개정 표기와 처분일에서 온다. (다) 수익자 귀속 특약 항변은 `TrusterLiable`이 특약을 묻지 않는 것으로 반영. (라) 구 제183조 ② 5호 |
| 2012두26852-1 | 예 | 유지·표시. `titleRegistered`(f4)의 구절은 대표조합 명의 등기이고 원고는 승계 조합이다. 승계는 다툼이 없고 어휘에 없다. (다) 위탁자(조합원)가 사실상 소유자라는 원심·원고 쪽 논리는 신탁 수탁자 갈래가 배척. (라) 2005년 구 제183조 |
| 2013두15675-1 | 예 | 유지. `limitedPurpose`는 "건축 인·허가 업무 진행을 위한 토지사용승인"과 원심의 판단(착공 승낙 아님)에 맞는다. (나) 결론이 아니라 승낙 범위다. (다) 다툼인 사용권 부여 여부가 그 값에 있다. (라) 구 제183조 ② 4호 |
| 2022두67630-2 | 예 | 유지·표시. 원고 6·7은 상고이유를 적지 않아 결론 인용이 원심 문장이다. (가) 등기 사실 그대로. (라) 2021년 지방세법 제107조 |
| 2023두37315-1 | 예 | 유지·표시. a1(`¬ publicFacility`)은 수긍된 원심 판단. (다) 국가 귀속 항변은 `publicFacility` 예외로, "국가 관여" 항변은 법원이 배척. 갈래가 이 판결의 법리 문장에서 온 점은 rules_notes에 이미 있다. (라) 제107조 ① |
| 87누878-1 | 예 | 유지·표시. 대장 최초 등재일(f2)은 "등재된 것으로 보인다"라는 추정형 문장이다. "자료가 없다"를 반대 사실로 바꾼 것은 아니다. (다) 준공 여부 항변은 법원이 따질 필요 없다고 했고 규칙도 묻지 않는다. (라) 1986년 구 제182조 |
| 93누1022-1 | 예 | 유지·표시. (나) `¬ ActualOwner`는 시행자 관계에 갈래를 두지 않은 데서 나와 법리가 곧 답이다(rules_notes에 기록). (다) 환지예정지 지정 주장은 법원이 가정해도 같다고 했다. 반대의견은 모형에 없다. (라) 1991년, 1997년 시행자 특칙 전 |
| 93누22043-1 | 예 | 유지·표시. a1의 구절은 "1990년도 과세기준일" 문장이고 과세기준일은 원심 소개의 1991. 5. 1.이다(ledger_gaps에 있음). (다) 입주·임대·취득세 납부 항변은 법원이 배척, 규칙은 잔금 완납만 본다. (라) 시행령 제73조 ① 단서 |
| 97누4203-1 | 예 | 유지. (다) 향교가 사실상 지배한다는 원심 판단은 파기됐고 규칙은 재단 귀속 법리를 쓴다. (라) 종합토지세 제234조의9 |
| 98두11458-2 | 예 | 유지. (다) 사해행위취소·말소 확정 항변이 `purchasedThenRevoked`와 법리에 있다. (라) 1997년 구 제182조 ① |
| 98두14549-2 | 예 | 유지. 사용허가일은 "원심이 확정한 바와 같이 … 받았다면" 문장의 사실. (다) 감면·비영리 주장은 납세의무자 쟁점이 아니다. (라) 시행령 제73조 ⑩ 단서 |

### defamation

| 쟁점 | 원문 전체 | 판정 |
|---|---|---|
| 2000도3045-1 | 예 | 유지·표시. 다툼 전부가 `¬ reportExpected` 판단 하나와 제보 상대 사실. a1은 "특별한 사정" 절이고 결론 절이 아니다. (라) 형법 제309조 |
| 2004도2880-1 | 예 | 유지. 귀엣말 사실과 법리만으로 나온다. (다) 피해자가 스스로 전파했다는 사정은 결론에 영향이 없다는 법리를 규칙이 담는다. (라) 제307조 |
| 2006도4407-1 | 예 | 유지·표시. 공연성 다툼이 `¬ spreadLikely` 하나(수긍된 원심 판단). (라) 제307조 |
| 2010도7497-1 | 예 | **고침(상태 유지)·애매.** f1 인용이 "…어머니인"에서 끊겨 인원을 말하지 않아 "… 공소외 5가 있었을 뿐인데"까지로 고쳤다. a1은 "발언을 한 것이라면"이라는 가정 아래의 판단이다. 발언이 없으면 죄가 더욱 성립하지 않아 무죄 결론에는 지장이 없으나 영역의 받는 기준 4와 어긋날 수 있다. 녹취록·범의의 파기 사유는 증명에 쓰지 않았다 |
| 2014도15290-1 | 예 | 유지. 피해자가 지방자치단체라는 사실과 법리. (다) 다른 조각 주장은 필요 없다. (라) 형법 제311조, 정보통신망법 제70조 |
| 2016도21547-1 | 예 | **고침(상태 유지)·표시.** a1 인용 "전파가능성이 있었다거나"는 부정이 없어 전제(`¬ spreadLikely`)를 말하지 않았다. 같은 문장의 "… 있었다고 보기 어렵다"까지로 고쳤다. (라) 제307조 |
| 99도3048-1 | 예 | 유지·표시. 다툼 전부가 `¬ circulable` 하나(법리의 하위 표지). 인용 문장은 결론 문장이나 구절은 출판물 요건이다. (라) 제309조 |
| 99도4579-1 | 예 | 유지·표시. 공연성 다툼이 `¬ spreadLikely` 하나(이 법원 판단). (라) 제307조 |
| 99도5622-1 | 예 | 유지. 기자 전화인터뷰·미보도 사실과 법리만. (다) 검사의 전파가능성 주장은 미보도 법리로 막힌다. (라) 제307조·제308조 |

### 법령 대조의 범위

지방세법 제182조(1984·1993년 판), 제183조(2005년 판), 시행령 제73조 ①·⑩(1996년 판)을 legalize-kr에서 이번에 읽었다. 그 밖의 조문 판본은 `docs/prop107/rules_notes.md`의 앞선 확인을 따랐고 다시 열지 않았다. 형법 제307~311조와 정보통신망법의 판본도 `docs/defamation/rules_notes.md`의 기록을 따랐고 다시 열지 않았다.

## 반대 결론 시험 (prop107·defamation)

A는 판결 파일의 `model`(전제를 만족하는 세계)에서 다툰 사실·판단을 뒤집거나 사정을 더한 것이다. 전제를 모두 둔 채 목표의 부정은 나올 수 없다(각 파일이 모순 없음과 목표를 함께 증명한다). B는 법원이라면 함께 설 수 없는 결론이 같은 세계에서 증명되는지다.

A에서 모두 결론이 뒤집히거나(다툰 요건에 결론이 실제로 걸려 있다), 법리상 뒤집히면 안 되는 것(2004도2880)은 막혔다. 93누1022(시행일 뒤)와 87누878(그 전 등재)은 부정 목표가 약해 다른 갈래로 `Liable`이 선다.

B에서 찾은 빈틈. 모두 증명된 쟁점의 전제로는 닿지 않아 규칙은 고치지 않았고 `ledger_gaps.txt`에 적었다.

- `both1022`, `bothUser`: 사용자 갈래가 사실상 소유자 판단과 배타적이지 않다.
- `bothLedger`: 잔금 완납과 "대장 등재자 권리 변동 없음"을 함께 넣을 수 있다.
- `bothDead`: 사망자에 대한 진실한 사실 적시에 `G307Fact`가 선다(앞 작업자가 이미 적은 것).
- `subjectPrint`는 2020도5813 법리(제309조는 공연성 불요)를 따른 설계의 결과다.

### prop107

```lean
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C2004Du8767
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C2010Du26223
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C2012Du26852
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C2013Du15675
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C2022Du67630
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C2023Du37315
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C87Nu878
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C93Nu1022
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C93Nu22043
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C97Nu4203
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C98Du11458
import VerifiedJudgeKr.LocalTax.PropertyTaxpayer.Cases.C98Du14549
open VJK.LocalTax.PropertyTaxpayer VJK.LocalTax.PropertyTaxpayer.Cases

/-- 8갈래 가운데 `Liable`이 아님을 한 번에 푼다. -/
macro "not_liable" : tactic => `(tactic|
  (rintro (⟨_, o⟩ | h | h | h | h | h | h | h)
   · cases o <;> simp_all [World.base] <;> (subst_vars; omega)
   all_goals simp [LedgerTaxable, TrusterLiable, TrusteeLiable, InstallmentBuyerLiable, OperatorLiable, UserLiable,
     UnionTrusteeLiable, TrusterPeriod, TrusteePeriod, World.base, *] at h))

-- A. 판결별: 다툰 사실·판단을 뒤집으면 결론이 뒤집히는가
theorem f8767_1 : ¬ Liable { C2004Du8767.I1.model with trustRegistered := some true } := by
  simp only [C2004Du8767.I1.model]; not_liable
theorem f8767_2 : ¬ Liable { C2004Du8767.I2.model with trustRegistered := some true } := by
  simp only [C2004Du8767.I2.model]; not_liable
theorem f26223 : ¬ Liable { C2010Du26223.I1.model with trustRegistered := some false } := by
  simp only [C2010Du26223.I1.model]; not_liable
theorem f26852 : ¬ Liable { C2012Du26852.I1.model with trustRegistered := some true } := by
  simp only [C2012Du26852.I1.model]; not_liable
theorem f15675 : Liable { C2013Du15675.I1.model with useGrant := some .independent, useFree := some true } :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl, by decide⟩))))
theorem f67630 : ¬ Liable { C2022Du67630.I2.model with holding := none } := by
  simp only [C2022Du67630.I2.model]; not_liable
theorem f37315 : ¬ Liable { C2023Du37315.I1.model with publicFacility := True } := by
  simp only [C2023Du37315.I1.model]; not_liable
theorem f878 : Liable { C87Nu878.I1.model with ledgerFirstEntry := some 19860401, holding := some .builtAsOwner } :=
  Or.inl ⟨Or.inr ⟨19860401, rfl, by decide⟩, .built rfl⟩
theorem f1022 : Liable { C93Nu1022.I1.model with taxDate := 19980601 } :=
  Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, by decide⟩)))))
theorem f22043 : ¬ Liable { C93Nu22043.I1.model with buyerPaidInFull := True } := by
  simp only [C93Nu22043.I1.model]; not_liable
theorem f4203 : ¬ Liable { C97Nu4203.I1.model with holding := none } := by
  simp only [C97Nu4203.I1.model]; not_liable
theorem f11458 : ¬ Liable { C98Du11458.I2.model with holding := none } := by
  simp only [C98Du11458.I2.model]; not_liable
theorem f14549 : ¬ Liable { C98Du14549.I2.model with usePermitDate := some 19960701 } := by
  simp only [C98Du14549.I2.model]
  rintro (⟨_, o⟩ | h | h | h | h | h | h | h)
  · cases o with
    | reclaimed _ d hp hd => cases hp; exact absurd hd (by decide)
    | _ => simp_all [World.base]
  all_goals simp [LedgerTaxable, TrusterLiable, TrusteeLiable, InstallmentBuyerLiable, OperatorLiable, UserLiable,
    UnionTrusteeLiable, World.base] at h

-- B. 규칙 사이: 법원이라면 함께 설 수 없는 두 결론이 함께 증명되는가
/-- 93누1022-2: 법원은 시행자가 "사용자"도 아니라고 했다. 분쟁·행방불명이라는 값만 넣으면 부정 목표와 `Liable`이 함께 선다. -/
theorem both1022 : let w := { C93Nu1022.I1.model with ownerUnascertainable := some true, uses := some true }
    ¬ ActualOwner w ∧ Liable w :=
  ⟨not_owner_of_reservedLandOperator _ rfl, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, by decide, Or.inl (by decide)⟩))))))⟩
/-- 사실상 소유자가 있는데 "확인할 수 없어" 사용자 과세: 같은 세계에서 둘 다 성립한다. -/
def wUser : World :=
  { World.base with
    taxDate := 20000601, holding := some .purchasedRegistered, ownerUnascertainable := some true, uses := some true }
theorem bothUser : ActualOwner wUser ∧ UserLiable wUser := ⟨.purchased rfl, rfl, rfl, by decide, Or.inl (by decide)⟩
/-- 93누22043의 반대 사정(잔금 완납 = 권리 변동)에 `ledgerRightsChanged := false`를 함께 넣으면, 사실상 소유자가 아닌
분양자가 대장 소유자 갈래로 납세의무자가 된다. 두 필드를 잇는 규칙이 없다. -/
def wLedger : World :=
  { World.base with
    taxDate := 19910501, kind := some .structure_, holding := some .seller, buyerPaidInFull := True,
    inLedger := some true, ledgerRightsChanged := some false, trustRegistered := some false,
    ledgerFirstEntry := some 19900101 }
theorem bothLedger : ¬ ActualOwner wLedger ∧ Liable wLedger :=
  ⟨fun o => by cases o <;> simp_all [wLedger, World.base],
    Or.inr (Or.inl ⟨by decide, rfl, rfl, Or.inl rfl, ⟨_, rfl, by decide⟩, Or.inr rfl⟩)⟩

#print axioms f8767_1
#print axioms f15675
#print axioms both1022
#print axioms bothLedger
```

```
$ lake env lean <임시 폴더>/OppProp.lean
'f8767_1' depends on axioms: [propext, Quot.sound]
'f15675' does not depend on any axioms
'both1022' depends on axioms: [propext]
'bothLedger' depends on axioms: [propext]
exit=0
```

### defamation

```lean
import VerifiedJudgeKr.Crim.Defamation.Cases.C2000Do3045
import VerifiedJudgeKr.Crim.Defamation.Cases.C2004Do2880
import VerifiedJudgeKr.Crim.Defamation.Cases.C2006Do4407
import VerifiedJudgeKr.Crim.Defamation.Cases.C2010Do7497
import VerifiedJudgeKr.Crim.Defamation.Cases.C2014Do15290
import VerifiedJudgeKr.Crim.Defamation.Cases.C2016Do21547
import VerifiedJudgeKr.Crim.Defamation.Cases.C99Do3048
import VerifiedJudgeKr.Crim.Defamation.Cases.C99Do4579
import VerifiedJudgeKr.Crim.Defamation.Cases.C99Do5622
open VJK.Crim.DefamationLedger VJK.Crim.DefamationLedger.Cases

/-- 판결이 다루지 않은 유죄 요건을 모두 채운다(허위 사실, 위법성 조각 없음, 비방 목적). -/
def full (w : World) : World :=
  { w with
    identified := True, factStated := True, defames := True, intent := True, falsityProven := True,
    mainPartTrue := False, knewFalse := True, publicInterest := False, slanderPurpose := True,
    insulting := True, socialNormOk := False }

macro "conj" : tactic => `(tactic|
  simp [full, G307Fact, G307False, G308, G309Fact, G309False, G311, Base, Core, Public, Eligible, False_, Justified,
    Aim, PressMedium, PressLink, UnpublishedInterview, World.base])

-- A. 판결별: 다툰 사실·판단을 뒤집으면 반대 결론이 나오는가
theorem f3045 : G309False (full { C2000Do3045.I1.model with medium := some .newspaper, reportExpected := True }) := by
  simp only [C2000Do3045.I1.model]; conj
/-- 귀엣말: 전파가능성을 참으로 놓고 다른 요건을 다 채워도 막힌다. -/
theorem f2880 : ¬ G307Fact (full { C2004Do2880.I1.model with spreadLikely := True }) ∧
    ¬ G307False (full { C2004Do2880.I1.model with spreadLikely := True }) := by
  simp only [C2004Do2880.I1.model]; conj
theorem f4407 : G307False (full { C2006Do4407.I1.model with spreadLikely := True }) := by
  simp only [C2006Do4407.I1.model]; conj
theorem f7497 : G307False (full { C2010Do7497.I1.model with spreadLikely := True }) := by
  simp only [C2010Do7497.I1.model]; conj
theorem f15290 : G311 (full { C2014Do15290.I1.model with victim := some .person, reach := some .public }) := by
  simp only [C2014Do15290.I1.model]; conj
theorem f21547 : G307False (full { C2016Do21547.I1.model with spreadLikely := True }) := by
  simp only [C2016Do21547.I1.model]; conj
theorem f3048 : G309Fact (full { C99Do3048.I1.model with circulable := True }) := by
  simp only [C99Do3048.I1.model]; conj
theorem f4579 : G307False (full { C99Do4579.I1.model with spreadLikely := True }) := by
  simp only [C99Do4579.I1.model]; conj
theorem f5622 : G307False (full { C99Do5622.I1.model with notReported := False, spreadLikely := True }) := by
  simp only [C99Do5622.I1.model]; conj

-- B. 규칙 사이
/-- 사망자에 대한 진실한 사실 적시: 제308조는 허위만 벌하는데 `G307Fact`가 선다. -/
def wDead : World :=
  { full World.base with
    reach := some .public, victim := some .deceased, falsityProven := False, mainPartTrue := True, knewFalse := False }
theorem bothDead : G307Fact wDead ∧ ¬ G308 wDead := by
  unfold wDead; conj
/-- 제309조에는 공연성이 없어(2020도5813), 본인에게만 건넨 유통 가능한 인쇄물도 성립한다. 제307조는 막힌다. -/
def wSubject : World :=
  { full World.base with reach := some .subjectOnly, medium := some .printed, circulable := True, victim := some .person }
theorem subjectPrint : G309False wSubject ∧ ¬ G307False wSubject := by
  unfold wSubject; conj

#print axioms f2880
#print axioms f4407
#print axioms bothDead
#print axioms subjectPrint
```

```
$ lake env lean <임시 폴더>/OppDef.lean
'f2880' depends on axioms: [propext]
'f4407' depends on axioms: [propext]
'bothDead' depends on axioms: [propext]
'subjectPrint' depends on axioms: [propext]
exit=0
```
