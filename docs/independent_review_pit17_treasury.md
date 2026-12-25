# pit17 무상주 고침(`ec400cc8`) 독립 검토 (2026-12-25, ct_517cd6a6)

대상: `ec400cc8`이 고친 `BonusExcluded`와 `DeemedDividend.treasury`. 병합 커밋 `b92745d2`(충돌 없음).
규칙·대장은 고치지 않았다. **에이전트 검토이고 사람 검토가 아니다.** 조문은 LEGALIZE_KR의 `kr/소득세법/법률.md` 각 판을 읽었다.

## 결과

| 물음 | 판정 |
|---|---|
| 1. 부칙·조문 문언(전입 결정분 기준) | **맞음** |
| 1. 전입 사건의 1991. 1. 1. 경계 앞뒤 | **맞음** |
| 1. 1991년 전 전입분을 뒤 사건에서 다루는 경우 | **틀림 1**: `¬ BonusExcluded`가 증명된다 |
| 2. `treasury`의 두 재원과 1991·1999 경계 | **맞음** |
| 3. 92누4116의 날짜 문장 | 결의일은 없음, 합병일은 **있음**(s7) |
| 3. 2007두10211의 날짜 문장 | 대법원·원심에 결의일·분할일 **없음**. 1심은 **확인 못 함**(캐시에 없음) |
| 3. 자본준비금 갈래를 남긴 것 | **틀림 2**: '제외'와 의제배당이 함께 선다. 증명을 잃지 않고 고칠 수 있다 |
| 4. 두 갈래 밖의 겹침 | 셋째 갈래는 없음(**맞음**). 토지분 갈래 안에 1999년 뒤 `capitalization` 경로가 하나 더 있다 |
| 4. 증명 13건의 반대 결론 | 서지 않음(**맞음**) |

## 1. 1991년 경계와 초과배정 조건

### 조문 (맞음)

- 제4281호(`696974e1dca`) 부칙 제6조 제1항: 제26조 제1항 제2호·제5호의 개정규정은 "이 법 시행후 최초로 자본 또는 출자에의
  전입을 결정함으로써 발생하는 것부터" 적용한다. 부칙 제1조의 시행일은 1991. 1. 1.이다. 기준은 **전입 결정**이다.
- 같은 판 §26① 5호: "제2호 단서의 규정에 의한 자본전입"에서 자기주식 몫을 다른 주주가 배정받은 경우.
  직전 판(`519e7483de1`)의 5호는 비상장주식 양도의 유보이익 증가액으로 다른 내용이고, 초과배정 의제배당은 4281호가 넣었다.
- 제4803호(`f097fcef207`)·5031호(`27bb64ad384`)·5580호(`63f711600e1`)의 §17② 5호도 "제2호 단서"의 전입을 요건으로 한다.

### 전입 사건 (맞음)

`excl_1990`, `not_excl_1991`, `not_deemed_1990`, `deemed_1991`: 1990. 12. 31. 전입은 '제외'가 서고 의제배당의 부정이 서며,
1991. 1. 1. 전입은 '제외'의 부정과 의제배당이 선다. 두 재원(`revaluation`, `revaluationUnspecified`) 모두 같다.

### 뒤 사건 (틀림 1)

`World.date`는 지금 문제 된 사건일이고 전입 결정일 칸이 없다. 1990년에 전입한 무상주를 1995년 합병에서 다루면,
당시 조문으로는 재평가적립금 전입이 과세 제외이고 5호도 없었으므로 '제외'가 맞다. 그런데 사실만으로 `¬ BonusExcluded`가
증명된다(`m_forall`, `m_not_excluded`, `m_not_excluded'`). 고치기 전 갈래는 같은 세계에서 '제외'였다(`m_old_arm`).
이번 고침에서 생겼다. `ct_93588933`의 "틀린 결론이 나는 것은 아니다"는 맞지 않는다.

지금 대장에서 이 때문에 틀린 증명은 없다(1991년 뒤 사건이면서 초과배정 사실이 있는 '제외' 증명이 없다).

