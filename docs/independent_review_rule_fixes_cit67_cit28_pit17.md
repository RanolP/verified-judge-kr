# 새로 고친 규칙의 독립 검토: cit67·cit28, pit17·nts14, cit52

검토자는 그 규칙을 옮긴 사람이 아니다. 판정은 에이전트의 것이고 사람 검토 전이다. 앞 작업의 점검 문서는 검증되지 않은 것으로 보았다. 코드·대장은 아래 커밋에서 읽었고 고치지 않았다.

| 대상 | 범위 |
|---|---|
| cit67·cit28 | `e2837b5f..65444bbe` |
| pit17·nts14 | `e79c61a5..92757198`, pit17 토지분 갈래와 기간표는 뒤에 `ddc11e0e`로 다시 봄 |
| cit52 비상장주식 감정가액 | `af523495` |

## 1. 판정

### cit28

| 규칙·쟁점 | 판정 |
|---|---|
| `DemolitionExempt` (새 규칙) | **틀림**. 면제가 사업연도 첫날만 걸쳐도 그해 전체가 빠지고, 2001~2007 사업연도에는 제외가 아예 없다(2.1) |
| 법리 `foreseen_demolition` | 맞음. 판시 [2]는 '토지만 사용할 목적'을 말하고, 신축 목적까지는 제1심 이유 ②를 대법원이 수긍한 것이다 |
| 2013두12324-1 `¬ DemolitionExempt` 전제 a4 | 애매. 결론은 맞다. 인용(b81 '사옥 신축 목적으로 취득')은 철거 예정을 말하지 않는다. 제1심의 '건물 신축 목적으로 … 취득할 때 이미 철거를 예정' 문장이 직접 받친다 |
| 2013두12324-1 `¬ Restricted` | **틀림**(범위 앞부터 있던 전제, 이번에 다시 증명한 목표에 남음). 다툰 2007. 2. 1. 변경고시가 아니라 2003. 7. 25. 조례 날짜로 증명한다(2.2) |
| 2013두12324-1 `¬ justified` | 맞음(약한 목표 표시 있음). a5는 다툰 요건 자체의 법원 판단이다 |
| 2000두4989-1 `Held ∧ RealtyBody` | 애매. 결론은 맞고 약한 목표 표시가 있다. a1은 다툰 요건의 판단 그대로다. `Held := titleValid`의 설명은 99두8107(취득 원인 무효)인데 여기 다툼은 합의해제의 소급효라 다른 물음이다 |
| 97누7219-1 `¬ JustifiedExcuse` | 맞음. 판결이 '정당한 사유'는 일반 예외가 아니라고 한다. 1968호를 1994. 1. 1. 이후 개시 사업연도부터 적용한다는 것은 96누3821 판결문으로 확인했다 |
| 97누1280-1 `¬ JustifiedExcuse` | 맞음. 같은 이유. 판결 §3 |
| 96누3821-1 내림(부분 `¬ directlyUsed ∧ GraceOver`) | 맞음. 지적고시 부분은 '원고의 주장 자체에 의하더라도'라는 가정 판단이라 대장 지침상 사실이 아니다. 원고의 자인으로 읽을지는 사람이 볼 것. 부분 명제는 `.unused`의 `RealtyBody`와 같은 말이다 |
| 99두11738-1 | 맞음. 증명은 색인만 바뀌었다. 판결은 보험사업자 법리를 제1호에만 두고 제2·4호 해당 토지는 비업무용이라고 해, 규칙의 `.unused` 한정과 맞다 |

### cit67

