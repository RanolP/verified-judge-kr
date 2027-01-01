import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1979-03-27 선고 79다19 (주주총회결의취소)

원문: precedent-kr `민사/대법원/대법원_1979-03-27_79다19.md` (sha256 `bef836c21ebe67c6…`).
문장 대장: `docs/shmeet376/ledger/79다19.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C79Da19

namespace I1

/-!
## 쟁점 79다19-1 — hold-out(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s16] 원문: "주주총회의 위 결의는 그 총회 소집절차가 상법과 피고 회사 정관에 위배하여 취소되어야 한다는 판단에서"

이 판결이 스스로 세운 법리로 증명함: agenda_limit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "서면으로 통지한 회의 목적사항아닌 의안에 관한 결의" -/
  f1 : w.agendaNotified = some false
  /-- [s9] 원문: "소외 김유원, 황인성, 김갑진을 제외한 12명(총주식 70,000주 중 44,970주)이 참석하였는데" -/
  f2 : w.allAgreed = some false
  /-- [s9] 원문: "위 주주총회 개최당시 피고 회사의 주주는 그 판시와 같은 15명이었던바" -/
  f3 : w.soleShareholder = some false
  /-- [s9] 원문: "원고가 피고 회사의 주주인 사실" -/
  f4 : w.plaintiff = some .shareholder
  /-- [s9] 원문: "1978. 2. 25자 개최한 피고 회사의 제8기 정기주주총회" -/
  f5 : w.meetingDate = some 19780225

theorem holding (w : World) (hf : Findings w) : w.special ∨ (CancelGround w ∧ Uncured w) := by
  by_cases h : w.special
  · exact Or.inl h
  · exact Or.inr ⟨Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f1, h⟩))))))), uncured w hf.f2 hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agendaNotified := some false
    allAgreed := some false
    soleShareholder := some false
    plaintiff := some .shareholder
    meetingDate := some 19780225 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C79Da19
