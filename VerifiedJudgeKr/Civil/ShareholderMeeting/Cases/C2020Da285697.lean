import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2024-10-08 선고 2020다285697 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2024-10-08_2020다285697.md` (sha256 `a3a1146548d3d242…`).
문장 대장: `docs/shmeet376/ledger/2020다285697.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2020Da285697

namespace I1

/-!
## 쟁점 2020다285697-1 — 검증용(사후 검증)

법원의 결론: 제385조 제1항 단서의 손해배상 책임이 없다
[s21] 원문: "상법 제385조 제1항 단서에 따른 손해배상을 청구할 수 없다"

이 판결이 스스로 세운 법리로 증명함: seat_term
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고의 2019. 1. 24. 자 주주총회의 결의를 통하여 피고의 상임이사 및 대표이사직에서 해임되었다" -/
  f2 : w.removedByMeeting = some true
  /-- [s15] 원문: "피고의 상임이사 및 대표이사직에서 해임되었다" -/
  f3 : w.removedFrom = some .board
  /-- [s15] 원문: "피고의 상임이사 및 대표이사직에서 해임되었다" -/
  f4 : w.removedSeats = some [.standing, .rep]
  /-- [s13] 원문: "상임이사를 제외한 대표이사, 비상임이사 및 비상임감사의 임기만을 정하고 있을 뿐이다" -/
  f5 : w.charterSeats = some [.rep, .nonStanding, .auditor]
  /-- [s14] 원문: "피고의 주주총회에서 상임이사의 임기를 정하는 결의를 한 바도 없다" -/
  f6 : ∃ m, w.meetingSeats = some m ∧ .standing ∉ m

theorem holding (w : World) (hf : Findings w) : SeatTermUnset w := by
  obtain ⟨m, hm, hs⟩ := hf.f6
  refine ⟨hf.f2, _, _, m, hf.f4, hf.f5, hm, by simp, ?_⟩
  intro s h
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
  rcases h with rfl | rfl
  · exact Or.inr ⟨by simp, hs⟩
  · exact Or.inl rfl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    removedByMeeting := some true
    removedFrom := some .board
    removedSeats := some [.standing, .rep]
    charterSeats := some [.rep, .nonStanding, .auditor]
    meetingSeats := some [] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2020Da285697