| 규칙·쟁점 | 판정 |
|---|---|
| `ReplacedRep` (새 술어) | 애매. 조문(2001. 8. 14. 판 §106①1 괄호 '그 자를 대표자로 하고')과 대법원이 특례규정 해당 여부를 심리한 것은 대체를 받친다. 그런데 `Chargeable`의 간주 갈래에는 걸지 않아, 대체할 임원이 있는 세계에서도 등기 대표이사 과세가 증명된다(2.3). 문언이 등기 대표자를 배제하는지는 사람이 정한다. 쓰는 곳은 2005두8030-2 하나다 |
| 2005두8030-2 `¬ ReplacedRep` | 애매. 결론은 맞다. a1(s41)은 소외 2·3만 말한다. 소외 4·5를 물리친 s44~s45가 전제에 없어 '다른 대체 임원 없음' 전체는 받치지 못한다 |
| 99두3324-3 `¬ Voided` | 애매. `¬ Voided`는 참이다(1995). 그러나 상고이유 제6점에서 다툰 위헌은 구 소득세법 §21⑤·소득세법 §20④이고 법인세법 §32⑤이 아니다. 대장 note '다툰 위헌 항변을 목표에 넣었다'는 맞지 않는다. 그 항변은 규칙이 표현하지 못한다. f5는 귀속연도 문장(s18)보다 '1995 사업연도'를 말하는 s11이 낫다 |
| 2009두2887-2 부분 되살림 | 맞음(부분). `¬ RecoveryPremised`는 a1의 되풀이다. 같은 전제로 `Chargeable`까지 나온다(2.4). 미증명으로 두는 것은 상태 기준의 선택이다 |
| 2007두20959-1 부분 줄임(`Insider`) | 맞음(표시 있음). `Outflowed`는 여전히 인정사실만으로 증명된다(2.4). 규칙이 막은 것이 아니라 목표에서 뺀 것이다 |

### pit17

| 규칙·쟁점 | 판정 |
|---|---|
| `BonusExcluded` 토지분 갈래(`.landRevaluation ∧ bonusBeforeLandClause ∧ bonusExcludedThen`, `ddc11e0e`) | 맞음. 1999. 1. 1. 괄호와 §27② 산식, 2007두10211 판시에 맞는다. `92757198`의 갈래(취득 시기 조건 없음)는 이 커밋이 고쳤다 |
| 2007두10211-1 전제 a1 `bonusExcludedThen` | 맞음(순환 아님). 목표(분할 때 액면이 취득가액에 안 든다)가 아니라 '취득 당시 의제배당에서 제외'라는 s14의 판단이다. 한 걸음 거리의 결정적 전제다: 인정사실만으로는 닫히지 않는다(t10). 취득 시기는 판결에 없어 날짜로 도출할 수 없다. `BonusExcluded`는 `weak_goals`에 있다 |
| 기간표의 재평가적립금: 1975~79 과세, 1980~90 제외, 1991~94 대통령령 법인만, 1995~98 제외, 1999~ 토지분 과세 | 맞음. 2705호 부칙 §4, 3175호 부칙 §2, 4281호 부칙 §6①, 4803호 부칙 §1① 단서(§17②는 1995. 1. 1. 시행)·§2, 5580호 부칙 §4①. 대통령령이 정하는 법인의 범위는 확인 못 함 |
| 기간표의 자본준비금: '1978. 12. 5.부터 제외' | **틀림**(문서만). 제3098호는 1978. 12. 5. 공포이나 부칙 §2가 1979. 1. 1. 이후 발생 소득분에 적용한다. `rules_notes.md`와 대조 문서(92누4116-1 행 포함)를 '1979. 1. 1. 이후 발생분'으로 고친다. Lean 코드에는 이 날짜가 없어 **내려갈 증명: 없음** |
| 대조 문서의 90누2154-1, 92누4116-1·2 '애매'(과세됐을 수 있는 취득분을 가리지 않음) | 애매에 동의. 조문으로는 과세된 전입분은 취득가액에 드는 쪽이고, 대법원은 따지지 않았다. 사람이 정한다(2.5) |
| `BonusExcluded` 일반분 갈래(`.revaluation ∧ Before 19990101`) | **틀림**. 날짜 제한이 조문에 없다(2.5) |
| 2007두10211-1 | 맞음. 원문의 '토지의 재평가차액'을 살렸다. s14는 원심 요약이고 대법원이 수긍한다 |
| 90누2154-1, 91누9886-1, 91누9916-1, 92누4116-2 | 결론과 증명 경로는 맞음. 전제의 `.revaluation`(토지분 제외)은 애매: 인용문은 '재평가적립금'만 말하고 토지분 제외를 말하지 않는다. 1999년 전에는 법적으로 차이가 없다 |

91누9916-1의 무상주는 재평가적립금 13억 원과 합병차익 1억 원을 함께 전입한 것인데 전제는 `.revaluation` 하나만 담는다(애매). 1999년 전에는 둘 다 제외라 결론은 같다.

