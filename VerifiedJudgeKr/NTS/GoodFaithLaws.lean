import VerifiedJudgeKr.NTS.GoodFaith

/-! # 신의칙·비과세관행 규칙의 일반 성질 -/

namespace VJK.NTS.GoodFaith

/-- 공적 견해표명이 없으면 과세관청 신의칙 위반이 아니다. -/
theorem no_statement (f : Facts) (hd : f.doctrine = .authority) (h : f.publicStatement = some false) :
    calibrated f = .notViolated := by
  simp [calibrated, judgeWith, hd, authorityOk, andAll, given, h, and2, toVerdict]

/-- 비과세 의사가 없으면 장기간 불과세만으로 비과세관행이 성립하지 않는다(calibrated). -/
theorem practice_needs_intent (f : Facts) (hd : f.doctrine = .practice) (h : f.intentNotToTax = some false) :
    calibrated f = .notViolated := by
  cases hl : f.longNonTaxation with
  | none => simp [calibrated, judgeWith, hd, practiceOk, andAll, given, h, hl, and2, toVerdict]
  | some b => cases b <;> simp [calibrated, judgeWith, hd, practiceOk, andAll, given, h, hl, and2, toVerdict]

/-- 납세자 신의칙은 요건 판단이 없으면 적용하지 않고 유보한다. -/
theorem taxpayer_needs_finding (c : Bool) (f : Facts) (hd : f.doctrine = .taxpayer) (h : f.betrayal = none) :
    judgeWith c f = .undetermined := by
  simp [judgeWith, hd, taxpayerOk, h, toVerdict]

end VJK.NTS.GoodFaith
