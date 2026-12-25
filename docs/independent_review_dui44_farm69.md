# dui44 · farm69 규칙 고침 독립 검토 (2026-12-25, ct_93588933)

대상: `4ccdcfa0`의 `Crim/DrunkDriving/Rules.lean`, `PIT/Farm/Rules.lean` 고침. 비교 기준은 merge 커밋 `39930509`(충돌 없음).
규칙·대장은 고치지 않았다. 고치면 내려갈 수를 세려고 규칙을 잠깐 바꿔 빌드한 뒤 되돌렸다. **에이전트 검토이고 사람 검토가 아니다.**

## 결과: 틀림 2

| 물음 | 판정 |
|---|---|
| 1-a. dui44 세 사건의 '음주운전 아님' 고침 | **맞음** |
| 1-b. 시행일(제9580호 2009. 10. 2., 제10382호 2011. 1. 24.) | **맞음** |
| 1-c. 비슷한 길로 반대 결론이 증명되는가: 장소 요건 | **틀림** (T1) |
| 2-a. farm69 1991년 양도의 거리 재촌 불인정 | **틀림** (T2) |
| 2-b. 1990/1991, 1992. 1. 1., 1993. 1. 1. 경계 | 경계일은 **맞음** (1991년의 거리만 T2) |
| 2-c. 1993~1994년 거리 미정 | **맞음**(틀린 결론 없음). 20km로 정할 판결 인용이 있다 |
| 2-d. 구 조세감면규제법 시행령(`rsta55`) | **확인 못 함**(이번 고침에서 안 바뀜) |
| 3. 증명이 약해졌거나 전제를 맞췄는가 | 이번 고침 때문인 것은 없음: **맞음**. 전부터 있던 약점은 아래 |

## 1. dui44

- 법률 제9580호 판(`77b27d42038`)에 제148조의2가 처음 있고 제7545호 판에는 없다. 부칙 "공포 후 6개월"(2009. 4. 1. 공포)이라
  2009. 10. 2. 시행이다. 행위시법 경과규정(부칙 ②)도 있다.
- '운전'의 "도로 외의 곳을 포함한다" 괄호는 제10382호 판(`ca6e8d0c3e0`)에서 처음 보이고, 부칙 제1조 단서가 제2조 제24호를
  공포 후 6개월(2010. 7. 23. → 2011. 1. 24.)로 둔다.
- 2012도10269-1, 2014도5868-1, 2015도2798-1: 인정사실을 지키면서 `DrunkDriving`과 법원이 인정한 가중·구간이 서는 세계가
  있다(`w2012`, `w2014`, `w2015`). 그러므로 그 부정은 증명되지 않는다.

### T1. 날짜 없는 제148조의2 사건의 '도로 밖'은 여전히 거짓

`OffRoadIncluded`는 `Unmarked`를 쓰지 않아 날짜·구법 표기가 없으면 거짓이다. 도로 밖 세계 `x`에서는 0.2% 구간
(2011. 12. 9. 이후라야 선다)이 참인데 `¬ DrunkDriving`, `¬ Repeat`가 증명된다. 2011. 12. 9. 이후 행위라면 도로 밖도
음주운전이다. 세 사건에는 장소 인정이 없어 지금 대장에서 이 길로 뒤집히는 쟁점은 없다(가상 사건).

- 고칠 방법: `OffRoadIncluded`의 마지막 값을 `Unmarked w (fun d => 20110124 ≤ d)`로.
- **고치면 내려갈 증명 4건**(시험 빌드): 96도1848-1, 92도2901-1, 97도1841-1, 97도1841-2. 넷 다 행위일·구법 표기·벌칙
  전제가 없어, 벌칙이 제148조의2인 세계를 배제하지 못한다. 그러므로 고치려면 넷에 구법임을 말하는 전제(벌칙 조문 등)를
  함께 넣어야 한다. 그 문장이 판결문에 있는지는 확인하지 않았다.
- 참고: `RoadOnly`도 같은 사건에서 거짓으로 서지만 `PlaceOk`에 쓰이지 않는다.

## 2. farm69

### T2. 1991년 양도는 8km 이내면 재촌이다

