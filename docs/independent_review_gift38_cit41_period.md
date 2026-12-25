# gift38·cit41 시점 규칙 독립 검토 (`8047ba19`, `79534297`)

검토 대상은 `8021552d`를 합친 `e80990f6`이다. 규칙과 대장은 고치지 않았다. 판정은 에이전트의 것이고 사람 검토 전이다.
법령은 LEGALIZE_KR의 당시 판(괄호는 그 저장소의 커밋)과 부칙을 읽었다. 고친 쪽 설명은 원문 확인 뒤에 견줬다.

**틀림 3건**: 상장 종류 미상(T1), 시기 미상(T2), 구 §41 삭제 뒤 특정법인(T3). T3은 두 커밋 전부터 있던 것이다.

## 1. 규칙별 판정 (시행일 경계·적용례)

| # | 규칙 | 경계·기준일 판정 | 근거 |
|---|---|---|---|
| R1 | `MergerThresholdOk` 2000. 1. 1. 전 1억원, 이후 3억원 | **맞음**(1997~). 1997년 전은 **애매** | 영 제28조 ③: 1996. 12. 31.(`3f452b769c5`)·1997. 11. 10.(`5971cbbc664`)·1998. 12. 31.(`8e1cb8d1299`)판 1억원, 제16660호(`d6b8f65c29e`) 3억원. 제16660호 부칙 제5조는 시행(2000. 1. 1.) 뒤 최초 **합병등기**분이고, 법 제38조 ①은 합병등기일을 증여일로 본다. 그래서 `giftDate`로 가르는 것이 맞다 |
| R2 | `SpecificLossCorp` 2002년까지 계속결손, 2003년부터 `LossCorp` | 2003 경계 **맞음**. 하한 **애매**, 상한 **틀림**(T3) | 영 제31조 ① 1호: 2002년까지 "전 2년 내의 사업년도부터 … 계속하여" 결손금(2000. 12. 29.판부터 끝을 "증여일이 속하는 사업연도까지"로 명시), 제17828호(`97eec289f12`)부터 "증여일이 속하는 사업연도까지 … 결손금". 부칙 제2조는 증여분 기준. 휴업·폐업 법인(2호)은 옮기지 않았다(노트에 있음) |
| R3 | `ListingNewShare` 직접 상장 5년, 합병 상장은 2003년 취득분 3년 | 기간·기준일 **맞음**. 상장 종류 미상 처리 **틀림**(T1) | 법 제41조의3 ①: 제6780호(`501aae4d3d3`)부터 5년. 제41조의5 ①: 제6780호 3년, 제7010호(`1105c0ff3be`) 5년. 제6780호 부칙 제6조, 제7010호 부칙 제7조 모두 **취득일** 기준. 2000~2002년 취득분(제6048호, 3년, 신주 조항 없음)은 규칙 밖이며 그 시기 신주의 과세 여부는 확인하지 않았다 |
| R4 | 합병 금전채권: 2001년 합병은 사업연도 종료일로 | **맞음** | 영 제72조 ① 3호 단서는 제17457호(`fc44346502f`)에서 생겼다(직전 `1232dc28947`판에는 없다). 부칙 제11조는 "공포일(2001. 12. 31.)이 속하는 사업연도에 합병·분할하는 분부터"다. 사업연도는 1년을 넘지 않으므로 2001. 1. 1. 전·2002. 1. 1. 이후를 날짜만으로 정한 것도 맞다. 2008·2009년판(`eaea1a1a62e`, `00f50e6f17d`)에도 단서가 있다 |
| R5 | 적격현물출자 대가 주식: 2014년은 사업연도 개시일로 | **맞음** | 영 제72조 ② 4호 가목(적격: 장부가액, `0f8f91045f7`)을 제25194호(`bfeebe97549`)가 삭제하고 시가만 남겼다. 부칙 제2조는 "2014. 1. 1. 이후 개시하는 사업연도분부터"다. 2010. 7. 1. 경계는 제22184호 부칙 제2조(최초 현물출자분)와 맞다 |

덧붙여 1998년 이전 합병신주를 `undeterminedMeasure`로 돌린 것은 값을 정하지 않는 처리여서 반대 결론을 만들지 않는다(구 영은 대조하지 않았다).
법률 제5193호와 영 제15193호의 부칙은 1997. 1. 1. 이후 증여분부터다.

## 2. 날짜를 모르거나 사건에 없는 시기를 넣을 때

아래 반례는 `lake env lean`에서 오류 없이 컴파일된다(sorry 없음, 공리는 `propext`까지). 한 세계에서 명제와 그 부정이 함께 서는 경우는 없다(그러면 Lean이 모순이다). 찾은 것은 **법과 반대인 결론**이다.

