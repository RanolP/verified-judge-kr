# 독립 검토: nts45 `Before1995` (2026-12-25)

검토 대상: `c665cb01`(`fe69354b`로 병합)의 `VerifiedJudgeKr/NTS/Refund/Rules.lean`. 검토자는 규칙을 고친 작업과 다른 작업이다. 판정은 에이전트의 것이고 사람 검토 전이다. nts45·nts39의 규칙과 대장은 바꾸지 않았다.

## 판정

결론이 틀린 증명: **0건**(내려갈 수 0). 검토 시점의 규칙에는 틈이 둘 있었다(2·4). 뒤에 고쳤다("고친 결과").

| # | 항목 | 판정 | 근거 |
|---|---|---|---|
| 1 | 무엇이 바뀌었는가 | 맞음 | `git show c665cb01`: 세 조건(개시일·종료일·연도)의 '또는'이, 개시일이 있으면 개시일만 보는 `match`로 바뀌었다. 그 밖의 Lean 변경은 없다 |
| 2 | 날짜를 모를 때 긍정이 서지 않는가 | **틀림** | 과세기간이 전혀 없으면 `¬ Before1995`가 참이다. 기한 1993. 5. 31., 청구 1994. 3. 1.에도 `OrdinaryOk`가 선다(반례 A). 주석의 "걸리지 않는다"대로이고 고치기 전에도 같았다 |
| 3 | 날짜를 모를 때 부정이 서지 않는가 | 맞음 | `Before1995 World.base`는 거짓이다(반례 F). 부정 증명 9개는 이 조건을 쓰지 않는다 |
| 4 | 경계: 개시일이 없는 경우 | **틀림**(좁게) | 종료일만 1995. 3. 31.(1994. 4. 1. 개시)이면 통과한다(반례 B). `docs/nts45/rules_notes.md`가 `periodStart`를 적어야 한다고 밝힌다 |
| 5 | 경계: 개시일이 있는 경우 | 맞음 | 부칙 <제4810호, 1994. 12. 22.> 제1조(1995. 1. 1. 시행)·제5조("이 법 시행후 최초로 개시되는 과세기간분부터"). 1994. 12. 31.은 막고 1995. 1. 1.은 통과한다(반례 C·D) |
| 6 | 연도만 있는 경우 | 맞음 | 1994는 막고 1995는 통과한다(반례 E). 연도를 그 해에 개시하는 과세기간으로 읽는 것이 전제다 |

2·4를 고치는 방법(컴파일하지 않음): `OrdinaryOk`·`SubsequentOk`의 `¬ Before1995 w` 자리에 긍정 조건을 둔다. 개시일이 있으면 `19950101 ≤ s`, 없으면 `∃ y, w.taxYear = some y ∧ 1995 ≤ y`. 지금 긍정 증명이 없어 내려갈 수는 0이다. 과세기간이 없는 상속세·증여세는 긍정이 서지 않게 되므로 사람이 정해야 한다(`rules_notes.md` 2번).

## 이 조건을 받는 증명

`OrdinaryOk`·`SubsequentOk`를 결론으로 하는 증명은 9개이고 모두 부정이다. `Lawful`이나 긍정 결론은 없다.

| 증명 | 날짜 전제 | 판정 | 판결문 확인 |
|---|---|---|---|
| 2006두10023-1 | `taxYear = 1996` | 맞음 | "1996 사업연도 법인세에 대한 관계에서"가 원문에 있다. 확정판결이 다룬 1992~1995가 아니라 청구 대상 연도다 |
| 2012두8151-1 | `claimDate = 20090727` | 맞음 | 원문 "(5) 원고는 2009. 7. 27. 피고에게 … 후발적 경정청구" |
| 2006두13855-1, 2011두16971-2, 2012두27183-1, 2012두28254-1, 2014두46485-1, 2021두35346-1, 2025두34152-1 | 없음 | 해당 없음 | 부정이 청구인 자격이나 사유에서 나온다 |

## nts39 (적기만 함)

`Before1995`는 nts39에 없다. 비슷한 틈은 있다. `accrualDate`·`noticeDate`·`primaryDue`가 `Option`이 아니어서 '모름'을 적을 수 없고(`World.base`는 2000. 1. 1.), 법 시행(1975. 1. 1.) 전 하한이 없다. 뒤의 것은 `docs/statute_version_nts39_nts45.md`의 사람 결정 2번에 이미 있다. 다른 작업이 고치는 중이라 더 보지 않았다.

## 컴파일 (임시 폴더, 전체 빌드 안 함)

`Basic`, `NTS/Refund/Rules`, `NTS/Refund/Cases`의 50개 파일과 아래 반례가 모두 오류 없이 컴파일됐다.

