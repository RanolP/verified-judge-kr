# pit17의 1991년 경계 고침(a9b726e1..91a415ce) 독립 검토

2026-12-25. 병합 8ec57563. 조문(LEGALIZE_KR)과 대장의 판결 문장으로 직접 봤다. 사람 검토 전이다. 규칙·대장은 고치지 않았다.

## 결과

| # | 항목 | 판정 |
|---|---|---|
| 1 | `bonusBefore1991`을 받는 사건 | **맞음**: 받는 사건이 없다 |
| 2 | 92누4116-1에 넣은 날짜 | **맞음** |
| 3 | 1991. 1. 1. 경계와 적용례 | **맞음**(자본준비금·재평가적립금). 토지분 갈래에는 경계가 없다(4) |
| 4 | 규칙과 그 부정 | **틀림** 둘: 토지분 겹침(남음), 날짜 없는 전입 사건의 `¬ BonusExcluded` |
| 5 | 증명 13건의 전제 | **맞음**: 약해지거나 결론을 받게 된 것이 없다 |

컴파일: `VerifiedJudgeKr.PIT.Dividend.Rules` 빌드 뒤 판결 파일 23개를 `lake env lean`(2개씩): exit 0이 23, 출력 0. `holding` 13개. 반례 파일 exit 0, 출력 없음.

## 1. `bonusBefore1991` (맞음)

`VerifiedJudgeKr`와 `docs/pit17`에서 이 이름은 `Rules.lean`, `rules.json`(평가 목록), `rules_notes.md`에만 있다. 대장의 `assessments`나 판결 파일의 전제로 받는 곳은 없다. 따라서 판결문이 말하지 않는데 받은 것도 없다.

참고: 내용은 "전입 결정일이 1991. 1. 1. 전"이라는 날짜 사실인데 평가 술어로 뒀다. 나중에 받는 사건이 생기면 근거 문장을 새로 확인해야 한다.

## 2. 92누4116-1의 날짜 (맞음)

- s7: 합병회사가 "1986. 12. 31. … 흡수합병하면서" 합병신주를 교부했고, 원고는 "구주 320,000주를 소유하고 있다가" 받았으며 "구주의 대부분은 … 자본전입하여 무상증자함으로 인하여 무상으로 취득한 것".
- `World.date`는 "사유가 생긴 날"이고 이 사건의 사유는 합병 의제배당이다. 합병일을 넣은 것은 뜻이 맞다.
- 무상주는 합병 때 이미 가진 구주이므로 전입은 합병보다 앞선다. 1991년 전이라는 추론은 s7만으로 선다.
- s7은 적용 법을 "구 소득세법(1990.12.31. 법률 제4281호로 개정되기 전의 것)"이라고 적는다. 방향이 같다.
- 합병등기일은 판결문에 없다. 등기일을 사유의 날로 보더라도 전입이 앞선다는 순서는 같다.

## 3. 경계와 적용례 (맞음)

- 제4281호(696974e1dca) 부칙 제1조: 1991. 1. 1. 시행. 제6조 제1항: 제26조 제1항 제2호·제5호의 개정규정은 "시행 후 최초로 자본 또는 출자에의 **전입을 결정함**으로써 발생하는 것부터". 기준은 결의일이고 무상주 취득일이나 뒤 사건일이 아니다.
- 같은 판 §26① 제5호는 "제2호 단서의 규정에 의한 자본전입"에서 자기주식 몫을 다른 주주가 배정받은 경우다. 단서의 재원은 자본준비금과 (대통령령이 정하는 법인의) 재평가적립금이다.
- 자본준비금·재평가적립금 갈래: 사건일이 1991년 전이면 결의도 그 전이라 `Before w 19910101`은 안전하다. 전입 사건은 사건일이 결의일이라 `Since w 19910101`(`treasury`)과 맞물린다.
- 경계 반례 파일의 `c_before`(1990. 12. 31. '제외'), `c_after`(1991. 1. 1. '제외' 부정)가 컴파일된다.
- 토지분: 제5580호 부칙 제4조①은 "시행 후 최초로 자본에 전입하는 분부터"(1999. 1. 1.)다. 1991~1998년에는 단서 안이라 제5호가 걸리는데, 토지분 '제외' 갈래에는 그 조건이 없다(4-A).
- 1991~1994년 비지정 법인의 재평가적립금(고친 쪽이 적은 누락)은 다시 판정하지 않았다.

## 4. 규칙과 그 부정 (틀림)

### 4-A. 토지분 갈래: '제외'와 의제배당이 함께 선다 (남아 있음, 고친 쪽도 적었다)