| 반례 | 내용 | 판정 |
|---|---|---|
| T1 (g1·g2) | 2003년 취득, 2007년 상장, `mergerListing = none`이면 `¬ ListingNewShare`가 증명된다. 직접 상장(`some false`)이면 요건이 선다. 규칙 주석의 "모르면 어느 쪽도 증명되지 않는다"는 사실이 아니다(`none = some false`가 거짓이라 갈래가 닫힌다) | **틀림** |
| T2 (c1·c2) | `basis`는 `era = none`이면 여전히 `none`이다. 2005년 합병 자산에 시기를 안 넣으면 `¬ OfficeRight`가 증명되고, 취득일로 시기를 정하면 `OfficeRight`가 선다. `79534297`의 "정할 수 없는 측정치가 불일치 증명이 되지 않게"가 이 갈래에는 적용되지 않았다. 지금 이 갈래를 쓰는 사건 증명은 찾지 못했다 | **틀림** |
| T3 (g3) | 2017년 증여에 `SpecificLossCorp`가 선다. 구 §41은 제13557호로 삭제됐다(2016. 1. 1. 시행, 부칙 제10조는 시행 전 거래만 종전 규정). 상한이 없는 것은 `8047ba19` 전부터다 | **틀림** |
| g4·g5 | 1995년 증여에 특정법인 요건이 서고, 1996년 합병은 1억원 기준으로 `¬ Lawful`이 증명된다. 새 법 시행 전이다. 1억원·1996년 하한 밖 갈래는 `8047ba19`가 새로 열었다. 구 상속세법 원문이 저장소에 없어 결론이 실제로 반대인지는 확인하지 못했다 | 애매 |
| g6 | 증여일이 없으면 2억원(2000년 이후라면 미달)에도 `MergerThresholdOk`가 증명된다. `Lawful` 전체가 서는 것은 아니다. 고침 전에도 같았다 | 애매 |

`undeterminedMeasure`는 임의의 값이라 일치·불일치가 전칭으로는 증명되지 않는 것을 규칙 정의를 읽어 확인했다(반례를 컴파일할 대상은 아니다)(`OfficeRight`·`OfficeWrong`는 특정 값과의 같음·다름을 요구한다). `fiscalYearEnd`·`fiscalYearStart`를 모르는 2001·2014년은 이 값으로 간다. `SpecificLossCorp`는 `giftDate`나 `continuousLoss`를 모르면 부정이 증명되는데, 존재 조건을 쓰는 이 저장소의 일반 방식이라 따로 세지 않았다.

## 3. 그 규칙을 쓰는 증명의 날짜 전제

인용은 모두 대장 문장에 그대로 있고, 원문 파일의 sha256이 대장과 같다.

| 사건(영역) | 규칙 | 날짜·시기 전제(문장, 분류) | 판결문 뒷받침 | 판정 |
|---|---|---|---|---|
| 2008두6813-1 (gift38) | R2 | 증여일 2003. 12. 29. (s11, fact), 2003 사업연도 결손(s11) | "2003. 12. 29. 오성제지에게 … 증여하였다" | 맞음 |
| 2011두18427-1 (gift38) | R1 | 증여일 2003. 12. 30. (s9, lower: 원심 소개) | "2003. 12. 30.경 … 분할합병". 합병**등기일**은 적혀 있지 않고 "경"이다. 2000년 이후인 것은 분명해 결과는 같다 | 애매(영향 없음) |
| 2020두52405-1 (gift38) | R3 | 취득 2005. 11. 5. (s11), 상장 2009. 5. 13. (s13, 흡수합병일) | 유상증자일과 합병일. `mergerListing`은 안 넣었으나 2004년 이후 취득이라 영향 없음 | 맞음 |
| 2013두14559-1 (gift38) | R3 | 취득 2004. 12. 8. (s12, lower), 상장 2008. 1. 25. (s12) | 최대주주에게서 양수한 날과 코스닥 상장일 | 맞음 |
| 2005두1022-1 (cit41) | R4의 `basis`(합병신주) | `era = r1999` (m1, meta: 영 제72조 ① 4호) | 날짜 문장이 아니라 참조조문의 조문 번호다. 1999년 이후 번호 체계이고 2005년 선고라 맞다 | 맞음 |
| 2018두54323-2 (cit41) | `basis`(합병자산) | 2012. 11. 30. (s10, fact) | "2012. 11. 30. … 흡수합병하였다" | 맞음 |
| 2024두56436-2 (cit41) | R5 | 취득일 2016. 11. 24. (s11, fact) | 그 날은 현물출자 **계약** 체결일이다. 주식 교부일 문장은 찾지 못했다. 2015년 이후면 결과는 같다 | 애매(영향 없음) |

2011두1719-1, 2017두41313-1(cit41)은 미증명이라 날짜 전제를 쓰는 증명이 없다. 2001년 금전채권·2014년 적격현물출자의 새 갈래를 타는 사건 증명은 없다.

