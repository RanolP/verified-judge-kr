import VerifiedJudgeKr.PIT.Transfer

/-! # 양도 해당 여부 규칙의 일반 성질 -/

namespace VJK.PIT.Transfer

/-- 보정 규칙에서 이혼 재산분할은 (무효·해제·담보가 아니면) 양도가 아니다. -/
theorem divorce_division_not (f : Facts) (h : f.cause = some .divorceDivision)
    (hv : f.void ≠ some true) (hr : f.rescinded ≠ some true) : calibrated f = .notTransfer := by
  simp [calibrated, judgeWith, h, hv, hr, toVerdict]

/-- 보정 규칙에서 해제된 계약(담보·무효 아님)은 양도가 아니다. -/
theorem rescinded_not (f : Facts) (hc : f.cause ≠ some .security) (hv : f.void ≠ some true)
    (hr : f.rescinded = some true) : calibrated f = .notTransfer := by
  simp [calibrated, judgeWith, hc, hv, hr, toVerdict]

/-- 양도담보는 두 규칙 모두 정산 여부로만 정한다. -/
theorem security_settled (c : Bool) (f : Facts) (h : f.cause = some .security) (b : Bool)
    (hs : f.securitySettled = some b) : judgeWith c f = toVerdict (some b) := by
  simp [judgeWith, h, hs]

/-- 무상 이전은 (특칙이 없으면) 양도가 아니다. -/
example : calibrated { date := 20200101, cause := some .sale, forValue := some false } = .notTransfer := by decide

/-- 토지거래허가 잠탈 무효 계약이라도 등기가 남고 대금을 보유하면 양도(2010두23644). -/
example : calibrated
    { date := 20060101, cause := some .sale, forValue := some true, void := some true, retained := some true, transferred := some true } = .transfer := by
  decide

end VJK.PIT.Transfer
