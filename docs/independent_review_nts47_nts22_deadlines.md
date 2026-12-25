# 독립 검토: nts47 증여세 신고기한, nts22 `AppealOpen` (`73a0f2a5`)

2026-12-25. `73a0f2a5`를 병합(`cb3615b3`, 충돌 없음)해서 봤다. 규칙·대장은 바꾸지 않았다. 사람 검토 전이다.

| 항목 | 판정 |
|---|---|
| 1. 2009-01-01 경계 | 맞음 |
| 1. "2008년까지 월말 증여는 하루 이르다" | 틀림(2월 말 증여는 3일). 걸리는 증명 0 |
| 2. 부칙 원문, 1998-11-02 경계, 긍정·부정 동시 성립 | 맞음 |
| 2. 그 전 처분에서 둘 다 못 세움 | 틀림(틈 있음). 걸리는 증명 0 |
| 3. 날짜 전제의 인용 | 1건 틀림(2010두12347-2 해제일). 결론은 유지. 나머지 맞음 |
| 4. 85누392-1을 내린 것 | 맞음 |

**틀림인 증명 수: 1** (2010두12347-2, 전제의 날짜 값. 결론은 맞다).

## 1. nts47 증여세 신고기한

**경계: 맞음.**
- 상속세 및 증여세법 2007-12-31판 제68조①: "증여받은 날부터 3월이내에"
- 법률 제9269호(2008-12-26) 제68조①: "증여받은 날이 속하는 달의 말일부터 3월이내에"
- 부칙 제1조 "이 법은 2009년 1월 1일부터 시행한다", 제2조 "이 법 시행 후 최초로 상속이 개시되거나 증여받는 분부터 적용한다"
- 2008-12-31 증여는 2009-03-31까지, 2009-01-01 증여는 2009-04-30까지로 양쪽이 맞게 나온다(`old_in`·`old_out`·`new_in`·`new_out`).

**"하루 이르다": 틀림.** `rules_notes.md` 27행은 4. 30. → 7. 30.을 예로 "하루 이르게 잡을 수 있고"라고 한다. 그 예는 맞지만 2월 말 증여는 사흘 이르다. 2007-02-28 증여의 만료일은 2007-05-31인데 `giftDeadline`은 20070528이고, 2007-05-29 신고를 무신고로 증명한다(`feb_end3`). 2007-09-30 증여의 2007-12-31 신고도 무신고가 된다(`sep_end`).

**걸리는 증명: 0.** 증여일 전제를 쓰는 증명의 날짜는 2002-09-28, 2007-08-10, 2007-12-29, 2005-04-29(종전 증여), 2006-05-03이다. 월말이 아니거나(2005-04-29는 4월 말일이 아니다) 뒤의 날짜와 거리가 있다.

1996년 이전 증여의 신고기한이 3월인지는 확인하지 못했다(그 시기 증명은 없다).

## 2. nts22 `AppealOpen`

**부칙: 맞음.**
- 법률 제5579호 부칙 제5조②: "이 법 시행당시 … 제기되지 아니한 처분으로서 이미 종전의 규정에 의한 제기기간이 경과한 것에 대하여는 … 제기할 수 없다"(시행 1999-01-01)
- 법률 제5615호 부칙②: "이 법 시행일 현재 이의신청·심사청구기간 또는 제소기간이 경과되지 아니한 것부터 적용한다"
- 1998-11-02 처분의 60일째는 1999-01-01이라 지나지 않았고, 11-01 처분은 1998-12-31에 지났다(`at1102`·`at1101`).
- 종전 기간 60일: 국세기본법 1994-03-24·1994-12-22판 제61조①, 지방세법 1998년 상반기 판 제73조①·제74조①.

**동시 성립: 없음(맞음).** 모든 세계에서 `AppealOpen w → ¬ OriginalClosed w`(`disjoint`).

