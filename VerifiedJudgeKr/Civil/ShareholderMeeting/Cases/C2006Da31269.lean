import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2009-01-30 선고 2006다31269 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_2009-01-30_2006다31269.md` (sha256 `7d9d7d05fd181281…`).
문장 대장: `docs/shmeet376/ledger/2006다31269.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2006Da31269

namespace I1

/-!
## 쟁점 2006다31269-1 — 보정용

법원의 결론: 문제된 의결권은 행사할 수 없다
[s14] 원문: "위 3,563,080주는 상법 제369조 제3항에 따라 의결권이 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: cross_actual, cross_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고 회사는 2005. 3. 18. 정기주주총회(이하 ‘이 사건 주주총회’라 한다)를 개최하였는데" -/
  f1 : w.meetingDate = some 20050318
  /-- [s13] 원문: "피고 회사의 자회사인 소외 1 주식회사가 2005. 1. 26.경 소외 2 주식회사의 총 발행주식 1,090,000주의 27%에 해당하는 297,172주를 양수하였으며" -/
  f2 : w.crossHolder = some .subsidiary
  /-- [s13] 원문: "297,172주를 양수하였으며" -/
  f3 : w.crossHeld = some 297172
  /-- [s13] 원문: "소외 2 주식회사의 총 발행주식 1,090,000주" -/
  f4 : w.crossTotal = some 1090000
  /-- [s13] 원문: "소외 1 주식회사의 총 발행주식의 92%의 주식을 소유한" -/
  f5 : w.parentShare = some (92, 100)

theorem holding (w : World) (hf : Findings w) : VoteBarred w := by
  exact Or.inr (Or.inl ⟨Or.inr ⟨hf.f2, Or.inr ⟨92, 100, hf.f5, Or.inl (by decide)⟩⟩, ⟨297172, 1090000, hf.f3, hf.f4, by decide⟩, ⟨20050318, hf.f1, by decide⟩⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20050318
    crossHolder := some .subsidiary
    crossHeld := some 297172
    crossTotal := some 1090000
    parentShare := some (92, 100) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006다31269-2 — 보정용

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s15] 원문: "의결권이 없는 상호주에 대하여 의결권을 인정한 위법한 결의로서 그 결의방법이 법령에 위반되어 취소되어야 한다고 판단한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: cross_actual, cross_date
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고 회사는 2005. 3. 18. 정기주주총회(이하 ‘이 사건 주주총회’라 한다)를 개최하였는데" -/
  f1 : w.meetingDate = some 20050318
  /-- [s13] 원문: "피고 회사의 자회사인 소외 1 주식회사가 2005. 1. 26.경 소외 2 주식회사의 총 발행주식 1,090,000주의 27%에 해당하는 297,172주를 양수하였으며" -/
  f2 : w.crossHolder = some .subsidiary
  /-- [s13] 원문: "297,172주를 양수하였으며" -/
  f3 : w.crossHeld = some 297172
  /-- [s13] 원문: "소외 2 주식회사의 총 발행주식 1,090,000주" -/
  f4 : w.crossTotal = some 1090000
  /-- [s13] 원문: "소외 1 주식회사의 총 발행주식의 92%의 주식을 소유한" -/
  f5 : w.parentShare = some (92, 100)
  /-- [s15] 원문: "의결권이 없는 상호주에 대하여 의결권을 인정한 위법한 결의" -/
  f6 : w.limitedVoted = some true

theorem holding (w : World) (hf : Findings w) : CancelGround w := by
  exact Or.inr (Or.inl (Or.inr (Or.inr (Or.inl ⟨hf.f6, Or.inr (Or.inl ⟨Or.inr ⟨hf.f2, Or.inr ⟨92, 100, hf.f5, Or.inl (by decide)⟩⟩, ⟨297172, 1090000, hf.f3, hf.f4, by decide⟩, ⟨20050318, hf.f1, by decide⟩⟩)⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    meetingDate := some 20050318
    crossHolder := some .subsidiary
    crossHeld := some 297172
    crossTotal := some 1090000
    parentShare := some (92, 100)
    limitedVoted := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2006Da31269