92누4116은 이익잉여금·자본준비금·재평가적립금이 섞인 무상주를 쟁점별로 재원 하나씩 담는다. 법리가 재원별이라 문제 삼지 않았다.

### nts14 인용 보강

| 전제 | 판정 |
|---|---|
| 2001두7855-1 f1 | 맞음. 법인 명의로 신고·납부했다는 문장이 `titled`를 받친다 |
| 83누633-1 f1 | 맞음. 대법원 판단 문장이 재산관리인 자격의 처분을 말한다 |
| 94누1234-1 f4 | 맞음. 완납일은 '그 시경'이라 근사치지만 9. 15. 합의해제 뒤라는 비교는 흔들리지 않는다 |
| 97누18462-1 f2 | 애매. 늘린 인용에도 '특수관계'는 없다. s8에서 그 말은 원고 주장을 옮긴 부분에 나온다. '관계회사 대여금' 회계처리가 받치고, 다툼은 실질 발행인이다 |
| 98두17937-2 f2 | 맞음. 부과처분 확정까지 인용한다(제3자 소외 3·4는 인용 밖) |

### cit52

| 규칙·쟁점 | 판정 |
|---|---|
| `AppraisalAllowed .unlistedShare := OldDecree` | 맞음. 제15970호 §89②1 단서가 비상장주식을 빼고, 부칙 §4①은 1999. 1. 1. 이후 거래분에 적용한다. 95누5301은 감정가액 자료가 없는 것을 '시가 불분명'의 근거로 든다(그 판결의 말은 '공신력 있는 감정기관'). 1998년까지의 시행령 92개 판에는 부당행위 조항에 감정 규정이 없다 |
| 97누195-1 a2 `Market w 1412` | 애매. 결론은 맞다. a2는 다툰 '시가'를 값으로 받는 것이라 `¬ Denied`까지 거리가 한 걸음이다. '감정가액이 없거나 1412뿐'이라는 말도 함께 담는다(2.6). 판결문에 감정가액 유무가 없어 다른 전제로 바꿀 근거는 찾지 못했다 |

## 2. 재현과 고칠 방법

정리 번호의 뜻이다. 전체 코드와 출력은 2.7에 있다.

- t1a: 2003. 1. 1. 철거, 2008 사업연도. 5년은 2008. 1. 1.에 끝나는데 `¬ RealtyTarget`.
- t1b: 2013두12324 인정사실 + '철거를 예정하지 않았다' → `¬ RealtyTarget`. 5년은 2008. 10. 9.에 끝나고 양도는 2009. 1. 7.
- t2: 2005년 철거, 2006 사업연도. 제외를 보지 않고 `RealtyTarget`.
- t3: 같은 판단 전제에 `restrictedFrom := 2007-02-01` → `Restricted`.
- t4: 대체할 임원이 있어도 `Chargeable ∧ ReplacedRep`.
- t5, t5b: 2005년 사건의 일반분 재평가적립금 → `¬ BonusExcluded`. t6: 날짜가 없어도 같다. t10: 2007두10211 인정사실만으로는 `BonusExcluded`가 닫히지 않는다.
- t7: 97누195 전제에서 감정가액이 있으면 1412뿐. t8, t9: 2.4.

### 2.1 `DemolitionExempt`

조문: 시행규칙 §26⑤16. 1999. 5. 24. 판은 원칙 3년(일부 5년), 2000. 12. 30. 제173호부터 2026. 7. 1. 공포 판까지는 5년이다(`kr/법인세법/시행규칙.md` 판별 대조). 제173호의 부칙 적용례는 확인 못 함.

t1b는 판결문 사실에 평가 전제 하나를 더한 것이다. 판결문 사실만으로는 `demolitionForeseen`이 정해지지 않아 법원 반대 결론이 나오지 않는다. 이 술어가 생기면서 새로 열린 길이다.

고칠 방법: 두 술어로 나눈다. 부정 목표(`RealtyTarget`)에서 빼는 쪽은 사업연도 전체가 면제 기간 안일 때(`y*10000+1231 < d+50000`), 긍정 목표의 `¬`는 하루도 걸치지 않을 때(`d+50000 ≤ y*10000+101`)로 한다. 하한은 2001로 내리되 적용례를 확인한 뒤에 한다. 사업연도가 역년이 아니면 연도 계산이 어긋나는 것도 남는다. **내려갈 증명: 없음**(2013두12324-1은 `demolitionForeseen`으로 닫는다. 목표 식의 술어 이름만 바뀐다).

