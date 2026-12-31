import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2010-09-30 선고 2010다35985 (이사해임)

원문: precedent-kr `민사/대법원/대법원_2010-09-30_2010다35985.md` (sha256 `bbc072d025078a18…`).
문장 대장: `docs/shmeet376/ledger/2010다35985.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2010Da35985

namespace I1

/-!
## 쟁점 2010다35985-1 — 보정용

법원의 결론: 이사(감사) 해임 청구를 받아들인다
[s11] 원문: "원심의 이러한 판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: sham_payment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 2가 이 사건 신주발행 시 주금의 납입을 현실적으로 하지 아니하고 납입을 가장한 사실은 당사자들 사이에 다툼이 없는데" -/
  f1 : w.act = some .shamPayment
  /-- [s10] 원문: "2008. 10. 30. 열린 임시주주총회에서" -/
  f2 : w.meetingDate = some 20081030
  /-- [s10] 원문: "임시주주총회에서 피고 2에 대한 해임 안이 부결되었으므로" -/
  f3 : w.removalRejected = some true

theorem holding (w : World) (hf : Findings w) : w.special ∨ Misconduct w := by
  by_cases h : w.special
  · exact Or.inl h
  · exact Or.inr (Or.inl ⟨hf.f1, h⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .shamPayment
    meetingDate := some 20081030
    removalRejected := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2010Da35985