구 소득세법 시행령 제14조 **제8항 제3호**(대통령령 제13194호, `5ea67047cec`): "농지로부터 **8킬로미터**이내의 거리에 있는
지역". 부칙 제3조로 1991. 1. 1. 이후 양도분에 적용한다. 제13540호(`478ac9657b9`)는 이 호를 **20킬로미터**로 바꾼 것이고
새로 넣은 것이 아니다(부칙 제5조 ①이 "제14조제8항제3호의 개정규정"이라 한다). 그런데 `NoDistanceEra`가 1991년 양도를
"거리 조문이 없던 시기"로 보아 1km에도 `¬ HomeOk`가 증명된다(`wrong1991a`, `wrong1991`, `wrong1991b`).
`Rules.lean` 주석과 `docs/farm69/versions.md`의 R4(제13194호 ⑧에 1·2호만), R4-2("3. 20km 추가")도 틀렸다.

- 고칠 방법: 1991. 1. 1.~12. 31.(제13194호 적용, 제13540호 비적용)의 `Km8Era`를 두어 `n ≤ 8`을 인정하고, 거리 조문이
  없는 시기는 1990년 이전(`ResidenceOff`)만으로 한다. `versions.md`와 주석도 고친다.
- **고치면 내려갈 증명 0건**(위 모양의 시험 패치로 `Farm.Cases` 빌드 통과, 1991년 5km에 `HomeOk` 증명됨).

### 경계와 1993~1994

- 1990. 12. 31.: 재촌 요건 없음. 1992. 1. 1.~12. 31.: 20km 인정, 21km 불인정. 1993. 1. 1.: `leaseDistance` 판단이 있어야 선다.
  제13802호 부칙 제3조(시행 후 최초 양도분)와 맞다.
- 농지임대차관리법 시행령 원문은 고친 작업이 못 찾았다고 적었고 이번에 다시 찾지 않았다. 다만 **96누17097**이 제23조 제2항 제2호를 그대로 인용한다:
  "…거주지로부터 20㎞ 이내의 거리에 소재하는 농지"(1995. 12. 22. 폐지되기 전). 93누21415도 20㎞로 적는다. 둘 다 토지초과이득세
  사건이지만 인용된 영은 같다. 1993년분을 20km로 정할 근거가 된다(사람이 정할 것).
- 제14083호(1994. 1. 1.)는 제14조 ⑧의 적용 대상에서 제3항을 뺐다. 1994년 양도분을 `pit5d`로 보는 경우의 처리는 확인 못 함.

## 3. 증명의 뜻과 전제

- `4ccdcfa0`의 고침은 두 영역의 사건 파일과 대장을 바꾸지 않았다. 새 필드 `unmarkedDate`, `leaseDistance`를 전제로 받는
  사건도 없다. 이번 고침 때문에 전제를 맞춘 것은 없다.
- 전부터 있던 약점: T1의 네 증명은 "날짜도 벌칙도 모르면 도로 밖은 포함되지 않는다"는 기본값에 기댄다. 1990년대 판결이라
  결론은 맞지만, 그 사건이 2011년 전이라는 것은 전제에 없다.
- `unmarkedDate`는 `Date`인데 `rules.json`의 `evaluative`에 넣어 인정사실에 쓰지 못하게 했다. 판단 전제로는 쓸 수 있으나 지금
  쓰는 사건은 없다.

## 재현

`lake build VerifiedJudgeKr.Crim.DrunkDriving.Cases VerifiedJudgeKr.PIT.Farm.Cases` 뒤 `lake env lean <파일>`.

### dui44