### 2.2 2013두12324-1의 `¬ Restricted`

원고가 다툰 것은 2007. 2. 1. 변경고시 뒤의 사용 금지·제한이다(제1심 원고 주장과 판단 (다)·(라)). 대법원이 수긍한 원심 판단(s12)도 '변경된 도시계획조례나 이 사건 변경고시에 의하여'라고 둘 다 묶어 배척한다. 대장은 `restrictedFrom := 2003-07-25` 하나만 넣어 '취득 전'이라는 날짜로 닫는다. 배척 이유인 '금지되는 규모의 사옥을 지을 목적이 없었다'는 전제에 없다.

고칠 방법: `restrictedFrom := 20070201`로 넣고 평가 전제 `¬ w.blocksPurpose`(s12의 '…건축이 금지되는 규모의 사옥을 신축할 목적이 있었다거나 … 볼 수 없으므로')로 닫는다. **내려갈 증명: 지금 형태의 2013두12324-1**. 고치면 같은 목표를 다시 증명할 수 있어 건수는 그대로일 것으로 본다(컴파일하지 않았다).

### 2.3 `ReplacedRep`

대체를 인정한다면: `Chargeable`의 추계·귀속불명 갈래에 `¬ ReplacedRep w`를 더한다. 사례 파일에서 등기 대표이사로 이 갈래를 쓰는 증명은 2005두8030-2뿐이고 이미 `¬ otherDeemedRep`이 있어 **내려갈 증명: 없음**(a1 보강은 별도).

### 2.4 cit67 부분 증명

t8: 2009두2887-2와 같은 전제에서 `Chargeable ∧ ¬ RecoveryPremised`가 나온다. t9: 2007두20959-1의 인정사실만으로 `Outflowed`가 나온다. 둘 다 증명됨(B.lean).

### 2.5 `BonusExcluded`의 일반분 갈래

법률 제5580호(1999. 1. 1.)부터 2026. 12. 22. 공포 판까지 §17②2 나목은 재평가적립금을 의제배당에서 빼면서 토지 재평가차액만 되돌려 넣는다. 2007두10211도 토지분을 뺀 재평가적립금 무상주는 분할 때 §27② 산식을 쓴다고 일반적으로 말한다. `.revaluation`은 정의상 토지분 제외라 날짜를 볼 이유가 없다.

t5b는 `e79c61a5` 규칙에서는 `BonusExcluded`였으니 이번 변경으로 새로 열린 것이다. `¬ BonusExcluded`는 `rules.json`의 목표는 아니다.

`ddc11e0e`에서도 `.revaluation` 갈래는 그대로라 위 판정이 선다(C.lean). 새 주석은 이 갈래가 취득 시기를 보지 않는다고 적는다.

취득 시기(사람이 정할 것). 유지하는 쪽: 대법원이 따지지 않았고, 시기를 인정한 사실이 없다. 조건을 넣는 쪽: 1975~1979년 전입분은 과세됐으므로 법원이 이익준비금에 쓴 논리대로면 취득가액에 든다. 90누2154는 1974. 4.~1980. 12. 취득이라 일부가 걸칠 수 있고, 넣으면 대조 문서 추산으로 pit17이 13→10이 된다.

따로 볼 점: 구 소득세법 §26①2 단서는 법률 제4281호(1990. 12. 31.)부터 제4803호 전까지 재평가적립금 제외를 '대통령령이 정하는 법인'의 전입으로 좁힌다. `BonusExcluded`에는 이 조건이 없다. 그 대통령령의 범위와 적용 시기는 확인 못 함. 4개 사건의 전입과 사건은 모두 그 전이라 결론에는 영향이 없다.

고칠 방법: `.revaluation`은 날짜 없이 제외한다(1991~1995년 전입분은 위 법인 요건을 먼저 확인한다). 토지분 포함 여부를 판결이 말하지 않는 4개 사건에는 '재원 미구분 재평가적립금' 값을 새로 두고 그 값에만 `Before 19990101`을 건다(토지분 갈래는 그대로). **내려갈 증명: 결론 기준으로 없음**. 90누2154-1, 91누9886-1, 91누9916-1, 92누4116-2는 전제와 증명 항을 고쳐야 한다.