```lean
import VerifiedJudgeKr.NTS.Refund.Rules
open VJK VJK.NTS.Refund

/-- 기한 내 신고, 법정신고기한·청구일만 있고 과세기간(개시일·종료일·연도)은 없다. -/
def base (due claim : Date) : World :=
  { World.base with filing := some .onTime, due := some due, claimDate := some claim }

/- A -/
def a : World := base 19930531 19940301
theorem A : ¬ Before1995 a ∧ OrdinaryOk a := by
  have hb : ¬ Before1995 a := by simp [Before1995, a, base, World.base]
  refine ⟨hb, ?_, ?_, ?_, hb⟩
  · exact Or.inl (by simp [Filer1, a, base, World.base])
  · simp [SubjectCovered, a, base, World.base]
  · exact ⟨19930531, 19940301, Or.inr ⟨rfl, rfl⟩, rfl, Or.inl ⟨by simp [ProvisoApplies, a, base, World.base],
      Or.inl (by decide)⟩⟩

/- B -/
example : ¬ Before1995 { World.base with periodEnd := some 19950331 } := by simp [Before1995, World.base]
/- C -/
example : Before1995 { World.base with periodStart := some 19941231 } := by simp [Before1995, World.base]
example : ¬ Before1995 { World.base with periodStart := some 19950101 } := by simp [Before1995, World.base]
/- D -/
example : ¬ Before1995 { World.base with periodStart := some 19950101, taxYear := some 1994 } := by
  simp [Before1995, World.base]
example : Before1995 { World.base with periodStart := some 19940401, periodEnd := some 19950331, taxYear := some 1995 } := by
  simp [Before1995, World.base]
/- E -/
example : Before1995 { World.base with periodEnd := some 19941231 } := by simp [Before1995, World.base]
example : Before1995 { World.base with taxYear := some 1994 } := by simp [Before1995, World.base]
example : ¬ Before1995 { World.base with taxYear := some 1995 } := by simp [Before1995, World.base]
/- F -/
example : ¬ Before1995 World.base := by simp [Before1995, World.base]
```

## 고친 결과

검토자가 이어서 고쳤다. 이 절의 고침은 다른 작업의 검토를 받지 않았다. 위의 판정과 코드 블록은 `c665cb01` 기준이다.

- `Before1995`를 없애고 `OrdinaryOk`·`SubsequentOk`가 긍정 조건 `From1995`를 요구하게 했다. 개시일이 있으면 개시일만 본다. 종료일만 있으면 1995. 12. 31. 이후이고 법인세이거나 귀속연도가 1995 이상이어야 한다. 개시일·종료일이 없으면 귀속연도가 1995 이상이어야 한다.
- 법인세의 종료일 기준은 사업연도가 1년을 넘지 못한다는 것(legalize-kr `kr/법인세법/법률.md`의 현행 문언)에 기댄다. 1995년 당시 문언과 청산소득은 확인하지 않았다.
- 상속세·증여세: 법률 부칙 <제4810호> 제5조는 '개시되는 과세기간분'만 말한다. 영 부칙 <제14473호> ②는 제25조의2의 후발적 사유에 관한 것이라 법 제45조의2의 적용 시점을 정하지 않는다. 기준을 확인하지 못해 긍정 결론이 서지 않게 했다. 일반 상속세·증여세를 적을 수 있도록 `Levy.inheritanceOrGift`를 더했고, 다른 곳에서는 `.other`와 같게 다룬다. 대장이 이 값을 쓰지 않고 `.other`로 적으면 이 배제는 걸리지 않는다(지금 쓰는 사건 없음).
- 빌드: `Basic`, `NTS/Refund/Rules`, 사건 50개, `Cases.lean` 모두 통과(출력 없음). 사건 파일의 `holding` 20개, `partial_holding` 15개로 전후가 같고 내려간 증명은 0건이다.

재실행한 반례(통과 = 틈이 막힘):

```lean
import VerifiedJudgeKr.NTS.Refund.Rules
open VJK VJK.NTS.Refund

def base (due claim : Date) : World :=
  { World.base with filing := some .onTime, due := some due, claimDate := some claim }

/- A: 과세기간이 없으면 `OrdinaryOk`가 서지 않는다. -/
example : ¬ OrdinaryOk (base 19930531 19940301) := by
  intro h
  exact absurd h.2.2.2 (by simp [From1995, base, World.base])
/- B: 종료일만 1995. 3. 31. -/
example : ¬ From1995 { World.base with periodEnd := some 19950331 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with periodEnd := some 19950331, levy := .corporate, taxYear := some 1995 } := by
  simp [From1995, World.base]
/- 1995. 1. 1. 개시는 통과하고 1994. 12. 31.은 막는다. -/
example : From1995 { World.base with periodStart := some 19950101 } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with periodStart := some 19941231 } := by simp [From1995, World.base]
theorem ok1995 : OrdinaryOk { base 19960331 19960601 with periodStart := some 19950101 } := by
  refine ⟨?_, ?_, ?_, by simp [From1995, base, World.base]⟩
  · exact Or.inl (by simp [Filer1, base, World.base])
  · simp [SubjectCovered, base, World.base]
  · exact ⟨19960331, 19960601, Or.inr ⟨rfl, rfl⟩, rfl, Or.inl ⟨by simp [ProvisoApplies, base, World.base],
      Or.inl (by decide)⟩⟩
/- 종료일만: 법인세 1995. 12. 31.은 통과, 그 밖의 세목은 연도가 있어야 한다. -/
example : From1995 { World.base with periodEnd := some 19951231, levy := .corporate } := by simp [From1995, World.base]
example : ¬ From1995 { World.base with periodEnd := some 19951231 } := by simp [From1995, World.base]
/- 상속세·증여세는 연도·개시일을 적어도 서지 않는다. -/
example : ¬ From1995 { World.base with levy := .inheritanceOrGift, taxYear := some 2000, periodStart := some 20000101 } := by
  simp [From1995, World.base]
```
