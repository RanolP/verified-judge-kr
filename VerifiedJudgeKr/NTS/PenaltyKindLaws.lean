import VerifiedJudgeKr.NTS.PenaltyKind

/-! # 가산세 부과 요건의 일반 성질 -/

namespace VJK.NTS.PenaltyKind

/-- 의무 위반이 없으면 가산세는 위법. -/
example : literal { date := 20100101, breached := some false } = .unlawful := by decide

/-- 부정행위가 인정되지 않으면 중가산세는 위법, 일반 가산세는 영향 없음. -/
example : literal { date := 20100101, heavy := some true, fraud := some false } = .unlawful := by decide
example : literal { date := 20100101, heavy := some false, fraud := some false } = .lawful := by decide

/-- 고지서에 가산세 종류·산출근거를 구분하지 않으면 위법. -/
example : literal { date := 20100101, noticeOk := some false } = .unlawful := by decide

end VJK.NTS.PenaltyKind
