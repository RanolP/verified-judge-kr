import VerifiedJudgeKr.Basic

/-!
# 고용보험 급여와 부정수급 제재: 고용보험법 제35조·제40조·제58조·제61조·제62조·제70조·제73조·제107조 (명제 규칙)

조문 원문은 싣지 않는다. 참조와 버전 확인 방법은 `docs/empins70/rules.json`과 `docs/empins70/rules_notes.md`에 있다.
법령은 legalize-kr의 현행본(법률 제21699호)과 그 부칙으로 읽었다. 옛 조문은 부칙과 판결의 인용으로만 확인했다.

세 가지를 구분한다.

1. **원자 사실**(`World`의 값 필드): 판결문의 인정사실 문장이 직접 말하는 것. 모르는 값은 `none`이다.
2. **평가적 원시 술어**(`World`의 `Prop` 필드): 원자 사실로 풀지 못한 판단. 판례 파일에서는 `Assessments`에만 쓴다.
3. **법령 규칙**(이 파일의 `def`). 판례 법리에서 온 것은 `[법리]`로 표시하고 출처를 `rules.json`의 `doctrines`에 적는다.

사실이 `none`이면 요건 충족도 불충족도 나오지 않게, 불충족은 부정(`¬`)이 아니라 따로 정의한 술어로 적는다
(`LateFiling`, `ShortInsured` 등). 판결이 말하지 않은 사실에서 부정 결론이 나오지 않게 하려는 것이다.
-/

namespace VJK.Labor.EmploymentInsurance

/-! ## 날짜 계산: 민법 제157조·제159조·제160조·제161조 -/

/-- `YYYYMMDD` 날짜의 일련번호(그레고리력). -/
def dayNum (d : Date) : Nat :=
  let y := d / 10000
  let m := d / 100 % 100
  let a := (14 - m) / 12
  let y' := y + 4800 - a
  let m' := m + 12 * a - 3
  d % 100 + (153 * m' + 2) / 5 + 365 * y' + y' / 4 - y' / 100 + y' / 400

def isLeap (y : Nat) : Bool := (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

/-- `y`년 `m`월의 말일. -/
def lastDay (y m : Nat) : Nat :=
  if m = 2 then (if isLeap y then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

/-- `d`부터 `n`개월 뒤의 해당일. 그 달에 해당일이 없으면 말일(민법 제160조 제3항). -/
def addMonths (d : Date) (n : Nat) : Date :=
  let k := d / 10000 * 12 + (d / 100 % 100 - 1) + n
  let y := k / 12
  let m := k % 12 + 1
  y * 10000 + m * 100 + min (d % 100) (lastDay y m)

/-- 사건이 있은 날 `d`의 다음 날부터 세는 `n`개월 기간의 말일(초일 불산입). -/
def monthsEnd (d : Date) (n : Nat) : Date := addMonths d n

end VJK.Labor.EmploymentInsurance
