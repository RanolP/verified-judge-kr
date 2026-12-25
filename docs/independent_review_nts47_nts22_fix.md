# 독립 검토: nts47·nts22 기간 규칙 고침 (`25f183a7`까지)

2026-12-25. `25f183a7d59b9954228a464e92fe2bd4e61b24c0` 자체는 기록만 적은 문서 커밋이고, 고침은 그 조상
`7857bc71`(nts47)과 `29a3063e`(nts22)에 있다. 두 커밋의 diff를 조문(LEGALIZE_KR)과 판결 원문(PRECEDENT_KR)으로 봤다.
`docs/independent_review_nts47_nts22_deadlines.md`의 "고친 결과"는 근거로 쓰지 않았다. 규칙·대장·Lean은 바꾸지 않았다.
이 브랜치에 병합하지 않고 `git show`로 읽었다. 사람 검토 전이다.

| 항목 | 판정 |
|---|---|
| A. 2010두12347-2 해제일 20051006 | **틀림** |
| B. `giftDeadline` 말일 처리(`lastDay`) | 맞음(공휴일 순연은 원래 없음) |
| C. `AppealOpen`의 1998-11-02 전 60일(외국 90일) 갈래 | 애매 |
| D. `OriginalClosed`의 1998-11-02 전 갈래(`localPaidBefore1999`·`assessedBefore1999`) | **틀림** |
| E. `earlyAppealOpen`·`appealVerifiedFrom` | 동작은 맞음, 주석의 판 표기는 확인 안 됨 |

**틀림: 2** (A, D). 걸리는 사건 증명의 결론이 뒤집히는 것은 없다.

**이 검토 뒤의 처리:** A는 고쳤다(f4를 s17 인용의 20051018로, 필드 설명에 반환일). D는 고치지 않았고 남은 오류다(nts22 rules_notes).
아래 본문은 고치기 전(`25f183a7`)에 대한 것이다.

## A. 2010두12347-2 해제일 — 틀림

- 조문: 상속세 및 증여세법 제31조④(1996-12-30 전부개정, 1997-01-01 시행 판부터 2003-12-30·2005-07-13 판까지 같은
  문언): "합의에 따라 제68조의 규정에 의한 신고기한 이내에 **반환**하는 경우에는 처음부터 증여가 없었던 것으로 본다".
  기준은 합의해제일이 아니라 반환일이다.
- 판결 2010두12347 s14 "2005. 10. 6. … 합의해제하고, 2005. 10. 18. … 말소등기를 하였다". 원심 판단(대법원이 정당하다고
  함): "3개월 이상이 지난 **2005. 10. 18.에야** 위 증여계약의 합의해제를 이유로 소유권이전등기의 말소등기를 마친 이상".
  부동산의 반환을 말소등기일로 봤다.
- 고침은 필드 `priorGiftRescindedOn`의 값을 20051018에서 20051006으로 바꿨다. 이름과 주석("합의해제한")만 보면 10-06이
  맞지만, 규칙 `PriorGiftOmitted`는 이 값을 §31④의 반환 기한과 비교한다. 고치기 전 값이 조문·판결과 맞았다.
- 인용도 어긋난다. 대장 f4와 Lean 주석의 인용은 "2005. 10. 18. 위 소유권이전등기의 말소등기를 하였다"인데 prop은
  20051006이다. 인용 문장이 그 날짜를 말하지 않는다.
- 틀린 결론이 나오는 입력: `priorGiftOn = 20050429`(기한 07-29), 합의해제 2005-07-20, 말소등기 2005-08-10,
  `priorGiftAdded = false`, 종전 증여세 58,342,020원, 이번 증여 2006-05-03. 고친 방식(해제일을 넣음)이면
  `¬ PriorGiftOmitted`(`byAgreement`)라 미달신고가 서지 않는다. 조문으로는 기한 안에 반환하지 않았으므로 종전 증여가
  남는다(`byReturn`: 말소일을 넣으면 선다).
- 이 사건의 증명: 10-06과 10-18 모두 07-29 뒤라 `Imposable w`는 선다. 다만 전제 f4의 근거는 지금 인용이 받치지 않는다.
- 고친다면: 값을 20051018로 되돌리고 필드 주석을 "반환일"로 적는다(사람이 정할 것).

## B. `giftDeadline`의 말일 처리 — 맞음