**그 전 처분: 틈 있음(틀림).**
- 1998-03-01 처분, 75일 뒤 증액: 60일이 지나 닫혔어야 하는데 `AppealOpen`도 `OriginalClosed`도 증명되지 않는다(`gap`). `OriginalClosed`는 시기를 가리지 않고 90일 초과를 요구한다.
- 1998-03-01 지방세 신고납부, 30일 뒤 증액: 당시 60일 안인데 `¬ AppealOpen`이 증명된다(`local_pre`). 60일 갈래가 부과처분에만 있다.
- 60일 갈래의 1995년 하한은 조문 경계가 아니다. 1994년 판에도 60일이다. 1994년 이전 부과처분은 기간 안이어도 `AppealOpen`이 서지 않는다.
- 기간은 처분을 안 날(통지받은 날)부터인데 `originalOn`은 처분일이다. 1998-11-02 전 처분을 그 뒤에 통지받은 경우는 옮기지 못한다.

**걸리는 증명: 0.** `AppealOpen`(`.appeal`)을 쓰는 사건 증명은 없다. 2012두12822와 2011두4855-2는 `.claim`을 쓴다.

## 3. 날짜 전제와 인용

| 증명 | 전제 | 인용 문장 | 판정 |
|---|---|---|---|
| 2017두65159-2 | 증여 2007-08-10, 신고 2008-03-17 | s15(s19도 "2007. 8. 10.부터 … 2007. 11. 10.까지") | 맞음 |
| 2017두65159-5 | 증여 2002-09-28, 신고 2002-12-26 | s42 | 맞음 |
| 2017두68417-1 | 증여 2007-12-29, 신고 2008-03-29 | s13 | 맞음 |
| 2010두12347-2 | 종전 증여 2005-04-29, 이번 2006-05-03 | s13·s15(등기일) | 맞음 |
| 2010두12347-2 | `priorGiftRescindedOn = 20051018` | s14 "2005. 10. 6. … 합의해제하고, 2005. 10. 18. … 말소등기" | **틀림**: 해제일은 10-06이다. 10-18은 말소등기일이다. 10-06으로도 신고기한(07-29) 뒤라 결론은 같다 |

`AppealOpen`을 받는 증명은 없다. 옆의 "닫힘" 증명의 날짜는 2012두12822(2008-09-01, 2009-04-08; s20·s22), 2018두57490(2010-12-15, 2012-03-02; s37·s39), 2008두22280(2004-07-31, 2005-06-10; s15) 모두 문장이 말한다.

## 4. nts39 85누392-1: 내린 것은 맞음

대장에 있는 대법원 판결 전문(m1~s16)을 읽었다. 원심(83구1100) 원문은 코퍼스에서 찾지 못했다.
- 인정사실은 s12뿐이다: 1982-11-22에 의약품제조허가와 기계시설 등을 2억 2천만원에 양수하고 "그 밖의 위 회사의 사업에 관한 부채 금 275,431,572원은 위 양도 양수에서 제외시킨 사실".
- 1982-12-01 전 최종 판의 국세기본법 시행령 제22조는 "모든 권리(미수금에 관한 것을 제외한다)와 모든 의무(미지급금에 관한 것을 제외한다)를 포괄적으로 승계한 자"다. 미지급금은 빼고 넘겨도 포괄승계다.
- s12는 제외한 부채가 미지급금이 아니라고 말하지 않는다. 그래서 인정사실만으로는 `¬ w.comprehensive`가 닫히지 않는다. 그 구별을 건너뛰면 전제를 지어내는 것이 된다.
- s11의 원심 법리("채권, 채무등 일체")에는 미지급금 괄호가 없다. 대법원은 s14에서 결론을 수긍했다.
- 대장의 미증명 이유("사실 필드·규칙이 없다")는 맞지만, 이 미지급금 구별이 빠져 있다.

## 사람이 정할 것
- `AppealOpen`·`OriginalClosed`의 1998-11-02 전 처분(60일 갈래를 지방세에, 닫힘을 60일로)을 채울지.
- `giftDeadline`의 2008년까지 말일 보정.
- 2010두12347-2의 해제일 전제를 20051006으로 고칠지.
- 85누392-1: "제외한 부채는 미지급금이 아니다"를 읽을 수 있다고 볼지.

