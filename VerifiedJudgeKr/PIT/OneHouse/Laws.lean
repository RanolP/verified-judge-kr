import VerifiedJudgeKr.PIT.OneHouse.Statute

/-!
# 1세대1주택: 법리를 일반 명제로

개별 사건 재현과 별도로, 버전 선택 원칙과 보정용 판례가 선언한 법리를 모든 사실관계에 대한 theorem으로 적는다.
-/

namespace VJK.PIT.OneHouse

/-- 구 법 표기 우선: "제n호로 개정되기 전의 것"이라고 적힌 사건에는 공포번호가 n 이상인 개정을
양도일과 무관하게 적용하지 않는다. -/
theorem inForce_cited_out (n no eff : Nat) (t : Option Date) (h : n ≤ no) :
    inForce (some n) t no eff = some false := by
  have h' : decide (no < n) = false := decide_eq_false (Nat.not_lt.mpr h)
  cases t <;> simp [inForce, h']

/-- 표기가 없으면 양도일과 부칙 기준일로 고른다. -/
theorem inForce_by_date (d no eff : Nat) :
    inForce none (some d) no eff = some (decide (d ≥ eff)) := rfl

theorem and2_false_left (y : Option Bool) : and2 (some false) y = some false := by
  cases y with
  | none => rfl
  | some b => cases b <;> rfl

theorem and2_false_right (x : Option Bool) : and2 x (some false) = some false := by
  cases x with
  | none => rfl
  | some b => cases b <;> rfl

/-- 1세대 요건을 갖추지 못하면 어느 규칙에서도 과세다. -/
theorem household_required (lit : Bool) (f : Facts) (h : f.household = false) :
    judgeWith lit f = .taxable := by
  simp [judgeWith, h]

/-- 양도 자산이 주택도 입주자 지위도 아니면 과세다(겸용주택의 주택 외 부분 등). -/
theorem not_house_taxable (lit : Bool) (f : Facts) (he : f.entitlement = none)
    (h : f.subjectIsHouse = false) : judgeWith lit f = .taxable := by
  cases hh : f.household <;> simp [judgeWith, he, h, hh]

/-- 고급주택·고가주택은 양도 당시 기준으로 판단하며, 해당하면 전부 비과세가 되는 일은 없다(2000두10465, 2006두16854). -/
theorem highValue_not_exempt (lit : Bool) (f : Facts) (h : f.highValue = true) :
    judgeWith lit f ≠ .exempt := by
  unfold judgeWith
  simp only [h]
  split
  · simp
  · split
    · simp
    · simp only [Bool.not_true, Bool.false_eq_true, if_false]
      split <;> simp
    · split <;> simp

/-- 주택인지는 실제 용도와 무관하다: 보정 규칙은 `usedAsDwelling`을 읽지 않는다(2004두14960, 2008두11310). -/
theorem counts_ignores_use (o : Other) (b entAlways : Bool) (c : Option Nat) (t : Option Date) :
    ({ o with usedAsDwelling := b }).counts false entAlways c t = o.counts false entAlways c t := rfl

/-- 주택 수는 양도일 현재로 센다: 양도일 뒤에 취득한 자산은 세지 않는다(2009두6537). -/
theorem acquired_after_transfer_not_counted (o : Other) (lit entAlways : Bool) (c : Option Nat)
    (a d : Date) (ha : o.acquired = some a) (h : a > d) :
    o.counts lit entAlways c (some d) = some false := by
  simp [Other.counts, ha, h]

/-- 양도일 현재 보유하지 않는 자산은 세지 않는다. 해외이주 당시 2주택이었어도 같다(2006두798). -/
theorem not_held_not_counted (o : Other) (lit entAlways : Bool) (c : Option Nat) (t : Option Date)
    (h : o.held = some false) : o.counts lit entAlways c t = some false := by
  simp only [Other.counts, h]
  split <;> simp

/-- 재건축으로 다시 받는 주택은 '다른 주택의 취득'이 아니다: 보정 규칙에서 일시적 2주택 특례가 성립하지 않는다(2007두8973). -/
theorem rebuild_not_temporary (f : Facts) (x : TempTwo) (hs : f.special = .temporaryTwo x)
    (h : x.rebuildOfOwn = true) : specialOk false f = some false := by
  simp only [specialOk, hs, h, and3]
  cases (otherHouses f false false).map (· == 1) with
  | none => cases x.oneHouseBefore <;> simp [and2]
  | some b => cases b <;> cases x.oneHouseBefore <;> simp [and2]

/-- 혼인 합가 특례는 각자 1주택이던 경우에만 적용한다(2007두26544). -/
theorem marriage_requires_one_each (lit : Bool) (f : Facts) (m : Date)
    (hs : f.special = .marriage m false) : specialOk lit f = some false := by
  simp [specialOk, hs, and3, and2]

end VJK.PIT.OneHouse
