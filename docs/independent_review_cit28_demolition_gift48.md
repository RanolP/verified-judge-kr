# 독립 검토: cit28 `DemolitionExempt` 고침, gift48 2019두56418-1 내림 (`50b5bf2d`)

검토자는 그 고침을 한 사람이 아니다. 판정은 에이전트의 것이고 사람 검토 전이다. 커밋 `50b5bf2d`를 `git show`·`git archive`로 읽었고 합치거나 고치지 않았다. 대상 커밋은 `aded02e2`·`a6a8855b`(cit28), `21a07afb`(gift48)다.

## 1. cit28

| 항목 | 판정 | 근거 |
|---|---|---|
| 173호 부칙 ③ | 맞음 | 공포일이 속하는 사업연도 개시일에 종전 기간이 지난 부동산에 종전 규정을 남기고, 제26조 ⑤의 14~21호(16호 포함)가 대상이다. 규칙은 2000 사업연도부터 1997. 12. 31. 이후 철거분만 확실한 5년으로 둔다. 그 철거분은 3년(자진 2년)이 2000년 개시일에 남아 있어 맞다(86호 부칙 제15조 ①이 드는 ⑤ 2호가 철거 항목임을 1997. 12. 31. 판에서 확인) |
| 2000년 전 철거 토지의 기간 | 맞음 | 1671호(1986. 1. 1. 이후 개시) 2년·자진 1년, 1987~1994년 판 동일, 492호 공장용부지등 3년, 675호 3년·자진 2년·공장용부지등 5년, 86호 3년·일부 5년. 1985. 9. 27. 판에는 철거 항목이 없다. 두 경계 사이를 불투명하게 둔 것도 맞다(d6) |
| 골프장 4%·3% 주석 | 맞음 | 1990·1991년 판 '일반골프장' 4%, 1993년 판부터 '대중' 4%, 527호부터 3%. 1986·1987년 판에는 4% 문구를 찾지 못했다. `revenueMet`은 불투명 술어라 증명에 영향이 없다 |
| 잘못 증명되는 `DemolitionExempt` | **틀림** | 기간이 사업연도 첫날만 걸쳐도(d1), 마지막 날 철거해도(d3) 그해 전체가 제외다. 4. 1. 개시 법인은 겹치지 않는 해도 제외다(d2). 앞 검토에서 지적한 첫 두 가지가 남아 있다 |
| 잘못 증명되는 `¬ DemolitionExempt` | **틀림** | 4. 1. 개시 2008 사업연도 안(2009. 2. 1.)의 철거가 제외가 아니라고 증명된다(d4). `d ≤ y*10000+1231`은 `a6a8855b`에서 생겼다 |
| 1999년 전 문언의 '철거로 업무용이 아니게 된' 요건 | 애매 | 1986~1998년 조문은 '건축물이 … 철거 … 됨에 따라 업무용부동산에 해당하지 아니하게 된' 부동산이다. 철거 전에 업무용이었는지 담는 필드가 없어 1990년 철거가 그대로 제외다(d5). `ground = .unused`를 어디까지 좁힐지는 사람이 정한다. 1999년 조문에는 이 문구가 없다 |

고칠 방법: 연도 표시 대신 사업연도 개시일·종료일을 두고 겹친 기간을 판단한다. 당장은 부정 목표용(전 기간이 면제 안)과 긍정 목표의 `¬`용(겹침 없음)을 나눈다. 2013두12324-1은 `demolitionForeseen`으로 닫으므로 **내려갈 증명: 없음**.

## 2. gift48

| 항목 | 판정 | 근거 |
|---|---|---|
| '원고 교회가 성실공익법인이 아니다'가 대법원 판결문에 없음 | 맞음 | s15는 일반공익법인을 정의하고 밀알재단이 성실임이 밝혀졌다고만 한다. s14의 5% 초과 자진신고는 당시 성실이던 밀알재단도 함께 한 것이라 지위의 인정이 아니다 |
| '원심이 인용한 1심에도 없다' | 애매 | 1심(서울행정법원 2017구합74429) 4) 소결론에 '일반공익법인인 원고들이 합계 0.58%'가 있다. 다만 원심이 1심 이유 12쪽 17줄~15쪽 16줄을 갈아 끼웠고, 1심 결론을 뒤집었으므로 이 문장은 인용되지 않은 부분으로 본다(쪽·줄은 대조하지 못한 추론). '1심에 없다'는 말은 정확하지 않고 '채택된 부분에 없다'가 맞다. 피고 주장과 원고 자신의 주장도 교회를 일반공익법인으로 둔다(주장이지 인정이 아니다) |
| 내림 | 맞음 | 채택된 인정 문장이 없다. 부분 명제는 그 사정을 가정으로 남긴다. 인정사실만으로는 5% 초과가 정해지지 않는다(g2) |
| gift2 2019두56418-2와의 앞뒤 | **틀림**(맞지 않음) | gift2는 같은 교회(0.49%)의 과세를 `charityLimitBp = 500` 전제로 '증명됨'에 둔다. 한도는 교회의 성실 여부에 달렸고, 이 전제가 결론을 가른다(10%면 `¬ Charged`, g1). 근거 문장 s47은 원고 **미술관**에 관한 '만약 … 주장하는 대로 … 이루어진 것이라면'의 가정문이다. gift2의 2019두56418-1 미증명 사유([공허], 오뚜기재단분만으로 5% 초과)도 교회 한도 5%를 전제한다 |