**고칠 방법:** 평가 필드 `bonusBefore1991 : Prop`("문제 된 무상주의 전입 결정이 1991. 1. 1. 전")을 두고 조건을
`Before w 19910101 ∨ (w.event ≠ some .capitalization ∧ w.bonusBefore1991) ∨ ¬ (w.treasuryHeld = true ∧ OverAllotted w)`로 한다.
전입일 값 칸(`Option Date`)만 더하면 빈 값에서 다시 부정이 서므로 부족하다.
**내려가는 증명 0**(복사본에서 `lake build VerifiedJudgeKr.PIT.Dividend.Cases` 통과). 고친 뒤 `m_open`(사실과 '제외'가 양립),
`cap_1995`(전입 자체가 1995년이면 여전히 '제외' 아님).

## 2. `treasury`의 두 재원 (맞음)

- `revaluationUnspecified`: 갈래에 `Since w 19910101`이 있어 1991년 전에는 서지 않는다(`not_deemed_1990`). 날짜 조건을
  따로 두지 않은 것은 맞다. 토지분이 아니면 5호이고, 토지분이면 1999년 전에는 5호, 뒤에는 2호 본문이라 어느 쪽이든 의제배당이다.
- `landRevaluation`의 1999년 경계: 5580호 §17② 2호 나목이 토지분을 단서에서 빼고, 부칙 제4조 제1항이 "이 법 시행후
  최초로 자본에 전입하는 분부터" 적용한다. `land_1998`(treasury), `land_1999`(capitalization).
- 덧붙임(틀림으로 세지 않음): 1999년 뒤 토지분은 `capitalization`만 받고 이 갈래는 `bonusShares = true`를 요구한다.
  초과배정 사실만 적고 `bonusShares`를 비우면 의제배당이 나오지 않는다.

## 3. 남긴 두 갈래와 판결의 날짜

두 원문의 sha256은 대장 `source_sha256`과 같다.

**92누4116** (`세무/대법원/대법원_1992-11-10_92누4116.md`)
- 자본전입 결의일을 말하는 문장은 없다. s11의 "그 자본전입을 결정한 날"은 날짜 없는 법리다.
- 합병일은 s7에 있다. 전제로 넣을 수 있는 인용: **s7 "1986. 12. 31. 소외 진흥요업 주식회사(이하 피합병회사라고 한다)를
  흡수합병하면서"** → `w.date = some 19861231`. 구주의 무상 취득은 합병 전이므로 전입도 1991년 전이다.
  같은 사건의 92누4116-2는 이미 이 날짜를 전제로 쓴다.

**2007두10211** (`세무/대법원/대법원_2009-06-11_2007두10211.md`)
- 결의일·분할일 문장이 없다. 본문의 날짜는 법령 개정일과 인용 판례의 선고일이다.
- s14 "…부분이 시행되기 전에 소외 주식회사가 토지의 재평가차액에 상당하는 재평가적립금을 자본에 전입함으로써 취득한
  것"은 1999. 1. 1. 전이라는 것만 말하고 1991년 전인지는 말하지 않는다.
- 원심(서울고법 2006누10780)에도 전입일·분할일이 없다. 1심(2005구합39379)은 캐시에 없어 보지 못했다.

**자본준비금 갈래 (틀림 2).** `c_both`: 1993년 자기주식 초과배정에서 '제외'와 그 전입의 의제배당이 함께 선다. 실제 사건
2005두8924-2의 전제를 '무상주 재원'으로 읽어도 '제외'가 선다(`also_excl`). "날짜 인정이 없어 92누4116-1이 내려간다"는
이유는 위 s7 때문에 성립하지 않는다.
**고칠 방법:** 자본준비금 갈래에도 1의 조건을 붙이고 92누4116-1에 s7 날짜 전제를 더한다. **내려가는 증명 0**(복사본에서 확인).
날짜 전제 없이 조건만 붙이면 **1**(92누4116-1).

**토지 재평가차액 갈래 (틀림으로 세지 않음).** 겹침은 판단 전제 `bonusExcludedThen`(취득 때 제외)과 서로 어긋나는 사실
(1991년 뒤 초과배정, 또는 1999년 뒤 전입 사건)을 함께 둔 세계에서만 난다. 같은 조건을 붙이면 **1**(2007두10211-1)이 내려간다.

## 4. 겹침 전수와 반대 결론