```lean
import VerifiedJudgeKr.Crim.DrunkDriving.Cases.C2012Do10269
import VerifiedJudgeKr.Crim.DrunkDriving.Cases.C2014Do5868
import VerifiedJudgeKr.Crim.DrunkDriving.Cases.C2015Do2798
open VJK VJK.Crim.DrunkDriving

/-- 벌칙 제148조의2만 알고 날짜를 모른다. 도로 밖, 0.21%, 전력 2회. -/
def x : World :=
  { World.base with penalty := some .art148_2, vehicle := some .automobile, operation := some .drove,
                    place := some .premises, bac := some 210, priorDrunk := some 2, unmarkedDate := 20150101 }

theorem x_tier : Tier x 200 := ⟨Or.inl ⟨rfl, ⟨rfl, by decide⟩⟩, _, rfl, by decide⟩

theorem x_noPlace : ¬ PlaceOk x := by
  rintro (h | h)
  · simp [OffRoadIncluded, byVersion, x, World.base] at h
  · simp [OnRoad, x, World.base] at h
theorem x_notDrunk : ¬ DrunkDriving x := not_drunk_of_not_place x x_noPlace
theorem x_notRepeat : ¬ Repeat x := by
  rintro ⟨_, h | ⟨_, h⟩⟩
  · exact x_notDrunk h
  · exact not_refusal_of_not_place x x_noPlace h

/-! 고친 세 사건: 인정사실을 지키면서 법원 쪽 결론이 서는 세계. 따라서 그 부정은 증명되지 않는다. -/
def y (m : World) : World :=
  { m with vehicle := some .automobile, operation := some .drove, place := some .road, bac := some 210,
           priorDrunk := some 2, unmarkedDate := 20150101 }

theorem y_all (m : World) (ha : m.actDate = none) (hl : m.lawBefore = none) (hp : m.penalty = some .art148_2) :
    DrunkDriving (y m) ∧ Repeat (y m) ∧ Tier (y m) 200 ∧ Tier (y m) 100 := by
  have e : Era2011 (y m) := by
    unfold Era2011 byVersion; simp only [y, ha, hl]; exact ⟨hp, by show (20111209 : Nat) ≤ max 20091002 20150101 ∧ max 20091002 20150101 < 20190625; decide⟩
  have s : Std05 (y m) := by
    unfold Std05 byVersion; simp only [y, ha, hl]; exact Or.inr ⟨hp, by show max 20091002 20150101 < 20190625; decide⟩
  have s2 : Since2011 (y m) := by
    unfold Since2011 byVersion; simp only [y, ha, hl]; exact ⟨hp, by show (20111209 : Nat) ≤ max 20091002 20150101; decide⟩
  have d : DrunkDriving (y m) :=
    ⟨⟨Or.inl rfl, Or.inl rfl, Or.inr (Or.inl rfl)⟩, 210, rfl, Or.inl ⟨s, by decide⟩⟩
  exact ⟨d, ⟨Or.inl ⟨e, 2, rfl, by decide⟩, Or.inl d⟩,
    ⟨Or.inl ⟨rfl, s2⟩, 210, rfl, by decide⟩, ⟨Or.inr (Or.inl ⟨rfl, e⟩), 210, rfl, by decide⟩⟩

open Cases.C2012Do10269.I1 in
theorem w2012 : ∃ w, Findings w ∧ DrunkDriving w ∧ Repeat w :=
  have h := y_all model consistent.f1 rfl consistent.f2
  ⟨y model, by constructor <;> simp [y, model, World.base], h.1, h.2.1⟩

open Cases.C2014Do5868.I1 in
theorem w2014 : ∃ w, Findings w ∧ DrunkDriving w ∧ Repeat w :=
  have h := y_all model consistent.f1 consistent.f2 consistent.f3
  ⟨y model, by constructor <;> simp [y, model, World.base], h.1, h.2.1⟩

open Cases.C2015Do2798.I1 in
theorem w2015 : ∃ w, Findings w ∧ DrunkDriving w ∧ Tier w 100 :=
  have h := y_all model rfl rfl rfl
  ⟨y model, by constructor <;> simp [y, model, World.base], h.1, h.2.2.2⟩

#print axioms x_tier
#print axioms x_notDrunk
#print axioms x_notRepeat
#print axioms w2012
#print axioms w2014
#print axioms w2015
```

### farm69