걸리는 증명: **2007두10211-1**. 아래 `a`는 그 인정사실·평가(토지분, 괄호 전 취득, 그때 제외)를 만족하고 전입 사건 사실을 더한 모델이다. 더한 값은 판결에 없다. `d`는 1999년 뒤 전입이다.

고칠 방법: 토지분 갈래에도 `OutsideTreasuryRule`(과 1999년 뒤 전입 사건 배제)을 요구한다. 내려가는 증명 **1**(2007두10211-1, 날짜·자기주식 사실이 없다). 고친 쪽 수치이고 내가 고친 사본을 컴파일하지는 않았다.

### 4-B. 날짜가 없는 전입 사건에서 `¬ BonusExcluded`가 선다

`event = capitalization`이면 `OutsideTreasuryRule`의 둘째 갈래(`bonusBefore1991`)를 보지 않고, 날짜가 없으면 첫째 갈래도 서지 않는다. 그래서 자본준비금 무상주에 초과배정 사실만 있으면 결의일을 몰라도 '제외'가 부정된다(`b_neg`). 1991년 전 결의였다면 '제외'가 맞다. 같은 world에서 `treasury`는 `Since`가 없어 서지 않는다(`b_nodate`). 모르는 날짜를 "1991년 이후"처럼 읽는 것이다. 자본준비금 갈래에서는 이번 고침으로 생겼다.

걸리는 증명: **없음**. `¬ BonusExcluded`를 목표로 한 판결 파일이 없다.

고칠 방법: 둘째 갈래를 `(w.event ≠ some .capitalization ∨ (w.date = none ∧ w.incomeYear = none)) ∧ w.bonusBefore1991`로 한다. 그러면 부정에 `¬ bonusBefore1991`이 필요해진다. 내려가는 증명 **0**으로 본다(갈래를 넓히기만 하고 92누4116-1의 증명 항은 첫째 갈래를 쓴다). 고친 사본은 컴파일하지 않았다.

### 반례 파일

```lean
import VerifiedJudgeKr.PIT.Dividend.Rules
open VJK VJK.PIT.Dividend

-- A. 토지분 갈래: 1995년 초과배정 전입에서 '제외'와 의제배당이 함께 선다
def a : World := { World.base with date := some 19950101, holder := true, event := some .capitalization, treasuryHeld := true, overProRata := true, source := some .landRevaluation, bonusSource := some .landRevaluation, bonusBeforeLandClause := true, bonusExcludedThen := True }
theorem a_both : BonusExcluded a ∧ DeemedDividend a :=
  ⟨Or.inr (Or.inr ⟨rfl, rfl, trivial⟩),
   .treasury .landRevaluation rfl rfl rfl rfl (Or.inr (Or.inr (Or.inr ⟨rfl, Or.inl ⟨_, rfl, by decide⟩⟩))) (Or.inr rfl) (Or.inl ⟨_, rfl, by decide⟩)⟩

-- B. 날짜가 없는 전입 사건: 전입일 판단이 있어도 모든 world에서 '제외'가 부정된다
theorem b_neg (w : World) (hd : w.date = none) (hy : w.incomeYear = none) (he : w.event = some .capitalization)
    (ht : w.treasuryHeld = true) (ho : w.overProRata = true) (hs : w.bonusSource = some .capitalReserve) : ¬ BonusExcluded w := by
  rintro (⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩)
  · rcases h with h | ⟨h, _⟩ | h
    · rcases h with ⟨x, hx, _⟩ | ⟨y, hx, _⟩
      · rw [hd] at hx; cases hx
      · rw [hy] at hx; cases hx
    · exact h he
    · exact h ⟨ht, Or.inr ho⟩
  · rcases h with h | ⟨h, _⟩ <;> (rw [hs] at h; simp at h)
  · rw [hs] at h; simp at h

-- B'. 같은 world에서 의제배당 쪽(treasury)은 날짜가 없어 서지 않는다
theorem b_nodate (w : World) (hd : w.date = none) (hy : w.incomeYear = none) : ¬ Since w 19910101 := by
  rintro (⟨x, hx, _⟩ | ⟨y, hx, _⟩)
  · rw [hd] at hx; cases hx
  · rw [hy] at hx; cases hx

-- C. 경계 날짜: 1990-12-31 전입은 '제외', 1991-01-01 전입은 '제외' 부정
def c (d : Date) : World := { World.base with date := some d, event := some .capitalization, treasuryHeld := true, overProRata := true, bonusSource := some .capitalReserve, bonusBefore1991 := True }
theorem c_before : BonusExcluded (c 19901231) := Or.inl ⟨rfl, Or.inl (Or.inl ⟨_, rfl, by decide⟩)⟩
theorem c_after : ¬ BonusExcluded (c 19910101) := by
  rintro (⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩)
  · rcases h with (⟨x, hx, hl⟩ | ⟨y, hx, _⟩) | ⟨h, _⟩ | h
    · cases hx; exact absurd hl (by decide)
    · cases hx
    · exact h rfl
    · exact h ⟨rfl, Or.inr rfl⟩
  · rcases h with h | ⟨h, _⟩ <;> simp [c] at h
  · simp [c] at h

-- D. 1999년 뒤 전입 사건의 토지분
def d : World := { a with date := some 20000101, bonusShares := true }
theorem d_both : BonusExcluded d ∧ DeemedDividend d :=
  ⟨Or.inr (Or.inr ⟨rfl, rfl, trivial⟩),
   .capitalization .landRevaluation rfl rfl rfl (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, Or.inl ⟨_, rfl, by decide⟩⟩)))) rfl⟩
```

