import VerifiedJudgeKr.NTS.Refund

/-! # 경정청구 규칙의 일반 성질 -/

namespace VJK.NTS.Refund

/-- 청구 적격이 없으면 사유·기간과 무관하게 부적법. -/
theorem ineligible_denied (c : Bool) (f : Facts) (h : eligible f = false) :
    judgeWith c f = .denied := by
  simp [judgeWith, h, toVerdict]

/-- 원천징수의무자는 준용 규정이 없는 소득에 대해 경정청구할 수 없다(조리상 경정청구권 부정). -/
theorem withholding_uncovered_denied (c : Bool) (f : Facts) (h : f.withholdingCovered = some false) :
    judgeWith c f = .denied :=
  ineligible_denied c f (by simp [eligible, h])

/-- 법령 해석 변경은 후발적 사유가 아니다. -/
theorem interpretation_change_denied (c : Bool) (f : Facts) (k : Option Date)
    (hc : f.claim = .subsequent .interpretationChange k) : judgeWith c f = .denied := by
  cases he : eligible f <;> simp [judgeWith, he, hc, qualifies, and2, toVerdict]

/-- 통상 기간 버전표 점검: 신고기한별 마감일. -/
example : ordinaryDeadline 19990331 = 20000331 := by decide   -- 1년, 2년 연장 시행 전 만료
example : ordinaryDeadline 20000331 = 20020331 := by decide   -- 2000.12.29. 시행 당시 남아 2년
example : ordinaryDeadline 20030331 = 20050331 := by decide   -- 2005.7.13. 전 만료라 2년
example : ordinaryDeadline 20040331 = 20070331 := by decide   -- 3년
example : ordinaryDeadline 20120331 = 20170331 := by decide   -- 2015.1.1. 시행 당시 남아 5년
example : subsequentDeadline 20150101 = 20150301 := by decide
example : subsequentDeadline 20151201 = 20160301 := by decide

end VJK.NTS.Refund