`overlap`: `incomeYear = none`(날짜와 어긋나지 않음)이고 감자 사실이 없는 모든 세계에서, `BonusExcluded`와 그 무상주
전입의 `DeemedDividend`가 함께 서면 다음 중 하나다.

1. 자본준비금 ∧ 자기주식 초과배정 ∧ 1991년 이후 (틀림 2)
2. 토지분 ∧ `bonusExcludedThen` ∧ (1991~1998년 초과배정, 또는 **1999년 뒤 `capitalization`** ∧ `bonusShares`)

`ct_93588933`의 `l_both`는 2의 앞쪽이고, 뒤쪽 증인은 `l2_both`다. 재평가적립금 두 갈래에는 겹침이 없다.
`date`와 `incomeYear`가 서로 다른 때를 말하는 세계는 `Before`와 `Since`가 함께 서는데, 모순된 사실이라 뺐다.

증명 13건(`opp.lean`):
- '제외' 증명 6건(90누2154-1, 91누9886-1, 91누9916-1, 92누4116-1·-2, 2007두10211-1): 모든 세계에서 `¬ BonusIncluded`.
- 92누4116-3(`BonusIncluded`): 모든 세계에서 `¬ BonusExcluded`. 모델에서 `DeemedDividend`·`Dividend`·`CostUpheld`도 거짓.
- 나머지 6건(2003두1059-2, 2003두7224-1, 2005두8924-2, 2018두128-2, 2026두30733-1, 2026두31230-1): 전제를 만족하면서
  `BonusIncluded`가 거짓인 세계가 있다.
- 의제배당 증명의 전입을 '제외'로 다시 읽기: 2003두7224-1(`incomeYear = none`일 때)·2026두30733-1은 '제외' 부정,
  2005두8924-2는 '제외'가 선다(틀림 2의 실제 사건).

부분 증명 3건의 반대 결론은 시험하지 않았다.

## 하지 않은 것

- 전체 `lake build`, `build.py` 재생성 대조, 시행령 §27②와 1991~1994년 지정법인 목록.
- 1991~1994년 비지정 법인의 재평가적립금 전입(문서화된 누락)은 다시 판정하지 않았다.

## 재현

`lake build VerifiedJudgeKr.PIT.Dividend.Cases` 뒤 `lake env lean <파일>`.

### boundary.lean (지금 규칙)