gift2 쪽을 애매로 볼 근거: s47의 2,000주(0.06% = 5% − 4.94%)는 법원이 5% 한도를 계산의 바탕으로 쓴 것이다. 그래도 gift48이 요구한 기준(교회 지위를 말하는 문장)은 채우지 못한다. 고칠 방법: gift2 2019두56418-2도 한도를 가정으로 둔 부분 증명으로 내린다(**내려갈 증명: gift2 2019두56418-2**). 유지하려면 gift48도 같은 근거를 받아야 하는데, 가정문이라 권하지 않는다.

## 코드와 출력

`git archive 50b5bf2d`로 꺼낸 파일을 `lean -o`로 컴파일한 뒤 실행했다. `CIT/Interest`는 `Rules`와 사건 파일 66개가 컴파일 실패 0이다.

```lean
-- G.lean (50b5bf2d)
import VerifiedJudgeKr.CIT.Interest.Rules
open VJK VJK.CIT.Interest

def w (y d : Nat) : World := { World.base with fiscalYear := some y, demolishedOn := some d }

/-- 5년이 2008. 1. 1.에 끝나는데 2008 사업연도 전체가 제외. -/
theorem d1 : DemolitionExempt (w 2008 20030101) :=
  ⟨rfl, id, 20030101, 2008, rfl, rfl, by decide, by decide, by decide, Or.inl (by decide)⟩
/-- 4. 1. 개시 법인이면 2008. 2. 1.에 끝난 기간은 사업연도와 겹치지 않는데도 제외. -/
theorem d2 : DemolitionExempt (w 2008 20030201) :=
  ⟨rfl, id, 20030201, 2008, rfl, rfl, by decide, by decide, by decide, Or.inl (by decide)⟩
/-- 그해 마지막 날 철거해도 그해 전체가 제외. -/
theorem d3 : DemolitionExempt (w 2008 20081231) :=
  ⟨rfl, id, 20081231, 2008, rfl, rfl, by decide, by decide, by decide, Or.inl (by decide)⟩
/-- 4. 1. 개시 2008 사업연도 안(2009. 2. 1.)의 철거는 제외가 아니라고 증명된다. -/
theorem d4 : ¬ DemolitionExempt (w 2008 20090201) := by
  rintro ⟨_, _, d, y, hd, hy, _, h, _⟩
  have e1 : (20090201 : Nat) = d := Option.some.inj hd
  have e2 : (2008 : Nat) = y := Option.some.inj hy
  subst e1 e2; exact absurd h (by decide)
/-- 처음부터 업무용이 아니던 토지(업무용이던 적이 있는지는 필드가 없다)의 1990년 철거도 제외. -/
theorem d5 : DemolitionExempt (w 1990 19900601) :=
  ⟨rfl, id, 19900601, 1990, rfl, rfl, by decide, by decide, by decide, Or.inl (by decide)⟩
/-- 확실한 기간과 가장 긴 기간 사이는 어느 쪽도 전제 없이 정해지지 않는다. -/
theorem d6 : (¬ DemolitionExempt (w 1998 19960601)) ∧
    DemolitionExempt { w 1998 19960601 with demolitionPeriodMet := True } := by
  constructor
  · rintro ⟨_, _, d, y, hd, hy, _, _, _, h | h⟩
    · simp [w, World.base] at hd hy; subst hd hy; exact absurd h (by decide)
    · exact h
  · exact ⟨rfl, id, 19960601, 1998, rfl, rfl, by decide, by decide, by decide, Or.inr trivial⟩

#print axioms d1
#print axioms d2
#print axioms d3
#print axioms d4
#print axioms d5
#print axioms d6
```

```lean
-- H.lean (50b5bf2d)
import VerifiedJudgeKr.Gift.Scope.Cases.C2019Du56418
import VerifiedJudgeKr.Gift.PublicInterest.Cases.C2019Du56418
open VJK

open VJK.Gift.ScopeLedger.Cases.C2019Du56418.I2 VJK.Gift.ScopeLedger in
/-- gift2: 인정사실 그대로, 교회의 한도가 10%(성실)인 세계에서는 과세가 서지 않는다. a1이 결론을 가른다. -/
theorem g1 : ∃ w, Findings w ∧ w.charityLimitBp = 1000 ∧ ¬ Charged w := by
  refine ⟨{ model with charityLimitBp := 1000 }, ⟨rfl, rfl, rfl⟩, rfl, ?_⟩
  rintro ⟨g, hg, h⟩
  simp [model, World.base] at hg
  subst hg
  simp [Holds, OverCharityLimit, model, World.base] at h

open VJK.Gift.PublicInterest.Cases.C2019Du56418.I1 VJK.Gift.PublicInterest in
/-- gift48: 인정사실만으로는 5% 초과가 정해지지 않는다. -/
theorem g2 : ∃ w, Findings w ∧ ¬ OverFivePercent w := by
  refine ⟨{ model with higherLimitNotShown := False }, ⟨rfl, rfl⟩, ?_⟩
  rintro ⟨_, _, _, _, _, h⟩
  exact h

#print axioms g1
#print axioms g2
```

```text
G exit=0
'd1' does not depend on any axioms
'd2' does not depend on any axioms
'd3' does not depend on any axioms
'd4' does not depend on any axioms
'd5' does not depend on any axioms
'd6' depends on axioms: [propext]
H exit=0
'g1' depends on axioms: [propext]
'g2' does not depend on any axioms
```

## 하지 않은 것
- 시행규칙 1996년·1998년 판의 철거 항목 문언 대조.
- 1심 판결의 쪽·줄과 원심의 교체 범위 대조.
- gift2·gift48 사건 파일 전체 컴파일(2019두56418 두 파일과 그 의존만 컴파일).
- 전체 `lake build`, 대장에서 Lean 다시 생성.