```lean
import VerifiedJudgeKr.PIT.Farm.Rules
open VJK VJK.PIT.Farm

def w (d : Date) : World := { World.base with basis := .pit5d, transferDate := some d }

/-- 거리 `n`km의 재촌이 `leaseDistance` 판단 없이 거짓임을 1991·1992년에 보이는 보조 정리. -/
theorem no_km (d : Date) (n : Nat) (h1 : ¬ d < 19910101) (h3 : d < 19920101 ∨ 20 < n) :
    ¬ HomeOk (w d) (.km n) := by
  rintro (h | h | h | ⟨m, hm, h⟩)
  · rcases h with ⟨t, ht, hl⟩
    have e : d = t := Option.some.inj ht
    exact h1 (e ▸ hl)
  · cases h
  · cases h
  · cases hm
    rcases h with ⟨⟨_, _, hb, _⟩, hn⟩ | ⟨_, hno, hlease⟩
    · rcases h3 with h3 | h3
      · exact hb ⟨d, rfl, h3⟩
      · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h3 hn)
    · exact hlease

-- 1990. 12. 31.: 재촌 요건 없음
example : HomeOk (w 19901231) (.km 100) := Or.inl ⟨_, rfl, by decide⟩
-- 1991. 1. 1. / 6. 1. / 12. 31.: 5km, 8km인데 '재촌 아님' (조문은 8km 이내 인정: 틀림)
theorem wrong1991a : ¬ HomeOk (w 19910101) (.km 8) := no_km _ _ (by decide) (Or.inl (by decide))
theorem wrong1991 : ¬ HomeOk (w 19910601) (.km 5) := no_km _ _ (by decide) (Or.inl (by decide))
theorem wrong1991b : ¬ HomeOk (w 19911231) (.km 1) := no_km _ _ (by decide) (Or.inl (by decide))
-- 1992. 1. 1. / 12. 31.: 20km 인정, 21km 불인정
example : HomeOk (w 19920101) (.km 20) := by
  refine Or.inr (Or.inr (Or.inr ⟨20, rfl, Or.inl ⟨⟨?_, ?_, ?_, ?_⟩, by decide⟩⟩)) <;>
    simp [VersionOn, VersionOff, TransferFrom, TransferBefore, w, World.base]
example : HomeOk (w 19921231) (.km 20) := by
  refine Or.inr (Or.inr (Or.inr ⟨20, rfl, Or.inl ⟨⟨?_, ?_, ?_, ?_⟩, by decide⟩⟩)) <;>
    simp [VersionOn, VersionOff, TransferFrom, TransferBefore, w, World.base]
example : ¬ HomeOk (w 19920101) (.km 21) := no_km _ _ (by decide) (Or.inr (by decide))
-- 1993. 1. 1.: 판단을 주면 서고, 주지 않는 세계에서는 서지 않는다(미정)
example : HomeOk { w 19930101 with leaseDistance := fun _ => True } (.km 5) := by
  refine Or.inr (Or.inr (Or.inr ⟨5, rfl, Or.inr ⟨?_, ?_, trivial⟩⟩))
  · rintro ⟨_, _, _, h⟩; exact h ⟨_, rfl, by decide⟩
  · rintro (h | ⟨t, ht, hl⟩)
    · simp [VersionOff, TransferBefore, w, World.base] at h
    · simp [w, World.base] at ht; subst ht; exact absurd hl (by decide)
example : ¬ HomeOk (w 19930101) (.km 5) := by
  rintro (h | h | h | ⟨m, hm, ⟨⟨_, _, _, h⟩, _⟩ | ⟨_, _, h⟩⟩)
  · simp [ResidenceOff, VersionOff, TransferBefore, w, World.base] at h
  · cases h
  · cases h
  · exact h ⟨_, rfl, by decide⟩
  · exact h
#print axioms wrong1991a
#print axioms wrong1991
#print axioms wrong1991b
```

## 하지 않은 것

- dui44의 나머지 유죄 방향 미증명·부분 증명을 하나씩 반대로 증명해 보지는 않았다(세 사건과 장소·날짜 경로만).
- farm69의 `rsta55`·`stta69` 경계, `build.py` 재생성 대조, 전체 `lake build`.

## 고친 결과 (2026-12-25, ct_93588933)

**검토한 에이전트가 직접 고쳤고 독립 검토를 받지 않았다. 사람 검토도 아니다.** 비교 기준은 `9bee4466`.
위 '재현' 절의 코드는 고치기 전 규칙용이다.

### T2 farm69 — 고침

- 조문: 8km는 대통령령 제13194호 제14조 ⑧3. 시행일 1991. 1. 1.(부칙 제1조), 양도소득세 규정은 시행 후 최초 양도분부터
  (부칙 제3조). 20km는 제13540호, 시행일 1992. 1. 1.(부칙 제1조), 제14조 ⑧3 개정규정은 시행 후 최초 양도분부터(부칙 제5조 ①).
  따라서 8km는 1991. 1. 1.~12. 31. 양도분이다.
- `Km8Era`를 두고 `NoDistanceEra`를 1990년 이전으로 좁혔다. `versions.md`(R4, R4-2, 요약표, 부칙), `rules_notes.md`,
  `rules.json`의 `rule_predicates`를 맞췄다. 1993~1994년 거리는 바꾸지 않았다.
