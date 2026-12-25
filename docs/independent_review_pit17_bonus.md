# pit17 `BonusExcluded` 고침 독립 검토 (2026-12-25, ct_93588933)

대상: `git diff 31b2df9e 69cd670a`의 pit17 변경. 비교 기준(merge 커밋): `a5d57683`(충돌 없음).
규칙과 대장은 고치지 않았다. **에이전트 검토이고 사람 검토가 아니다.**

## 결과

**틀림 2.** 둘 다 자기주식 보유 법인의 초과배정(구 §26① 5호, §17② 5호)에서 난다. 다섯 증명의 결론을 뒤집는 것은 아니다.

| 물음 | 판정 |
|---|---|
| 1. 1999년 전 제한 삭제 | 삭제는 **맞음**. 의제배당이어야 할 무상주가 제외로 나오는 사건이 있음: **틀림** |
| 2. 자본준비금 제외 1979년 발생분 | **맞음** |
| 3. 판결 5건의 "재원 미구분" | 판결문이 토지분을 말하지 않음 **맞음**. 전입 시기에 따라 결론이 갈리는 것 **애매**. 새 값이 자기주식 규칙에서 빠짐 **틀림** |
| 4. 증명 5건 | 90누2154-1, 91누9886-1, 91누9916-1, 92누4116-2 **맞음**(약한 목표). 2007두10211-1 **애매** |
| 5. 미증명 쟁점의 반대 결론 | 없음: **맞음** |

## 1. 1999년 전 제한

조문: 법률 제5580호부터의 §17② 2호 나목은 "자산재평가법에 의한 재평가적립금(…토지의 재평가차액에 상당하는 금액을
제외한다)"이고 날짜 제한이 없다. 부칙 §4①은 "이 법 시행 후 최초로 자본에 전입하는 분부터"다. 2009년 말 판
(`25b94178e5f`)과 지금 판도 같은 모양이다. 토지분이 아닌 것으로 확정된 `.revaluation`에 1999년 전 제한을 둘 근거가 없다.

제외로 나오는 사건:

- **틀림(반례 `t`).** 자기주식 보유 법인이 재평가적립금을 전입해 지분비율이 늘어난 몫은 제5호로 의제배당이다.
  2005년의 그런 세계에서 `BonusExcluded t`와 그 전입의 `DeemedDividend`가 함께 증명된다. `BonusExcluded`는
  초과배정 여부를 보지 않는다. 고치기 전 갈래는 2005년에 서지 않았다(`old_arm_false`). 그러므로 1999년 뒤 구간의
  이 모순은 이번에 생겼다. 1991~1998년과 자본준비금 갈래에는 전부터 있었다.
- 조문상 반례지만 컴파일로 보일 수 없는 것: 1975~1979년 전입분, 1991~1994년 비지정 법인 전입분을 1999년 뒤
  합병·감자에서 다루면 이제 제외로 나온다(전에는 날짜 때문에 안 나왔다). `World`에 무상주 전입일 칸이 없다.
  docstring은 이 두 구간을 "담지 않았다"고 적어 두었다.

## 2. 자본준비금 제외 시작

제3098호(`2b9a883603b`, 1978. 12. 5. 공포)가 §26① 2호에 "상법 제459조의 규정에 의한 자본준비금을 자본에 전입하는
경우는 제외한다"를 넣었다. 부칙 §1은 공포한 날 시행, §2는 "1979년 1월 1일 이후 최초로 발생하는 소득분부터"다.
"1979년 발생분"은 이 적용례와 맞다. 여기서 소득은 전입으로 생기는 의제배당이다.

함께 확인: 재평가적립금 제외는 제3175호(1980. 1. 1. 이후 발생분), 지정법인 한정은 제4281호(1991)부터다.
제4803호는 일반 시행일이 1996. 1. 1.이지만 부칙 §1 단서가 §17②를 1995. 1. 1. 시행으로 하므로
"1991~1994"도 맞다.

## 3. "재원 미구분"

**토지분: 맞음.** 90누2154, 91누9824, 91누9886, 91누9916, 92누4116의 대법원 판결문을 읽었다. "자산재평가적립금" 또는
"재평가적립금"이라고만 하고 토지분인지 말하지 않는다. 1999년 전 사건에서는 토지분 여부로 제외 결론이 갈리지 않는다.

**전입 시기: 애매.** 결론을 가르는 것은 토지분보다 전입 시기다.

- 90누2154-1: 판결문은 1974. 4.부터 1980. 12.까지 사이에 무상주를 받았다고 한다. 1975~1979년 전입분이면 당시
  재원 제외가 없어(제2705호, 부칙 §4) 전입 때 과세 대상이었다.