- 조문: 상증법 제68조① "증여받은 날부터 3월 이내"(1997-01-01 시행 판~2007-12-31 판). 법률 제9269호(2008-12-26)
  "증여받은 날이 속하는 달의 말일부터 3월 이내", 적용례는 **증여분** 기준(부칙 제2조, 2009-01-01 이후 증여받는 분).
- 국세기본법 제4조: 기간 계산은 세법에 특별한 규정이 없으면 민법. 민법 제157조(초일 불산입)·제159조·제160조②③.
- 말일 증여: 기산일이 다음 달 1일이라 셋째 달 말일에 끝난다. 그 밖: 셋째 달 해당일의 전날, 곧 증여일과 같은 날이고,
  없으면 말일이다. 코드가 이와 같다. `#eval`: 2007-02-28→05-31, 09-30→12-31, 11-28→2008-02-28, 11-29→02-29,
  12-31→03-31, 2008-02-28→05-28, 02-29→05-31, 2009-02-28→05-31.
- 남는 것: 기한이 공휴일이면 다음 날이 기한이다(국세기본법 제5조①). 다음 날 신고를 `NoReturnBreach`로 본다. 고침 전부터
  있고 주석·rules_notes에 적혀 있다.
- 이 날짜에 걸리는 증명(2017두65159·2017두68417·2010두12347)은 기한과 신고일·반환일의 사이가 벌어져 있어 영향이 없다.

## C·D. nts22의 1998-11-02 전 갈래

### 조문과 적용례

- 국세기본법 제61조①: "처분이 있은 것을 **안 날(처분의 통지를 받은 때에는 그 받은 날)**로부터 60일(외국 주소 90일)".
  1975-01-01 시행(제정), 1977-01-01, 1979~1997의 읽은 판이 같다. 1998-12-28 판(1999-01-01 시행)부터 90일, 괄호 없음.
- 지방세법 제58조①(1985-01-01·1994-01-01 시행 판) "처분의 통지를 받은 날로부터 60일(외국 주소 90일)", 1996-01-01
  시행 판부터 "안 날(통지받은 날)", 1997년 판부터 제73조①. 1998-12-31 제5615호(1999-01-01 시행)부터 90일.
- 적용례: 법률 제5579호 부칙 제5조①은 **시행 뒤 최초로 제기하는 분**, ②는 "이미 종전의 규정에 의한 제기기간이 경과한
  것"은 못 한다. 제5615호 부칙②는 "이 법 시행일 현재 … 기간이 경과되지 아니한 것부터". 처분일 기준이 아니라 종전
  기간(통지받은 날부터 셈)이 지났는지가 기준이다.
- 통지받은 날이 1998-11-02면 60일째가 1999-01-01이라 90일이 적용되고, 11-01이면 1998-12-31에 끝난다. 경계 날짜의
  계산은 맞다. 문제는 규칙이 이 경계와 기산일을 `originalOn`(“당초 신고·처분일”)에 건다는 것이다.

### D. `OriginalClosed` — 틀림

"닫혔다"는 결론은 기간이 지났다는 것이다. 처분일 ≤ 통지일이므로 처분일부터 60일(90일)이 지나도 통지일부터는 안 지났을 수
있다.

- 틀린 결론이 나오는 입력: `originalForm = assessment`, `originalOn = 19981020`(처분일), 고지서는 1998-11-05에 받음,
  `increaseOn = 19990120`, `appealedOriginal = false`, `increaseWithinThreeYears = false`. 규칙은 `OriginalClosed`를
  증명한다(`closedAssessed`). 법으로는 60일째가 1999-01-04라 시행일에 지나지 않았고, 90일이 적용돼 1999-02-03까지 열려
  있다. 지방세 신고납부로 바꿔도 같다(`closedLocal`; 다만 신고납부는 신고일이 기산일이면 맞을 수 있다).
- 경계와 무관한 예: 처분 1998-03-01, 통지 03-20, 증액 05-10이면 규칙은 닫힘, 법은 열림(05-19까지).
- 기간 말일이 공휴일인 순연(국세기본법 제5조①)도 닫힘 쪽을 하루 이상 이르게 만든다.
- rules_notes는 "처분일·통지일의 차이는 다루지 않는다"고 적었다. 적어 둔 한계지만 이 방향에서는 거짓 결론이 증명된다.
  1998-11-02 이후의 90일 갈래(`localPaid`·`assessed`)에도 같은 문제가 고침 전부터 있다.
- 지방세 신고납부의 기산일(납부일을 처분일로 보는지)은 조문을 확인하지 못했다.