### 2.6 97누195-1

t7(E.lean): 지금 전제에서 구 시행령이면 감정가액이 `[v]`일 때 `v = 1412`다.

### 2.7 전체 코드와 출력

각 블록 머리의 커밋에서 그 영역 폴더를 `git archive`로 임시 폴더에 꺼내 `Rules`와 import한 사례를 `lean -o`로 컴파일한 뒤 `lean <블록 파일>`을 실행한다.

```lean
-- A.lean (65444bbe)
import VerifiedJudgeKr.CIT.Interest.Cases.C2013Du12324
open VJK VJK.CIT.Interest VJK.CIT.Interest.Cases.C2013Du12324.I1

theorem t1a : ¬ RealtyTarget { World.base with fiscalYear := some 2008, demolishedOn := some 20030101 } :=
  fun h => h.2.2.2.2.2.2.2.2.2 ⟨rfl, id, 20030101, 2008, rfl, rfl, by decide, by decide⟩

theorem t1b (w : World) (hf : Findings w) (h : ¬ w.demolitionForeseen) : ¬ RealtyTarget w :=
  fun t => t.2.2.2.2.2.2.2.2.2 ⟨hf.f4, h, 20031009, 2008, hf.f6, hf.f5, by decide, by decide⟩

def w2 : World := { World.base with fiscalYear := some 2006, demolishedOn := some 20050101 }
theorem t2 : RealtyTarget w2 := by
  refine ⟨trivial, ?_, ⟨id, Or.inl trivial⟩, ?_, ?_, ?_, rfl, ?_, ?_, ?_⟩
  · rintro ⟨a, h, _⟩; simp [AcquiredOn, w2, World.base] at h
  · simp [Restricted, w2, World.base]
  · simp [JustifiedExcuse, w2, World.base]
  · simp [MandatoryArea, w2, World.base]
  · simp [ConstructionAsUse, w2, World.base]
  · simp [w2, World.base]
  · rintro ⟨_, _, d, y, hd, hy, h, _⟩
    simp [w2, World.base] at hd hy; omega

def w3 : World := { World.base with
  fiscalYear := some 2008, acquired := some 20030902, disposed := some 20090107,
  restriction := some .statute, restrictedFrom := some 20070201,
  demolishedOn := some 20031009, demolitionForeseen := True }
theorem t3 : Assessments w3 ∧ Restricted w3 := by
  refine ⟨⟨id, trivial, trivial, id⟩, rfl, trivial, 20030902, 20070201, 2008, rfl, rfl, rfl, by decide, by decide, ?_⟩
  exact Or.inr (Or.inr ⟨by decide, fun u h => by simp [w3, World.base] at h⟩)

#print axioms t1a
#print axioms t1b
#print axioms t2
#print axioms t3
```

```lean
-- B.lean (65444bbe)
import VerifiedJudgeKr.CIT.Disposition.Cases.C2009Du2887
import VerifiedJudgeKr.CIT.Disposition.Cases.C2007Du20959
open VJK VJK.CIT.Disposition

theorem t4 : let w : World := { position := some .registeredRep, estimated := some true, disposed := some .bonus, otherDeemedRep := True }
    Chargeable w ∧ ReplacedRep w :=
  ⟨Or.inl ⟨rfl, Or.inl rfl, rfl⟩, rfl, trivial⟩

open VJK.CIT.Disposition.Cases.C2009Du2887.I2 in
theorem t8 (w : World) (hf : Findings w) (ha : Assessments w) : Chargeable w ∧ ¬ RecoveryPremised w := by
  have p := partial_holding w hf ha
  exact ⟨Or.inr ⟨p.1, Or.inl ⟨hf.f3, Or.inl ⟨p.2.1, by simp [Received, hf.f2]⟩⟩⟩, p.2.2⟩

open VJK.CIT.Disposition.Cases.C2007Du20959.I1 in
theorem t9 (w : World) (hf : Findings w) : Outflowed w := by
  simp [Outflowed, EmployeeRetention, RealManager, Insider, hf.f1, hf.f2, hf.f3]

#print axioms t4
#print axioms t8
#print axioms t9
```