- 92누4116-2(1986년 합병): 전입일 인정이 없다. 92누4116-1(자본준비금)도 1979년 전 전입분일 수 있다.
- 91누9886-1(1982. 11. 16. 전입)과 91누9916-1(1988. 7. 22. 전입)은 판결문의 전입일이 제외 시기라 결론이 선다.
  91누9916의 합병차익 1억 원은 전제에서 빠졌지만 1988년에는 자본준비금이라 결론이 같다.
- 반례가 아니라 증인 `v`: 1978년 합병이면 1975~1977년 전입분이어도 제외가 증명된다. 법원이 시기를 따지지 않았고
  `rules_notes.md`가 '사람이 정할 것'으로 남겼으므로 틀림으로 세지 않는다.

**새 값의 누락: 틀림(반례 `u`).** `DeemedDividend.treasury`의 재원은 `capitalReserve ∨ revaluation`뿐이라
`revaluationUnspecified`가 빠졌다. 토지분이든 아니든 초과배정분은 1991년부터 의제배당인데, 1993년 세계 `u`에서는
제외가 증명되고 의제배당은 **부정이 증명된다**. 다섯 사건에는 자기주식 사실이 없어 지금 증명에는 영향이 없다.
(`landRevaluation`도 빠져 있는데 이번 변경 전부터다.)

## 4. 증명 5건

다섯 건 모두 법원이 과세를 지지했고 목표 `BonusExcluded w`(액면가액이 취득가액에 안 든다)는 같은 방향이다.

| 증명 | 판정 | 근거 |
|---|---|---|
| 90누2154-1 | 맞음 | 전제는 재원과 소각일. 결론이 들어 있지 않다. 시기 문제는 3 |
| 91누9886-1 | 맞음 | 재원과 합병일 |
| 91누9916-1 | 맞음 | 재원과 합병일 |
| 92누4116-2 | 맞음 | 재원과 합병일. 시기 문제는 3 |
| 2007두10211-1 | 애매 | 판단 전제 `bonusExcludedThen`("그 취득 당시에 의제배당의 대상에서 제외되었으므로")이 목표의 실질이다. 빼면 반대 세계가 있다(`opposite_after.lean`의 `a_2007`). 전제로 밝혀 두기는 했다 |

맞음 네 건도 재원과 날짜에서 규칙 한 걸음이고 목표가 결론 전체(의제배당 성립)가 아닌 약한 목표다.

## 5. 미증명 쟁점

`31b2df9e..69cd670a`에서 규칙 변경은 `Source`, `World.revaluationNonLand`, `BonusExcluded`뿐이고 `DeemedDividend`와
`Dividend`는 그대로다. 미증명 12건 중 인정사실에 무상주 재원이 있는 것은 91누9824-1 하나다(대장 확인).
91누9824-1은 인정사실만으로 `BonusExcluded`도 그 부정도 나오지 않는다(`u_91`). `opposite_after.lean`은 exit 0이고
공리는 모두 `[propext]`다. 이 파일이 다루지 않는 비과세 방향 2건(2012두8977-1, 2013두21038-2)은 관련 정의가
바뀌지 않았다.

## 반례

`lake build VerifiedJudgeKr.PIT.Dividend.Cases` 뒤 `lake env lean <파일>`: exit 0, `sorryAx` 없음.