### C. `AppealOpen` — 애매

- 60일·외국 90일이라는 기간은 확인한 판과 맞다. 긍정 결론은 처분일부터 센 것이라 통지일부터 센 기간 안이기도 해서
  안전하다(좁게 선다).
- 부정은 틀릴 수 있다. 위 입력에서 `¬ AppealOpen`이 증명된다(`notOpen`). 규칙을 `¬ AppealOpen`으로 쓰는 사건은 없다.

### E. `earlyAppealOpen`·`appealVerifiedFrom`

- 확인하지 못한 옛 처분은 평가 전제로만 `AppealOpen`이 서고 `OriginalClosed`의 pre-1999 갈래는 하한(국세 19760101,
  지방세 19850101)이 있어 서지 않는다. 주석대로 움직인다.
- 주석의 "1976. 1. 1. 판 국세기본법"은 legalize-kr 이력에서 찾지 못했다. 있는 판은 1975-01-01 시행(제정)과 1977-01-01
  시행이고, 제정판에 이미 60일이 있다. 값 19760101은 보수적이라 결론에는 영향이 없다.
- 1985년 전 지방세의 30일 판은 확인하지 않았다(주석과 같음).

### 걸리는 증명

`AppealOpen`(`.appeal`)을 쓰는 사건 증명은 없다. `OriginalClosed`를 쓰는 것은 셋이고, 모두 1998-11-02 이후 갈래이며
`25f183a7`의 규칙으로 컴파일된다.

| 사건 | 갈래 | 처분 → 증액 | 판정 |
|---|---|---|---|
| 2008두22280 | `localPaid` | 2004-07-31 → 2005-06-10 | 결론 유지 |
| 2011두4855 | `returned` | 경정청구기간 | 결론 유지 |
| 2018두57490 | `assessed` | 2010-12-15 → 2012-03-02 | 결론 유지 |

앞 두 불복 갈래는 간격이 열 달이 넘어 통지일 차이로 뒤집히지 않는다.

## 컴파일

`25f183a7`의 `Basic`, 두 `Rules`, 사건 4개(2010두12347, 2008두22280, 2011두4855, 2018두57490)를 임시 폴더에서
`lean -j2`로 컴파일했다(모두 exit 0). 반례 파일도 exit 0, `byAgreement`·`closedAssessed`·`notOpen`은 공리 없음.

```lean
import VerifiedJudgeKr.NTS.PenaltyKind.Rules
import VerifiedJudgeKr.NTS.Correction.Rules
open VJK.NTS
def G (r : Nat) : PenaltyKind.World :=
  { PenaltyKind.World.base with priorGiftOn := some 20050429, priorGiftRescindedOn := some r, priorGiftAdded := some false, priorGiftTaxPaid := some 58342020 }
theorem byAgreement : ¬ PenaltyKind.PriorGiftOmitted (G 20050720) 20060503 := by
  intro ⟨p, r, hp, hr, h, _⟩
  cases hp; cases hr; exact absurd h (by decide)
theorem byReturn : PenaltyKind.PriorGiftOmitted (G 20050810) 20060503 :=
  ⟨_, _, rfl, rfl, by decide, by decide, rfl, Or.inr ⟨_, rfl, by decide⟩⟩
def C (k : Correction.OriginalForm) (o i : Nat) : Correction.World :=
  { Correction.World.base with originalForm := some k, originalOn := some o, increaseOn := some i, appealedOriginal := some false, increaseWithinThreeYears := some false }
theorem closedAssessed : Correction.OriginalClosed (C .assessment 19981020 19990120) :=
  .assessedBefore1999 _ _ rfl rfl rfl rfl (by decide) rfl (by decide)
theorem closedLocal : Correction.OriginalClosed (C .localSelfPayment 19981020 19990120) :=
  .localPaidBefore1999 _ _ rfl rfl rfl rfl (by decide)
theorem notOpen : ¬ Correction.AppealOpen (C .assessment 19981020 19990120) := by
  intro ⟨_, o, i, ho, hi, h⟩
  cases ho; cases hi
  rcases h with ⟨h, _⟩ | ⟨_, _, h⟩ | ⟨h, _⟩
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
```

## 사람이 정할 것

- 2010두12347-2의 f4를 20051018(반환=말소등기)로 되돌리고 필드를 "반환일"로 적을지.
- `originalOn` 대신 통지받은 날을 둘지, 닫힘 갈래에 통지일 전제를 요구할지(1998-11-02 앞뒤 모두).