```lean
import VerifiedJudgeKr.PIT.Dividend.Cases
open VJK VJK.PIT.Dividend

/-- 자기주식 보유 법인의 재평가적립금 초과배정. -/
def w0 (d : VJK.Date) (s : Source) : World :=
  { World.base with date := some d, holder := true, bonusShares := true, treasuryHeld := true,
                    overProRata := true, bonusSource := some s, source := some s, event := some .capitalization }

theorem excl_1990 : BonusExcluded (w0 19901231 .revaluation) ∧ BonusExcluded (w0 19901231 .revaluationUnspecified) :=
  ⟨Or.inr (Or.inl ⟨Or.inl rfl, Or.inl (Or.inl ⟨_, rfl, by decide⟩)⟩),
   Or.inr (Or.inl ⟨Or.inr ⟨rfl, Or.inl (Or.inl ⟨_, rfl, by decide⟩)⟩, Or.inl (Or.inl ⟨_, rfl, by decide⟩)⟩)⟩

theorem not_excl_1991 (s : Source) (hs : s = .revaluation ∨ s = .revaluationUnspecified) :
    ¬ BonusExcluded (w0 19910101 s) := by
  rcases hs with rfl | rfl <;>
    simp [BonusExcluded, w0, World.base, Before, OverAllotted]

theorem not_deemed_1990 (s : Source) (hs : s = .revaluation ∨ s = .revaluationUnspecified) :
    ¬ DeemedDividend (w0 19901231 s) := by
  intro h
  cases h with
  | reduction _ hc _ => simp [Cancellation, w0, World.base] at hc
  | capitalization t _ _ ht ha _ => rcases hs with rfl | rfl <;> simp [w0] at ht <;> subst ht <;> simp [AlwaysTaxable] at ha
  | exchange _ he _ => simp [w0] at he
  | treasury _ _ _ _ _ _ _ hd => simp [Since, w0, World.base] at hd

theorem deemed_1991 : DeemedDividend (w0 19910101 .revaluation) ∧ DeemedDividend (w0 19910101 .revaluationUnspecified) :=
  ⟨.treasury .revaluation rfl rfl rfl rfl (Or.inr (Or.inl rfl)) (Or.inr rfl) (Or.inl ⟨_, rfl, by decide⟩),
   .treasury .revaluationUnspecified rfl rfl rfl rfl (Or.inr (Or.inr (Or.inl rfl))) (Or.inr rfl) (Or.inl ⟨_, rfl, by decide⟩)⟩

-- 토지 재평가차액: 1998. 12. 31.은 treasury, 1999. 1. 1.은 본문(capitalization)
theorem land_1998 : DeemedDividend (w0 19981231 .landRevaluation) :=
  .treasury .landRevaluation rfl rfl rfl rfl (Or.inr (Or.inr (Or.inr ⟨rfl, Or.inl ⟨_, rfl, by decide⟩⟩)))
    (Or.inr rfl) (Or.inl ⟨_, rfl, by decide⟩)
theorem land_1999 : DeemedDividend (w0 19990101 .landRevaluation) :=
  .capitalization .landRevaluation rfl rfl rfl
    (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, Or.inl ⟨_, rfl, by decide⟩⟩)))) rfl

/-! ### 반례: 1990년 전입분(그때 제외)을 1995년 합병에서 다루는 세계.
전입 결정일 칸이 없어 `date`는 합병일이다. -/
def m : World :=
  { World.base with date := some 19950101, event := some .merger, holder := true, treasuryHeld := true,
                    overProRata := true, bonusSource := some .revaluation }

theorem m_not_excluded : ¬ BonusExcluded m := by
  simp [BonusExcluded, m, World.base, Before, OverAllotted]
theorem m_not_excluded' : ¬ BonusExcluded { m with bonusSource := some .revaluationUnspecified } := by
  simp [BonusExcluded, m, World.base, Before, OverAllotted]
-- 고치기 전 갈래(재평가적립금 ∧ 1999년 전, 또는 재원 미구분 ∧ 1999년 전)는 같은 세계에서 섰다
theorem m_old_arm : m.bonusSource = some .revaluation ∧ Before m 19990101 := ⟨rfl, Or.inl ⟨_, rfl, by decide⟩⟩

/-! ### '제외'와 그 무상주 전입의 의제배당이 함께 서는 세계를 모두 가른다. -/
theorem overlap (w : World) (hy : w.incomeYear = none) (hc : ¬ Cancellation w)
    (hx : BonusExcluded w)
    (hd : DeemedDividend { w with event := some .capitalization, source := w.bonusSource }) :
    (w.bonusSource = some .capitalReserve ∧ w.treasuryHeld = true ∧ OverAllotted w ∧ Since w 19910101) ∨
    (w.bonusSource = some .landRevaluation ∧ w.bonusExcludedThen ∧
      ((w.treasuryHeld = true ∧ OverAllotted w ∧ Since w 19910101 ∧ Before w 19990101) ∨
       (Since w 19990101 ∧ w.bonusShares = true))) := by
  have excl : ∀ d : VJK.Date, Before w d → ¬ Since w d := by
    rintro d (⟨x, hx, h⟩ | ⟨y, h, _⟩) (⟨x', hx', h'⟩ | ⟨y', h'', _⟩)
    · rw [hx] at hx'; cases hx'; exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
    · rw [hy] at h''; cases h''
    · rw [hy] at h; cases h
    · rw [hy] at h; cases h
  cases hd with
  | reduction _ h _ =>
    rcases h with h | h
    · cases h
    · exact absurd (Or.inr h) hc
  | exchange _ h _ => simp at h
  | capitalization s _ _ hs ha hb =>
    simp at hs
    rcases hx with h | ⟨h | ⟨h, _⟩, _⟩ | ⟨h, _, ht⟩
    · rw [h] at hs; cases hs; simp [AlwaysTaxable] at ha
    · rw [h] at hs; cases hs; simp [AlwaysTaxable] at ha
    · rw [h] at hs; cases hs; simp [AlwaysTaxable] at ha
    · rw [h] at hs; cases hs; simp [AlwaysTaxable] at ha
      exact Or.inr ⟨h, ht, Or.inr ⟨ha, hb⟩⟩
  | treasury s _ _ htr hs hsrc hover hsince =>
    simp at hs
    rcases hx with h | ⟨h, g⟩ | ⟨h, _, ht⟩
    · exact Or.inl ⟨h, htr, hover, hsince⟩
    · exact g.elim (fun b => absurd hsince (excl _ b)) (fun n => absurd ⟨htr, hover⟩ n)
    · rw [h] at hs; cases hs
      simp at hsrc
      exact Or.inr ⟨h, ht, Or.inl ⟨htr, hover, hsince, hsrc⟩⟩

-- 토지분 1999년 뒤 갈래의 증인: 사건일 2000년, 무상주는 괄호 시행 전 취득
def l2 : World :=
  { World.base with date := some 20000101, holder := true, bonusShares := true,
                    bonusSource := some .landRevaluation, bonusBeforeLandClause := true, bonusExcludedThen := True }
theorem l2_both : BonusExcluded l2 ∧ DeemedDividend { l2 with event := some .capitalization, source := l2.bonusSource } :=
  ⟨Or.inr (Or.inr ⟨rfl, rfl, trivial⟩),
   .capitalization .landRevaluation rfl rfl rfl
     (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, Or.inl ⟨_, rfl, by decide⟩⟩)))) rfl⟩

#print axioms excl_1990
#print axioms not_excl_1991
#print axioms not_deemed_1990
#print axioms deemed_1991
#print axioms land_1998
#print axioms land_1999
#print axioms m_not_excluded
#print axioms m_not_excluded'
#print axioms m_old_arm
#print axioms overlap
#print axioms l2_both

/-- 반례(틀림 1): 사실만으로 부정이 나온다. 전입이 1990년이어도 걸러지지 않는다. -/
theorem m_forall (w : World) (hd : w.date = some 19950101) (hy : w.incomeYear = none)
    (hs : w.bonusSource = some .revaluation) (ht : w.treasuryHeld = true) (ho : w.overProRata = true) :
    ¬ BonusExcluded w := by
  simp [BonusExcluded, Before, OverAllotted, hd, hy, hs, ht, ho]

/-- 반례(틀림 2, 남아 있던 것): 자본준비금 초과배정은 '제외'와 의제배당이 함께 선다. -/
theorem c_both : BonusExcluded (w0 19930101 .capitalReserve) ∧ DeemedDividend (w0 19930101 .capitalReserve) :=
  ⟨Or.inl rfl, .treasury .capitalReserve rfl rfl rfl rfl (Or.inl rfl) (Or.inr rfl) (Or.inl ⟨_, rfl, by decide⟩)⟩
#print axioms m_forall
#print axioms c_both
```

