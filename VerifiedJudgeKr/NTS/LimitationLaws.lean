import VerifiedJudgeKr.NTS.Limitation

/-!
# 부과제척기간 판례 법리의 일반 정리
-/

namespace VJK.NTS.Limitation

/-- 신고의무가 없는 자(연말정산 근로소득자, 소득처분 금액만 있는 자)는 신고서를 내지 않았어도 무신고가 아니다
(2013두5555, 2013두22109). -/
theorem exempt_not_nonfiling (f : Facts) (h : f.filingExempt = true) : nonFiling f true = some false := by
  simp [nonFiling, h]

/-- 1995. 1. 1. 이후 기산분 일반 세목(국제·역외거래 아님): 부정행위 10년, 무신고 7년, 그 밖 5년. -/
theorem general_periods_1995 (s : Nat) (h1 : s ≥ 19950101) :
    periodsAt s .general true false false false = some 10 ∧
    periodsAt s .general false true false false = some 7 ∧
    periodsAt s .general false false false false = some 5 := by
  have h0 : ¬ s < 19850101 := Nat.not_lt.mpr (Nat.le_trans (by decide) h1)
  have h3 : ¬ s < 19950101 := Nat.not_lt.mpr h1
  simp [periodsAt, h0, h3]

/-- 쟁송 특례는 판결 당사자가 아닌 납세자나 다른 과세단위에는 미치지 않는다(2007두16493, 2012두6636, 2002두11011). -/
theorem litigation_scope (f : Facts) (l : LitigationRule) (hl : f.litigation = some l)
    (h : l.sameTaxpayer = false ∨ l.sameUnit = false) : litigationWithin f true = some false := by
  rcases h with h | h <;> simp [litigationWithin, hl, h]

/-- 판결에 따른 처분이 아니면(새로운 처분) 쟁송 특례가 없다(2004두11459). 문언 규칙도 같다. -/
theorem litigation_needs_follow (f : Facts) (l : LitigationRule) (hl : f.litigation = some l)
    (h : l.followsDecision = false) (c : Bool) : litigationWithin f c = some false := by
  simp [litigationWithin, hl, h]

end VJK.NTS.Limitation