```lean
import VerifiedJudgeKr.PIT.Dividend.Cases
open VJK VJK.PIT.Dividend

/-- 2005년, 자기주식 보유 법인의 재평가적립금(토지분 제외) 전입으로 지분비율 증가분을 받은 주주. -/
def t : World :=
  { World.base with
    date := some 20050101, holder := true, bonusShares := true, treasuryHeld := true,
    overProRata := true, bonusSource := some .revaluation }

-- 조문(제17조 제2항 제5호)상 의제배당이어야 할 무상주가 '제외'로도 증명된다.
theorem excluded : BonusExcluded t := Or.inr (Or.inl rfl)

theorem deemed : DeemedDividend { t with event := some .capitalization, source := t.bonusSource } :=
  .treasury .revaluation rfl rfl rfl rfl (Or.inr rfl) (Or.inr rfl) (Or.inl ⟨_, rfl, by decide⟩)

-- 고치기 전 재평가적립금 갈래(Before w 1999)는 이 세계에서 서지 않았다.
theorem old_arm_false : ¬ (t.bonusSource = some .revaluation ∧ Before t 19990101) := by
  rintro ⟨_, (⟨x, hx, h⟩ | ⟨y, hy, _⟩)⟩
  · simp [t, World.base] at hx; subst hx; exact absurd h (by decide)
  · simp [t, World.base] at hy

/-- 1993년 같은 사실, 재원만 '토지분 미구분'. 제외는 증명되고 제5호 의제배당은 증명할 수 없다. -/
def u : World := { t with date := some 19930101, bonusSource := some .revaluationUnspecified }

theorem u_excluded : BonusExcluded u :=
  Or.inr (Or.inr (Or.inl ⟨rfl, Or.inl (Or.inl ⟨_, rfl, by decide⟩)⟩))

theorem u_not_deemed : ¬ DeemedDividend { u with event := some .capitalization, source := u.bonusSource } := by
  intro h
  cases h with
  | reduction _ hc _ => simp [Cancellation, u, t, World.base] at hc
  | capitalization s _ _ hs ha _ =>
    simp [u] at hs; subst hs; simp [AlwaysTaxable] at ha
  | exchange _ he _ => simp at he
  | treasury s _ _ _ hs ha _ _ =>
    simp [u] at hs; subst hs; simp at ha

/-- 시기: 1978년 합병. 구주의 무상주가 1975~1977년 재평가적립금 전입분이어도 '제외'가 선다(World에 전입일 칸이 없다). -/
def v : World :=
  { World.base with date := some 19780101, event := some .merger,
                    bonusSource := some .revaluationUnspecified }

theorem v_excluded : BonusExcluded v :=
  Or.inr (Or.inr (Or.inl ⟨rfl, Or.inl (Or.inl ⟨_, rfl, by decide⟩)⟩))

#print axioms excluded
#print axioms deemed
#print axioms old_arm_false
#print axioms u_excluded
#print axioms u_not_deemed
#print axioms v_excluded
```

## 하지 않은 것

- `scripts/ledger/build.py` 재생성 대조, 전체 `lake build`.
- 판결이 인용한 다른 판결(91누1462, 92누3397 등)과 원심 확인.
- 1975년 전 소득세법의 자본전입 과세 확인.
- 시행령은 §27② 문언을 판결문 인용과 `rules_notes.md`로만 보았고, 1991~1994년 지정법인 목록은 확인하지 않았다.

## 사람이 정할 것

- `BonusExcluded`에 초과배정분 예외를 둘지, `treasury`에 `revaluationUnspecified`(와 `landRevaluation`)를 넣을지.
- 무상주 전입 시기를 규칙에 담을지(`rules_notes.md`의 둘째 물음과 같다).

## 고친 결과 (2026-12-25, ct_93588933)

**이 수정은 검토한 에이전트가 직접 고쳤고 독립 검토를 받지 않았다. 사람 검토도 아니다.** 비교 기준은 `c93ff198`.
위 '반례' 절의 코드는 고치기 전 규칙에서만 컴파일된다.

| 고칠 것 | 결과 |
|---|---|
| 1. 초과배정분의 '제외' — 재평가적립금 두 갈래(`revaluation`, `revaluationUnspecified`) | **고침** |
| 1. 같은 문제 — 자본준비금 갈래 | **안 고침.** 92누4116-1이 내려간다 |
| 1. 같은 문제 — 토지 재평가차액 갈래 | **안 고침.** 2007두10211-1이 내려간다 |
| 2. `treasury`의 재원 | **고침** |

### 조문 근거

- 시기: 초과배정 의제배당(구 §26① 5호)은 법률 제4281호가 넣었고 부칙 §6①이 "이 법 시행후 최초로 자본 또는 출자에의
  전입을 결정함으로써 발생하는 것부터"(1991. 1. 1.) 적용한다. §17② 5호(제4803, 5580호 판)도 같은 요건이다.
- 재원: 조문은 "제2호 단서의 규정에 의한 자본전입"이라 한다. 단서의 재원은 자본준비금과 재평가적립금이다. 토지
  재평가차액은 1999. 1. 1. 전(제5580호 전)에는 단서 안이라 넣었고, 뒤에는 본문 과세라 넣지 않았다
  (`capitalization`이 받는다). 토지분 미구분은 토지분이면 본문, 아니면 제5호로 어느 쪽이든 의제배당이라 날짜 없이 넣었다.

### 바꾼 것

- `BonusExcluded`의 재평가적립금 두 갈래에 `Before w 1991. 1. 1. ∨ ¬(treasuryHeld ∧ OverAllotted)`를 붙였다.
- `treasury`의 재원에 `revaluationUnspecified`, `landRevaluation`(1999. 1. 1. 전)을 넣었다.
- 증명 항만 바꾼 사건 6건: 90누2154, 91누9886, 91누9916, 92누4116, 2007두10211, 2003두7224. 전제·목표·상태는 그대로다.
- `rules.json`의 `statutes`에 위 두 근거를 넣었다. `repro/opposite_after.lean`, `bonus_excluded_after.lean`은 새 정의
  모양에 맞게 증명 항만 고쳤다.

### 남은 것과 되돌린 까닭