- 증명 19·부분 7로 전후 같다. `Farm.Cases` 빌드 통과, `build.py` 재생성과 커밋 파일이 같다. `wrong1991*`는 이제 컴파일되지
  않는다. 아래(1991년 8km 인정, 9km 불인정, 1992년 20km)는 exit 0이다.

```lean
import VerifiedJudgeKr.PIT.Farm.Rules
open VJK VJK.PIT.Farm

def w (d : Date) : World := { World.base with basis := .pit5d, transferDate := some d }

theorem ok1991a : HomeOk (w 19910101) (.km 8) := by
  refine Or.inr (Or.inr (Or.inr ⟨8, rfl, Or.inl ⟨⟨?_, ?_, ?_, ?_⟩, by decide⟩⟩)) <;>
    simp [VersionOn, VersionOff, TransferFrom, TransferBefore, w, World.base]
theorem ok1991b : HomeOk (w 19911231) (.km 8) := by
  refine Or.inr (Or.inr (Or.inr ⟨8, rfl, Or.inl ⟨⟨?_, ?_, ?_, ?_⟩, by decide⟩⟩)) <;>
    simp [VersionOn, VersionOff, TransferFrom, TransferBefore, w, World.base]
theorem no1991 : ¬ HomeOk (w 19910601) (.km 9) := by
  rintro (h | h | h | ⟨m, hm, ⟨_, h⟩ | ⟨⟨_, _, h, _⟩, _⟩ | ⟨h, _⟩⟩)
  · simp [ResidenceOff, VersionOff, TransferBefore, w, World.base] at h
  · cases h
  · cases h
  · cases hm; exact absurd h (by decide)
  · exact h ⟨_, rfl, by decide⟩
  · exact h (by
      refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [VersionOn, VersionOff, TransferFrom, TransferBefore, w, World.base])
theorem ok1992 : HomeOk (w 19920101) (.km 20) := by
  refine Or.inr (Or.inr (Or.inr ⟨20, rfl, Or.inr (Or.inl ⟨⟨?_, ?_, ?_, ?_⟩, by decide⟩)⟩)) <;>
    simp [VersionOn, VersionOff, TransferFrom, TransferBefore, w, World.base]
#print axioms ok1991a
#print axioms ok1991b
#print axioms no1991
#print axioms ok1992
```

### T1 dui44 — 고침

- `OffRoadIncluded`의 마지막 값을 `citesArt41 = false ∧ Unmarked w (fun d => 20110124 ≤ d)`로 했다.
- 새 사실 필드 `World.citesArt41`: 판결문이 "도로교통법 제41조"를 든다. 주취운전 금지·측정 조문의 2006. 5. 31.까지의 번호라
  구법 사건임이 드러난다(지금의 제44조).
- 네 쟁점에는 범행일 문장이 없다. 적용 법조 문장을 전제로 더했다.

| 쟁점 | 전제의 출처 | 인용 | 선고일(전제로 쓰지 않음) |
|---|---|---|---|
| 96도1848-1 | m9(참조조문) | 도로교통법 제41조 제1항 | 1996. 10. 25. |
| 92도2901-1 | m5(참조조문) | 도로교통법 제41조 제1항 | 1993. 1. 19. |
| 97도1841-1, -2 | m8(참조조문) | 도로교통법 제41조 | 1997. 11. 11. |

- **사람이 볼 것:** 세 전제의 출처는 판결 머리의 참조조문(`meta`)이다. 본문의 제41조 언급은 96도1848 s22, 92도2901 s18에
  있으나 법리(`doctrine`) 분류라 대장에서 인정사실의 출처가 될 수 없다. 97도1841 본문에는 제41조라는 표기를 전제로
  삼을 문장이 없어 참조조문에만 기댄다.
- 증명 48·부분 19로 전후 같다. `DrunkDriving.Cases` 빌드 통과, dui44 전 사건 `build.py` 재생성과 커밋 파일이 같다.
- `x_notDrunk`, `x_notRepeat`는 이제 컴파일되지 않는다. 같은 세계에서 `DrunkDriving x ∧ Repeat x`가 증명된다(`x_drunk`).
- 남은 것: `RoadOnly`는 날짜 없는 제148조의2 사건에서 여전히 거짓이다. 쓰는 곳이 없어 두었다.