```
'excl_1990' does not depend on any axioms
'not_excl_1991' depends on axioms: [propext, Quot.sound]
'not_deemed_1990' depends on axioms: [propext, Quot.sound]
'deemed_1991' does not depend on any axioms
'land_1998' does not depend on any axioms
'land_1999' does not depend on any axioms
'm_not_excluded' depends on axioms: [propext, Quot.sound]
'm_not_excluded'' depends on axioms: [propext, Quot.sound]
'm_old_arm' does not depend on any axioms
'overlap' depends on axioms: [propext]
'l2_both' does not depend on any axioms
'm_forall' depends on axioms: [propext, Quot.sound]
'c_both' does not depend on any axioms
rc=0
```

### opp.lean (지금 규칙)

```lean
import VerifiedJudgeKr.PIT.Dividend.Cases
open VJK VJK.PIT.Dividend
namespace VJK.PIT.Dividend.Cases.C2003Du1059.I2
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ Assessments w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent.1, consistent.2, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C2003Du1059.I2
namespace VJK.PIT.Dividend.Cases.C2003Du7224.I1
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C2003Du7224.I1
namespace VJK.PIT.Dividend.Cases.C2005Du8924.I2
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C2005Du8924.I2
namespace VJK.PIT.Dividend.Cases.C2007Du10211.I1
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ Assessments w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent.1, consistent.2, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C2007Du10211.I1
namespace VJK.PIT.Dividend.Cases.C2007Du10211.I1
theorem opp_C2007Du10211_I1 (w : World) (hf : Findings w) : ¬ BonusIncluded w := by
  have h1 := hf
  rintro ⟨hb, _⟩
  cases h1
  simp_all
end VJK.PIT.Dividend.Cases.C2007Du10211.I1
#print axioms VJK.PIT.Dividend.Cases.C2007Du10211.I1.opp_C2007Du10211_I1
namespace VJK.PIT.Dividend.Cases.C2018Du128.I2
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ Assessments w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent.1, consistent.2, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C2018Du128.I2
namespace VJK.PIT.Dividend.Cases.C2026Du30733.I1
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C2026Du30733.I1
namespace VJK.PIT.Dividend.Cases.C2026Du31230.I1
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C2026Du31230.I1
namespace VJK.PIT.Dividend.Cases.C90Nu2154.I1
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C90Nu2154.I1
namespace VJK.PIT.Dividend.Cases.C90Nu2154.I1
theorem opp_C90Nu2154_I1 (w : World) (hf : Findings w) : ¬ BonusIncluded w := by
  have h1 := hf
  rintro ⟨hb, _⟩
  cases h1
  simp_all
end VJK.PIT.Dividend.Cases.C90Nu2154.I1
#print axioms VJK.PIT.Dividend.Cases.C90Nu2154.I1.opp_C90Nu2154_I1
namespace VJK.PIT.Dividend.Cases.C91Nu9886.I1
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C91Nu9886.I1
namespace VJK.PIT.Dividend.Cases.C91Nu9886.I1
theorem opp_C91Nu9886_I1 (w : World) (hf : Findings w) : ¬ BonusIncluded w := by
  have h1 := hf
  rintro ⟨hb, _⟩
  cases h1
  simp_all
end VJK.PIT.Dividend.Cases.C91Nu9886.I1
#print axioms VJK.PIT.Dividend.Cases.C91Nu9886.I1.opp_C91Nu9886_I1
namespace VJK.PIT.Dividend.Cases.C91Nu9916.I1
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C91Nu9916.I1
namespace VJK.PIT.Dividend.Cases.C91Nu9916.I1
theorem opp_C91Nu9916_I1 (w : World) (hf : Findings w) : ¬ BonusIncluded w := by
  have h1 := hf
  rintro ⟨hb, _⟩
  cases h1
  simp_all
end VJK.PIT.Dividend.Cases.C91Nu9916.I1
#print axioms VJK.PIT.Dividend.Cases.C91Nu9916.I1.opp_C91Nu9916_I1
namespace VJK.PIT.Dividend.Cases.C92Nu4116.I1
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C92Nu4116.I1
namespace VJK.PIT.Dividend.Cases.C92Nu4116.I1
theorem opp_C92Nu4116_I1 (w : World) (hf : Findings w) : ¬ BonusIncluded w := by
  have h1 := hf
  rintro ⟨hb, _⟩
  cases h1
  simp_all
end VJK.PIT.Dividend.Cases.C92Nu4116.I1
#print axioms VJK.PIT.Dividend.Cases.C92Nu4116.I1.opp_C92Nu4116_I1
namespace VJK.PIT.Dividend.Cases.C92Nu4116.I2
-- 반대 결론(BonusIncluded)은 모델에서 거짓
example : ∃ w : World, Findings w ∧ ¬ BonusIncluded w :=
  ⟨model, consistent, by simp [BonusIncluded, model, World.base]⟩
end VJK.PIT.Dividend.Cases.C92Nu4116.I2
namespace VJK.PIT.Dividend.Cases.C92Nu4116.I2
theorem opp_C92Nu4116_I2 (w : World) (hf : Findings w) : ¬ BonusIncluded w := by
  have h1 := hf
  rintro ⟨hb, _⟩
  cases h1
  simp_all
end VJK.PIT.Dividend.Cases.C92Nu4116.I2
#print axioms VJK.PIT.Dividend.Cases.C92Nu4116.I2.opp_C92Nu4116_I2
namespace VJK.PIT.Dividend.Cases.C92Nu4116.I3
theorem opp_not_excluded (w : World) (hf : Findings w) : ¬ BonusExcluded w := by
  have h := hf.f1
  simp [BonusExcluded, h]
example : ∃ w : World, Findings w ∧ ¬ DeemedDividend w ∧ ¬ Dividend w ∧ ¬ CostUpheld w := by
  have nd : ¬ DeemedDividend model := by
    intro h
    cases h with
    | reduction _ hc _ => simp [Cancellation, model, World.base] at hc
    | capitalization _ _ he _ _ _ => simp [model, World.base] at he
    | exchange _ he _ => simp [model, World.base] at he
    | treasury _ _ he _ _ _ _ _ => simp [model, World.base] at he
  refine ⟨model, consistent, nd, ?_, ?_⟩
  · simp [Dividend, model, World.base]
  · simp [CostUpheld, model, World.base]
end VJK.PIT.Dividend.Cases.C92Nu4116.I3
#print axioms VJK.PIT.Dividend.Cases.C92Nu4116.I3.opp_not_excluded
-- 의제배당 증명 3건: 그 전입의 재원을 '무상주 재원'으로 읽었을 때 '제외'가 서는가
namespace VJK.PIT.Dividend.Cases.C2003Du7224.I1
-- incomeYear 칸은 인정사실에 없다. 비어 있을 때(날짜와 어긋나지 않을 때)만 부정이 선다.
theorem not_excl (w : World) (hf : Findings w) (hy : w.incomeYear = none) :
    ¬ BonusExcluded { w with bonusSource := w.source } := by
  cases hf
  simp_all [BonusExcluded, Before, OverAllotted]
end VJK.PIT.Dividend.Cases.C2003Du7224.I1
namespace VJK.PIT.Dividend.Cases.C2005Du8924.I2
theorem also_excl (w : World) (hf : Findings w) :
    DeemedDividend w ∧ BonusExcluded { w with bonusSource := w.source } :=
  ⟨holding w hf, Or.inl (by cases hf; assumption)⟩
end VJK.PIT.Dividend.Cases.C2005Du8924.I2
namespace VJK.PIT.Dividend.Cases.C2026Du30733.I1
theorem not_excl (w : World) (hf : Findings w) : ¬ BonusExcluded { w with bonusSource := w.source } := by
  cases hf
  simp_all [BonusExcluded]
end VJK.PIT.Dividend.Cases.C2026Du30733.I1
#print axioms VJK.PIT.Dividend.Cases.C2003Du7224.I1.not_excl
#print axioms VJK.PIT.Dividend.Cases.C2005Du8924.I2.also_excl
#print axioms VJK.PIT.Dividend.Cases.C2026Du30733.I1.not_excl
```