```lean
-- E.lean (af523495)
import VerifiedJudgeKr.CIT52.Cases.C97Nu195
open VJK VJK.CIT52 VJK.CIT52.Cases.C97Nu195.I1

theorem t7 (w : World) (hf : Findings w) (ha : Assessments w) (v : Int) (h : w.appraisals = [v]) (hd : OldDecree w) : v = 1412 := by
  have h0 := ha.a2
  generalize hk : (1412 : Int) = k at h0
  cases h0 with
  | comparable c hc => exact absurd hc (ha.a1 c)
  | listedClose _ g _ _ => rw [hf.f3] at g; cases g
  | listedCloseControl _ g _ _ _ _ _ => rw [hf.f3] at g; cases g
  | appraisal _ _ _ g => rw [h] at g; injection g with g _
  | appraisalAvg _ _ _ _ g _ _ _ => rw [h] at g; simp at g
  | supplementary _ _ g _ _ =>
    rcases g with g | g
    · rw [h] at g; simp at g
    · exact absurd (by simpa [AppraisalAllowed, hf.f3] using hd) g
  | rate _ g _ => simp [hf.f1] at g

#print axioms t7
```

```lean
-- C.lean (ddc11e0e)
import VerifiedJudgeKr.PIT.Dividend.Cases.C2007Du10211
open VJK VJK.PIT.Dividend

theorem excluded_no (flag : Bool) :
    ¬ BonusExcluded { World.base with date := some 20050101, bonusSource := some .revaluation, bonusBeforeLandClause := flag } := by
  rintro (h | ⟨_, h | h⟩ | ⟨h, _⟩)
  · simp [World.base] at h
  · obtain ⟨x, hx, hlt⟩ := h
    have e : (20050101 : Nat) = x := Option.some.inj hx
    subst e; exact absurd hlt (by decide)
  · obtain ⟨y, hy, _⟩ := h; simp [World.base] at hy
  · simp [World.base] at h
theorem t5 : ¬ BonusExcluded { World.base with date := some 20050101, bonusSource := some .revaluation, bonusBeforeLandClause := false } := excluded_no false
theorem t5b : ¬ BonusExcluded { World.base with date := some 20050101, bonusSource := some .revaluation, bonusBeforeLandClause := true } := excluded_no true

theorem t6 : ¬ BonusExcluded { World.base with bonusSource := some .revaluation } := by
  rintro (h | ⟨_, h | h⟩ | ⟨h, _⟩)
  · simp [World.base] at h
  · obtain ⟨x, hx, _⟩ := h; simp [World.base] at hx
  · obtain ⟨y, hy, _⟩ := h; simp [World.base] at hy
  · simp [World.base] at h

open VJK.PIT.Dividend.Cases.C2007Du10211.I1 in
/-- 인정사실만으로는 닫히지 않는다: '취득 당시 제외'를 거짓으로 두면 부정이 선다. -/
theorem t10 : ∃ w, Findings w ∧ ¬ BonusExcluded w := by
  refine ⟨{ World.base with bonusSource := some .landRevaluation, bonusBeforeLandClause := true }, ⟨rfl, rfl⟩, ?_⟩
  rintro (h | ⟨h, _⟩ | ⟨_, _, h⟩)
  · simp [World.base] at h
  · simp [World.base] at h
  · exact h

#print axioms t5
#print axioms t5b
#print axioms t6
#print axioms t10
```

출력(`A/B/C/E exit`는 `lean`의 종료 코드):

```text
't1a' does not depend on any axioms
't1b' does not depend on any axioms
't2' depends on axioms: [propext, Quot.sound]
't3' depends on axioms: [propext]
A exit=0
't4' does not depend on any axioms
't8' depends on axioms: [propext]
't9' depends on axioms: [propext]
B exit=0
't7' depends on axioms: [propext]
E exit=0
't5' depends on axioms: [propext]
't5b' depends on axioms: [propext]
't6' depends on axioms: [propext]
't10' depends on axioms: [propext]
C exit=0
```

## 3. 확인 방법과 범위