## 컴파일

사건 파일: `lake build`로 2010두12347, 2017두65159, 2017두68417, 2012두12822, 2018두57490, 2008두22280 → `Build completed successfully.` 85누392는 `lake env lean` exit 0.

반례(임시 폴더에서 `lake env lean`, 둘 다 exit 0):
```
#eval → (20070528, 20071230, 20090431)
'feb_end3' does not depend on any axioms
'disjoint' depends on axioms: [propext, Quot.sound]
'gap' does not depend on any axioms
'local_pre' does not depend on any axioms
```

```lean
import VerifiedJudgeKr.NTS.PenaltyKind.Rules
open VJK.NTS.PenaltyKind
def W (g f : Nat) : World := { World.base with giftOn := some g, filing := .on f }
-- 경계: 2008-12-31 증여는 2009-03-31까지, 2009-01-01 증여는 2009-04-30까지
theorem old_in  : ¬ NoReturnBreach (W 20081231 20090331) := by simp [NoReturnBreach, W, giftDeadline, addMonths]
theorem old_out : NoReturnBreach (W 20081231 20090401) := ⟨_, rfl, by decide⟩
theorem new_in  : ¬ NoReturnBreach (W 20090101 20090430) := by simp [NoReturnBreach, W, giftDeadline, addMonths]
theorem new_out : NoReturnBreach (W 20090101 20090501) := ⟨_, rfl, by decide⟩
-- 기한 안 신고를 무신고로 본다(법령: 2007-02-28 증여의 만료일 2007-05-31, 2007-09-30 증여는 2007-12-31)
theorem feb_end : NoReturnBreach (W 20070228 20070531) := ⟨_, rfl, by decide⟩
theorem feb_end3 : NoReturnBreach (W 20070228 20070529) := ⟨_, rfl, by decide⟩
theorem sep_end : NoReturnBreach (W 20070930 20071231) := ⟨_, rfl, by decide⟩
#eval (giftDeadline 20070228, giftDeadline 20070930, giftDeadline 20090101)
#print axioms feb_end3
-- 2010두12347: 해제일(2005-10-06)을 넣어도 결론이 같다
example : giftDeadline 20050429 < 20051006 := by decide
```

```lean
import VerifiedJudgeKr.NTS.Correction.Rules
open VJK.NTS.Correction
def W (k : OriginalForm) (o i : Nat) : World :=
  { World.base with originalForm := some k, originalOn := some o, increaseOn := some i, appealedOriginal := some false, increaseWithinThreeYears := some false }
-- 긍정(AppealOpen)과 부정(OriginalClosed)은 함께 서지 않는다
theorem disjoint (w : World) (h : AppealOpen w) : ¬ OriginalClosed w := by
  obtain ⟨hf, o, i, ho, hi, hd⟩ := h
  intro c
  cases c with
  | returned f i' ht => rcases hf with h | h <;> rw [ht] at h <;> cases h
  | localPaid o' i' _ _ ho' hi' hlt =>
    rw [ho] at ho'; rw [hi] at hi'; cases ho'; cases hi'
    rcases hd with ⟨_, h⟩ | ⟨_, _, h⟩ <;> omega
  | assessed o' i' _ _ ho' hi' hlt =>
    rw [ho] at ho'; rw [hi] at hi'; cases ho'; cases hi'
    rcases hd with ⟨_, h⟩ | ⟨_, _, h⟩ <;> omega
-- 경계 75일
theorem at1102 : AppealOpen (W .assessment 19981102 19990116) :=
  ⟨Or.inl rfl, _, _, rfl, rfl, Or.inl ⟨by decide, by decide⟩⟩
theorem at1101 : ¬ AppealOpen (W .assessment 19981101 19990115) := by
  intro ⟨_, o, i, ho, hi, h⟩
  cases ho; cases hi
  rcases h with ⟨h, _⟩ | ⟨_, _, h⟩
  · exact absurd h (by decide)
  · exact absurd h (by decide)
-- 그 전 75일(기간 60일이라 닫혔어야 함): 긍정도 '닫힘'도 증명되지 않는다
theorem gap (k : OriginalForm) (hk : k ≠ .taxReturn) : ¬ AppealOpen (W k 19980301 19980515) ∧ ¬ OriginalClosed (W k 19980301 19980515) := by
  constructor
  · intro ⟨_, o, i, ho, hi, h⟩
    cases ho; cases hi
    rcases h with ⟨h, _⟩ | ⟨_, _, h⟩
    · exact absurd h (by decide)
    · exact absurd h (by decide)
  · intro c
    cases c with
    | returned f i ht => exact hk (Option.some.inj ht)
    | localPaid o i _ _ ho hi h => cases ho; cases hi; exact absurd h (by decide)
    | assessed o i _ _ ho hi h => cases ho; cases hi; exact absurd h (by decide)
-- 지방세 60일 기간 안(30일): 당시 법으로는 다툴 수 있는데 AppealOpen 이 거짓
theorem local_pre : ¬ AppealOpen (W .localSelfPayment 19980301 19980331) := by
  intro ⟨_, o, i, ho, hi, h⟩
  cases ho; cases hi
  rcases h with ⟨h, _⟩ | ⟨h, _⟩
  · exact absurd h (by decide)
  · cases h
#print axioms disjoint
#print axioms gap
#print axioms local_pre
```