```
'VJK.PIT.Dividend.Cases.C2007Du10211.I1.opp_C2007Du10211_I1' depends on axioms: [propext]
'VJK.PIT.Dividend.Cases.C90Nu2154.I1.opp_C90Nu2154_I1' depends on axioms: [propext]
'VJK.PIT.Dividend.Cases.C91Nu9886.I1.opp_C91Nu9886_I1' depends on axioms: [propext]
'VJK.PIT.Dividend.Cases.C91Nu9916.I1.opp_C91Nu9916_I1' depends on axioms: [propext]
'VJK.PIT.Dividend.Cases.C92Nu4116.I1.opp_C92Nu4116_I1' depends on axioms: [propext]
'VJK.PIT.Dividend.Cases.C92Nu4116.I2.opp_C92Nu4116_I2' depends on axioms: [propext]
'VJK.PIT.Dividend.Cases.C92Nu4116.I3.opp_not_excluded' depends on axioms: [propext]
'VJK.PIT.Dividend.Cases.C2003Du7224.I1.not_excl' depends on axioms: [propext, Quot.sound]
'VJK.PIT.Dividend.Cases.C2005Du8924.I2.also_excl' does not depend on any axioms
'VJK.PIT.Dividend.Cases.C2026Du30733.I1.not_excl' depends on axioms: [propext]
rc=0
```