- 원문: 위 표에 나온 판결(cit28, cit67, pit17, nts14, 97누195, 95누5301)의 대법원 판결 파일을 읽었다. 2013두12324는 제1심도 읽었다(긴 줄 일부는 잘라 읽었다).
- 조문: `LEGALIZE_KR`의 법인세법 시행령·시행규칙, 소득세법의 해당 조 판별 대조. 구 소득세법 §26은 1998년까지의 판과 제2705·3098·3175·4281·4803·5580호 부칙을 대조했다. 확인 못 한 것: 시행규칙 제173호 적용례, 구 `§94의2` 괄호의 판별 문언, 위 2.5의 대통령령 범위.
- 컴파일: 각 커밋의 파일을 `mktemp -d "$TMPDIR/vjk.XXXXXX"`에 `git archive`로 꺼내 `lean -o`로 모듈별 컴파일했다. cit28 66개, cit67 64개(`65444bbe`), pit17 23개(`92757198`, `ddc11e0e` 각각)의 사건 파일 전부와 바뀐 nts14 5개, cit52 3개가 컴파일 실패 0. 반례 정리는 `#print axioms`에 `sorryAx`가 없다(`propext`, `Quot.sound`뿐이거나 공리 없음).
- 하지 않은 것: 전체 `lake build`, `scripts/` 실행, 대장에서 Lean을 다시 생성해 대조하기, 바뀌지 않은 규칙의 검토.

## 고친 결과 (pit17, merge `31b2df9e` 위)

위 1절의 pit17 '틀림' 두 건을 고쳤다. 위 판정 표는 고치기 전 상태의 기록이다. cit28·cit67·gift 항목은 이번 범위가 아니다.

| 지적 | 조치 |
|---|---|
| 일반분 재평가적립금의 `1999 전` 제한(2.5) | 뺐다. 판결이 토지분 여부를 말하지 않는 5개 쟁점(90누2154-1, 91누9824-1, 91누9886-1, 91누9916-1, 92누4116-2)은 `revaluationUnspecified`로 옮겼다 |
| 자본준비금 제외 시작 '1978. 12. 5.' | `rules_notes.md`, `README.md`, 시행일 대조 문서를 1979. 1. 1. 이후 발생분으로 고쳤다 |

- 바뀐 증명 5건(90누2154-1, 91누9886-1, 91누9916-1, 92누4116-2의 전제 값과 증명 항, 2007두10211-1의 증명 항), 부분 증명 0건. 상태가 달라진 쟁점은 없다. 91누9824-1은 전제 값만 바뀐 미증명이다.
- 컴파일: `PIT/Dividend` 사건 파일 23개 실패 0.
- 재현: 고치기 전 `'wrong' depends on axioms: [propext]`(exit 0). 고친 뒤 같은 파일은 오류가 나고 `'wrong' depends on axioms: [propext, sorryAx]`다. `fixed`가 그 세계의 `BonusExcluded`를 공리 없이 증명한다.
- 반대 결론(`docs/pit17/repro/opposite_after.lean`, exit 0, 공리는 `propext`뿐): 인정사실이 있는 과세 방향 미증명 7건은 의제배당이 서는 세계가 있다. 91누9824-1은 인정사실만으로 `BonusExcluded`와 그 부정이 모두 가능하다. 2003두9596-1·93누12961-1은 인정사실이 없다. 2012두8977-1·2013두21038-2(비과세 방향)는 지급자가 조합 지분이라 `Dividend`가 설 수 없어 반대 결론이 나오지 않는다(`¬ Dividend`가 공허한 것은 앞에서부터 미증명 사유다). 판단 전제가 없는 증명은 인정사실만으로 목표가 서므로 반대 결론이 나오지 않는다. 판단 전제를 받는 2007두10211-1, 2003두1059-2, 2018두128-2는 판단을 빼면 반대 세계가 있다(이번에 새로 열린 것은 아니다).
- 재원 미구분 적립금은 1999년 뒤 `revaluationNonLand`가 거짓인 세계에서 `¬ BonusExcluded`가 선다(`unspecified_open`). 토지분일 수 있어 막지 않았다. 날짜로 이 갈래를 세우는 4건은 모두 1999년 전이다.
- 남은 것은 `docs/pit17/rules_notes.md`의 '사람이 정할 것' 표에 있다.
- 하지 않은 것: 전체 `lake build`, 원심 판결문 대조, 1975~1979년·1991~1994년 조건의 규칙 반영.