## 5. 증명 13건 (맞음)

13건: 2003두1059-2, 2003두7224-1, 2005두8924-2, 2007두10211-1, 2018두128-2, 2026두30733-1, 2026두31230-1, 90누2154-1, 91누9886-1, 91누9916-1, 92누4116-1·-2·-3.

- 전제가 바뀐 것은 92누4116-1 하나이고 인정사실(합병일 s7)이 더해졌다. 결론 문장을 전제로 받은 것이 아니다.
- '제외'의 다른 증명(90누2154-1, 91누9886-1, 91누9916-1, 92누4116-2)은 원래 있던 1991년 전 날짜로 선다. 92누4116-1·-2는 같은 s7 날짜를 쓴다.
- 2007두10211-1의 평가 `bonusExcludedThen`이 결론에 가까운 것은 전부터 있던 것이고 이번 고침과 무관하다.

## 사람이 정할 것

1. 토지분 겹침을 두고 2007두10211-1을 남길지, 막고 내릴지(4-A).
2. 날짜 없는 전입 사건의 부정을 막을지(4-B).

## 못 봄

- 4-A, 4-B의 고친 사본 컴파일.
- 1991~1994년 지정법인 범위(대통령령), 시행령 제27조 제2항.
- 판결문 전문: 92누4116은 이유(s6~s14)를 읽었고, 다른 12건은 대장의 전제만 확인했다.
- 전체 `lake build`, `scripts/ledger/build.py` 재생성 대조.

## 고친 결과 (2026-12-25, 비교 기준 ddeb15b6)

위 1~5는 고치기 전 상태의 검토다. 이 절은 그 뒤에 4-B를 고친 결과다.

### 4-B: 고침

`OutsideTreasuryRule`의 둘째 갈래를 위에 적은 방법 그대로 바꿨다. 새 사실 필드는 없다.

```lean
((w.event ≠ some .capitalization ∨ (w.date = none ∧ w.incomeYear = none)) ∧ w.bonusBefore1991)
```

날짜와 귀속연도가 모두 없는 전입 사건에 초과배정 사실이 있으면, '제외'는 `bonusBefore1991` 판단에 달리고 사실만으로는 '제외'도 그 부정도 서지 않는다(`u_yes`, `u_no`). 초과배정이 아니면 날짜와 무관하게 '제외'다. `rules.json`은 술어와 평가 이름 목록이라 바꿀 것이 없고, `rules_notes.md`에 한 줄을 더했다. 대장과 사건 파일은 그대로다.

컴파일(`lake env lean`, 전체 빌드 없음):

| 대상 | 고치기 전 | 고친 뒤 |
|---|---|---|
| 반례 `b_neg`(4절 B) | exit 0 | exit 1 (`function expected at h`) |
| 아래 `after.lean` | `u_yes`는 서지 않는 명제 | exit 0 |
| 판결 파일 23개 | exit 0 23개 | exit 0 23개, 출력 0 |

`b_neg`의 오류 자체는 증명 모양이 달라져서 난 것이다. 명제가 거짓이 됐다는 근거는 `u_yes`다(같은 전제에서 '제외'가 선다). 4절의 반례 파일 전체는 고친 뒤 `b_neg`와 `c_after` 두 곳에서 오류가 난다. `c_after`는 모양만 달라진 것이고 같은 내용은 `dated_no`로 다시 증명했다. `a_both`, `d_both`(토지분)는 그대로 컴파일된다.

내려간 증명 **0**.