### 고침 후보 (복사본에서만)

`Rules.lean`에 적용한 치환. 인자 `f1`은 틀림 1만, `reserve`는 자본준비금 갈래까지, `land`는 토지분 갈래까지.

```python
import sys
p,variant=sys.argv[1],sys.argv[2]; t=open(p).read()
def rep(a,b):
    global t
    assert t.count(a)==1,a; t=t.replace(a,b)
rep("-- [평가] 재원을 가르지 않고 말한 그 적립금은 토지 재평가차액분이 아니다\n","-- [평가] 재원을 가르지 않고 말한 그 적립금은 토지 재평가차액분이 아니다\n  bonusBefore1991 : Prop        -- [평가] 문제 된 무상주의 전입 결정이 1991. 1. 1. 전이다\n")
rep("revaluationNonLand := False }","revaluationNonLand := False, bonusBefore1991 := False }")
OK="(Before w 19910101 ∨ (w.event ≠ some .capitalization ∧ w.bonusBefore1991) ∨\n        ¬ (w.treasuryHeld = true ∧ OverAllotted w))"
rep("(Before w 19910101 ∨ ¬ (w.treasuryHeld = true ∧ OverAllotted w))) ∨",OK+") ∨")
if variant in('reserve','both'):
    rep("  w.bonusSource = some .capitalReserve ∨\n    ((","  (w.bonusSource = some .capitalReserve ∧ "+OK+") ∨\n    ((")
if variant=='land':
    rep("w.bonusBeforeLandClause = true ∧ w.bonusExcludedThen)\n","w.bonusBeforeLandClause = true ∧ w.bonusExcludedThen ∧\n      "+OK+")\n")
open(p,'w').write(t)
```