## 4. 사람이 정할 것

- T1: 상장 종류 미상의 2003년 취득분을 증명 불가로 둘지(`¬ ListingNewShare`에 `mergerListing = some true`를 요구), 필드를 필수로 둘지.
- T2: `era = none`도 `undeterminedMeasure`로 돌릴지.
- T3·g4·g5: 규칙에 1997. 1. 1. 하한과 2015. 12. 31. 상한을 둘지.

## 코드

```lean
import VerifiedJudgeKr.Gift.CapitalDeal.Rules
open VJK VJK.Gift.CapitalDeal

/-- 2003년 취득, 2007년 상장(5년 안, 3년 뒤). 상장 종류만 다르다. -/
def l (m : Option Bool) : World :=
  { basis := some .listing, shareOrigin := some .newOnAcquired, related := True,
    acquireDate := some 20030301, listDate := some 20070301, mergerListing := m }

/-- g1. 상장 종류를 모르면 `¬`가 증명된다. -/
theorem g1 : ¬ ListingNewShare (l none) := by
  rintro ⟨_, _, _, a, x, ha, hx, _, _, _, h⟩
  have e1 : (20030301 : Nat) = a := Option.some.inj ha
  have e2 : (20070301 : Nat) = x := Option.some.inj hx
  subst e1 e2
  rcases h with h | h | h
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by simp [l])
/-- g2. 같은 사실이 직접 상장이면 요건이 선다. -/
theorem g2 : ListingNewShare (l (some false)) :=
  ⟨rfl, Or.inl rfl, trivial, 20030301, 20070301, rfl, rfl, by decide, by decide, by decide, Or.inr (Or.inr rfl)⟩

/-- g3. 구 §41 삭제(2016. 1. 1.) 뒤의 증여에도 특정법인 요건이 선다. -/
theorem g3 : SpecificLossCorp { basis := some .specificCorp, giftDate := some 20170301, yearLoss := true } := by
  refine ⟨rfl, 20170301, rfl, ?_⟩
  rw [if_pos (by decide)]; exact Or.inr rfl

/-- g4. 새 법(1997. 1. 1. 시행) 전의 증여에도 선다. -/
theorem g4 : SpecificLossCorp { basis := some .specificCorp, giftDate := some 19950601, continuousLoss := some true } := by
  refine ⟨rfl, 19950601, rfl, ?_⟩
  rw [if_neg (by decide)]

/-- g5. 1997. 1. 1. 전 합병에 1억원 기준을 요구해 과세가 위법이 된다. -/
theorem g5 : ¬ Lawful { basis := some .merger, mergerItem := some 2, giftDate := some 19960601, mergerGain := some 50000000 } := by
  intro h
  exact absurd (h.mergerThreshold rfl rfl _ rfl _ rfl) (by decide)

/-- g6. 증여일을 모르면 2억원(2000년 뒤라면 미달)도 요건 충족이 증명된다. -/
theorem g6 : MergerThresholdOk { basis := some .merger, mergerItem := some 2, mergerGain := some 200000000 } := by
  intro _ _ d hd; cases hd
```

```lean
import VerifiedJudgeKr.CIT.AssetCost.Rules
open VJK VJK.CIT.AssetCost

/-- 2005. 3. 1. 합병으로 받은 자산. 처분은 시기를 정하면 법령과 같은 값(장부 승계가액)을 썼다. -/
def m (e : Option Era) : World :=
  { World.base with method := .mergedAsset, acqDate := some 20050301, officeBasis := some .bookedContribution, era := e }

/-- c1. 시기(`era`)를 안 넣으면 `¬ OfficeRight`가 증명된다. -/
theorem c1 : ¬ OfficeRight (m none) := by
  rintro ⟨_, k, _, h⟩
  simp [basis, m, World.base] at h
/-- c2. 같은 사실에 취득일로 시기를 정하면 `OfficeRight`가 선다. -/
theorem c2 : OfficeRight (m (some (eraOfDate 20050301))) :=
  ⟨by simp [RentSettled, m, World.base], .bookedContribution, rfl, by simp [basis, m, World.base, eraOfDate]⟩
```

```text
lake build VerifiedJudgeKr.Gift.CapitalDeal.Rules VerifiedJudgeKr.CIT.AssetCost.Rules   # 성공
lake env lean G.lean  # exit=0: g1 [propext], g2~g6 공리 없음
lake env lean C.lean  # exit=0: c1·c2 [propext]
```

## 하지 않은 것
- 구 상속세법(1996년 이전)과 구 법인세법 시행령(1998년 이전) 대조.
- 사건 파일 전체 컴파일(두 `Rules`만 빌드), 전체 `lake build`, 대장에서 Lean 다시 생성.
- 판결의 하급심 파일 읽기.