## 고친 결과

위 판정 뒤에 고쳤다. 위 본문의 "틀림"은 고치기 전 상태다.

| 항목 | 결과 |
|---|---|
| 2010두12347-2 해제일 | 고침. `20051018` → `20051006`(인용 문장 그대로) |
| `giftDeadline` 월말 | 고침. `lastDay`를 두고 말일 증여는 석 달 뒤 말일에 끝낸다 |
| `AppealOpen`·`OriginalClosed` | 고침. 1998. 11. 2. 전은 60일(외국 주소 90일), 확인 못 한 시기는 `earlyAppealOpen`으로만 |
| 85누392-1 이유 글 | 고침. 미지급금 구별을 더했다(상태 그대로) |

- 확인한 60일 구간: 국세기본법 제61조①은 1976-01-01·1980·1985·1990·1992·1995·1998 판, 구 지방세법 제58조①·제73조①은 1985·1990·1992·1995·1996·1997·1998 판. 그 사이 모든 판을 읽지는 않았다. 지방세 1976·1980 판은 30일이다.
- 증명 수: nts22 30 → 30, nts47 30 → 30, nts39 76 → 76. 내려간 증명 0.
- 빌드: Correction·PenaltyKind의 Rules와 Cases 전부, 85누392를 `lake build` → `Build completed successfully.`
- 반례 재실행(임시 폴더, exit 0):
  - nts47: 2007-02-28 증여는 05-31까지(06-01 무신고), 2008-12-31은 2009-03-31까지, 2009-01-01은 04-30까지. `giftDeadline` 값은 (20070531, 20071231, 20080528, 20080531, 20090331, 20090431). 2007-11-30 → 2008-02-29, 2008-11-29 → 2009-02-28도 맞다.
  - nts22: `AppealOpen → ¬ OriginalClosed`(`disjoint`, propext·Quot.sound). 1998-03-01 처분 75일 뒤는 국세·지방세 모두 `OriginalClosed`, 지방세 30일 뒤는 `AppealOpen`. 1994년 국세 31일 뒤 `AppealOpen`. 경계 11-01은 닫힘, 11-02는 열림. 1975년 국세·1980년 지방세는 `earlyAppealOpen`인 세계에서 `AppealOpen`이 서서 `¬ AppealOpen`이 나오지 않는다.
- 남은 것: 공휴일 순연, 처분일과 통지받은 날의 차이, 1976년 전 국세·1985년 전 지방세의 기간, 1996년 이전 증여의 신고기한.