92누4116-1에는 `f2 : w.date = some 19861231`(s7)을 더하고 증명 항을 `Or.inl ⟨hf.f1, Or.inl (Or.inl ⟨_, hf.f2, by decide⟩)⟩`로 바꿨다.

빌드 출력:

```
f1      : Build completed successfully.
reserve : error: .../C92Nu4116.lean:34:15: application type mismatch   (날짜 전제 없이)
land    : error: .../C2007Du10211.lean:41:38: application type mismatch
reserve + s7 날짜 전제 : Build completed successfully.
```

`fixed.lean` (reserve 적용 + s7 전제):

```lean
import VerifiedJudgeKr.PIT.Dividend.Cases
open VJK VJK.PIT.Dividend
-- 고친 뒤(자본준비금·재평가적립금 갈래): 1995년 합병의 사실만으로는 '제외'의 부정이 나오지 않는다
theorem m_open (s : Source) (hs : s = .revaluation ∨ s = .capitalReserve) :
    ∃ w : World, w.date = some 19950101 ∧ w.event = some .merger ∧ w.treasuryHeld = true ∧
      w.overProRata = true ∧ w.bonusSource = some s ∧ BonusExcluded w := by
  refine ⟨{ World.base with date := some 19950101, event := some .merger, treasuryHeld := true, overProRata := true, bonusSource := some s, bonusBefore1991 := True }, rfl, rfl, rfl, rfl, rfl, ?_⟩
  rcases hs with rfl | rfl
  · exact Or.inr (Or.inl ⟨Or.inl rfl, Or.inr (Or.inl ⟨by simp, trivial⟩)⟩)
  · exact Or.inl ⟨rfl, Or.inr (Or.inl ⟨by simp, trivial⟩)⟩
-- 전입 자체가 문제 된 1995년 사건은 여전히 '제외'가 아니다
theorem cap_1995 (w : World) (h : w = { World.base with date := some 19950101, event := some .capitalization, treasuryHeld := true, overProRata := true, bonusSource := some .capitalReserve, bonusBefore1991 := True }) :
    ¬ BonusExcluded w := by
  subst h; simp [BonusExcluded, World.base, Before, OverAllotted]
#print axioms m_open
#print axioms cap_1995
```

```
'm_open' depends on axioms: [propext]
'cap_1995' depends on axioms: [propext, Quot.sound]
```

## 사람이 정할 것

- 위 고침 두 가지를 반영할지.
- 토지 재평가차액 갈래의 겹침을 둘지, 2007두10211-1을 내리고 막을지.
- 무상주 전입일을 값 칸으로 담을지.