```lean
import VerifiedJudgeKr.PIT.Dividend.Rules
open VJK VJK.PIT.Dividend

-- b_neg의 전제를 모두 만족하면서 '제외'가 서는 world와 서지 않는 world
def u (p : Prop) : World := { World.base with event := some .capitalization, treasuryHeld := true, overProRata := true, bonusSource := some .capitalReserve, bonusBefore1991 := p }
theorem u_yes : BonusExcluded (u True) := Or.inl ⟨rfl, Or.inr (Or.inl ⟨Or.inr ⟨rfl, rfl⟩, trivial⟩)⟩
theorem u_no : ¬ BonusExcluded (u False) := by
  rintro (⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩)
  · rcases h with (⟨x, hx, _⟩ | ⟨y, hx, _⟩) | ⟨_, h⟩ | h
    · cases hx
    · cases hx
    · exact h
    · exact h ⟨rfl, Or.inr rfl⟩
  · rcases h with h | ⟨h, _⟩ <;> simp [u] at h
  · simp [u] at h

-- 날짜가 있는 1991년 뒤 전입 사건은 판단이 있어도 그대로 '제외' 부정
theorem dated_no (p : Prop) : ¬ BonusExcluded { u p with date := some 19910101 } := by
  rintro (⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩)
  · rcases h with (⟨x, hx, hl⟩ | ⟨y, hx, _⟩) | ⟨h, _⟩ | h
    · cases hx; exact absurd hl (by decide)
    · cases hx
    · rcases h with h | ⟨h, _⟩
      · exact h rfl
      · cases h
    · exact h ⟨rfl, Or.inr rfl⟩
  · rcases h with h | ⟨h, _⟩ <;> simp [u] at h
  · simp [u] at h

-- 남는 것: 의제배당 쪽의 부정은 날짜를 몰라도 선다 (이번 범위 밖)
theorem deemed_no (p : Prop) : ¬ DeemedDividend { u p with holder := true, source := some .capitalReserve } := by
  intro h
  cases h with
  | reduction _ hc _ => rcases hc with h | ⟨h, _⟩ <;> simp [u, World.base] at h
  | capitalization s _ _ hs ha _ =>
    cases hs
    simp [AlwaysTaxable] at ha
  | exchange _ he _ => simp [u] at he
  | treasury s _ _ _ _ _ _ hd =>
    rcases hd with ⟨x, hx, _⟩ | ⟨y, hx, _⟩ <;> cases hx
```

남는 것: `¬ DeemedDividend`는 날짜를 몰라도 선다(`deemed_no`). `treasury`가 `Since w 19910101`을 요구해 날짜가 없으면 그 부정이 증명된다. 4-B의 범위(`¬ BonusExcluded`) 밖이라 고치지 않았다. `¬ DeemedDividend`를 목표로 한 pit17 판결 파일은 없다.

### 4-A: 고치지 않음, 막았을 때의 수 1

임시 복사본에서 토지분 갈래에 `OutsideTreasuryRule w ∧ ¬ (w.event = some .capitalization ∧ Since w 19990101)`을 더해 컴파일했다. `Rules` exit 0, 판결 파일 23개 가운데 22개 exit 0, **1개 실패**(C2007Du10211, `application type mismatch`). 내려가는 것은 2007두10211-1 하나다.

증명 항만 고쳐서는 살릴 수 없다. 아래 world는 그 인정사실 둘과 평가 하나를 만족하는데 막은 규칙에서 '제외'가 서지 않는다(복사본에서 exit 0).

```lean
import VerifiedJudgeKr.PIT.Dividend.Rules
open VJK VJK.PIT.Dividend

-- 2007두10211-1의 인정사실 둘과 평가 하나를 만족하지만, 막은 규칙에서는 '제외'가 서지 않는 world
def v : World := { World.base with bonusSource := some .landRevaluation, bonusBeforeLandClause := true, bonusExcludedThen := True, treasuryHeld := true, overProRata := true }
theorem v_facts : v.bonusSource = some .landRevaluation ∧ v.bonusBeforeLandClause = true ∧ v.bonusExcludedThen := ⟨rfl, rfl, trivial⟩
theorem v_not : ¬ BonusExcluded v := by
  rintro (⟨h, _⟩ | ⟨h, _⟩ | ⟨_, _, _, h, _⟩)
  · simp [v] at h
  · rcases h with h | ⟨h, _⟩ <;> simp [v] at h
  · rcases h with (⟨x, hx, _⟩ | ⟨y, hx, _⟩) | ⟨_, h⟩ | h
    · cases hx
    · cases hx
    · exact h
    · exact h ⟨rfl, Or.inr rfl⟩
```