모든 갈래에 조건을 붙인 시험 빌드에서 92누4116-1과 2007두10211-1의 조건이 인정사실에서 나오지 않았다. 둘 다 전제에
날짜가 없다. 그래서 두 갈래는 되돌렸고, 아래 `c_both`, `l_both`처럼 '제외'와 의제배당이 함께 선다. `l`은 판단 전제
`bonusExcludedThen`(그때 제외됐다)과 초과배정 사실이 서로 어긋나는 세계다.

전입일 칸이 없어 사건 날짜로 본다. 1991년 전 전입분을 1991년 뒤 초과배정 사실과 함께 적으면 '제외'가 증명되지
않는다(틀린 결론이 나는 것은 아니다).

### 검증

- 증명·부분 증명: 전 13·3, 후 13·3(미증명 12). 내려간 것 0.
- `build.py`로 pit17 전 사건 재생성: 차이 없음. `lake build VerifiedJudgeKr.PIT.Dividend.Cases` 통과.
- `opposite_after.lean` exit 0, 공리 `[propext]`. 미증명 쟁점에서 새로 서는 반대 결론 없음.
- 고치기 전 `t_both`, `u_both`는 exit 0, 고친 뒤에는 exit 1. 아래 코드는 고친 뒤 exit 0이다.

```lean
import VerifiedJudgeKr.PIT.Dividend.Cases
open VJK VJK.PIT.Dividend

def t : World :=
  { World.base with date := some 20050101, holder := true, bonusShares := true, treasuryHeld := true,
                    overProRata := true, bonusSource := some .revaluation }
def u : World := { t with date := some 19930101, bonusSource := some .revaluationUnspecified }

theorem t_not_excluded : ¬ BonusExcluded t := by
  rintro (h | ⟨_, h | h⟩ | ⟨h, _⟩)
  · simp [t, World.base] at h
  · rcases h with ⟨x, hx, hlt⟩ | ⟨y, hy, _⟩
    · have e : (20050101 : Nat) = x := Option.some.inj hx
      subst e; exact absurd hlt (by decide)
    · simp [t, World.base] at hy
  · exact h ⟨rfl, Or.inr rfl⟩
  · simp [t, World.base] at h

theorem u_deemed : DeemedDividend { u with event := some .capitalization, source := u.bonusSource } :=
  .treasury .revaluationUnspecified rfl rfl rfl rfl (Or.inr (Or.inr (Or.inl rfl))) (Or.inr rfl)
    (Or.inl ⟨_, rfl, by decide⟩)

theorem u_not_excluded : ¬ BonusExcluded u := by
  rintro (h | ⟨_, h | h⟩ | ⟨h, _⟩)
  · simp [u, t, World.base] at h
  · rcases h with ⟨x, hx, hlt⟩ | ⟨y, hy, _⟩
    · have e : (19930101 : Nat) = x := Option.some.inj hx
      subst e; exact absurd hlt (by decide)
    · simp [u, t, World.base] at hy
  · exact h ⟨rfl, Or.inr rfl⟩
  · simp [u, t, World.base] at h

-- 남은 것: 자본준비금·토지 재평가차액 갈래
def c : World := { t with bonusSource := some .capitalReserve }
theorem c_both : BonusExcluded c ∧ DeemedDividend { c with event := some .capitalization, source := c.bonusSource } :=
  ⟨Or.inl rfl, .treasury .capitalReserve rfl rfl rfl rfl (Or.inl rfl) (Or.inr rfl) (Or.inl ⟨_, rfl, by decide⟩)⟩

def l : World :=
  { t with date := some 19950101, bonusSource := some .landRevaluation,
           bonusBeforeLandClause := true, bonusExcludedThen := True }
theorem l_both : BonusExcluded l ∧ DeemedDividend { l with event := some .capitalization, source := l.bonusSource } :=
  ⟨Or.inr (Or.inr ⟨rfl, rfl, trivial⟩),
    .treasury .landRevaluation rfl rfl rfl rfl (Or.inr (Or.inr (Or.inr ⟨rfl, Or.inl ⟨_, rfl, by decide⟩⟩)))
      (Or.inr rfl) (Or.inl ⟨_, rfl, by decide⟩)⟩

#print axioms t_not_excluded
#print axioms u_deemed
#print axioms u_not_excluded
#print axioms c_both
#print axioms l_both
```

### 사람이 정할 것

- 92누4116-1과 2007두10211-1의 전제에 날짜를 더할지. 더하면 두 갈래에도 같은 조건을 붙일 수 있다. 92누4116의
  합병일은 판결문에 있다(1986. 12. 31.). 2007두10211은 이번에 날짜 문장을 확인하지 않았다.
- 무상주 전입 시기를 규칙에 담을지.
