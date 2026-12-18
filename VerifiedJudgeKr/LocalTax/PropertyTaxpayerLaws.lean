import VerifiedJudgeKr.LocalTax.PropertyTaxpayer

/-! # 재산세 납세의무자 규칙의 일반 성질 -/

namespace VJK.LocalTax.PropertyTaxpayer

/-- 2014~2020년 과세기준일의 신탁재산은 두 규칙 모두 수탁자만 납세의무자다. -/
theorem trustee_era (c : Bool) (f : Facts) (ht : f.trust = some true) (hr : f.role = some .truster)
    (h1 : 20140101 ≤ f.date) (h2 : f.date < 20210101) : judgeWith c f = .notLiable := by
  have e : trustRule f.date = .trustee := by
    simp only [trustRule]
    rw [if_neg (by omega), if_neg (by omega), if_pos h2]
  simp [judgeWith, ht, hr, e, toVerdict]

/-- 위탁자 특칙 시기(1994. 5. 1.~2013년, 2021년~)의 신탁재산 위탁자는 두 규칙 모두 납세의무자다. -/
theorem truster_era (c : Bool) (f : Facts) (ht : f.trust = some true) (hr : f.role = some .truster)
    (h : trustRule f.date = .truster) : judgeWith c f = .liable := by
  simp [judgeWith, ht, hr, h, toVerdict]

/-- 사실상 소유자 판단이 있으면(신탁 특칙 밖에서는) 그것이 결론이다. -/
theorem actual_owner_decides (c : Bool) (f : Facts) (b : Bool) (h : f.actualOwner = some b)
    (ht : f.trust ≠ some true) : judgeWith c f = toVerdict (some b) := by
  simp [judgeWith, ht, general, h]

example : trustRule 19940501 = .truster ∧ trustRule 20170601 = .trustee ∧ trustRule 20210601 = .truster := by decide

end VJK.LocalTax.PropertyTaxpayer
