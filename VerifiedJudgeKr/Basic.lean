/-!
# 공통 기반

금액은 원 단위 정수(`Int`), 날짜는 `YYYYMMDD` 꼴의 자연수(`Date`)로 적는다.
Mathlib 없이 Lean 4 core만 쓴다. 판례 theorem은 `decide`로 닫히게 만든다.
-/

namespace VJK

/-- 원 단위 금액. -/
abbrev Won := Int

/-- `YYYYMMDD` 꼴 날짜. 예: `20070228`. 대소 비교가 날짜 순서와 같다. -/
abbrev Date := Nat

/-- 날짜의 연도. -/
def Date.year (d : Date) : Nat := d / 10000

end VJK
