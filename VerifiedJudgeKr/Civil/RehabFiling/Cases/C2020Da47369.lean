import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2021-07-08 선고 2020다47369 (부당이득반환)

원문: precedent-kr `민사/대법원/대법원_2021-07-08_2020다47369.md` (sha256 `32f1b73d682a9bf4…`).
문장 대장: `docs/rehab152/ledger/2020다47369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2020Da47369

namespace I1

/-!
## 쟁점 2020다47369-1 — 보정용

법원의 결론: 인가결정으로 실권(면책)되었다
[s20] 원문: "회생계획인가결정에 따라 실권되었다고 봄이 옳다"

이 판결이 스스로 세운 법리로 증명함: main_cause
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "공모하여 원고로부터 이 사건 약속어음 할인금을 편취한 사실로 기소되어 2018. 2. 22. 유죄판결을 받았다" -/
  f1 : w.cause = some .tort
  /-- [s14] 원문: "2011. 9. 27. 개시결정을 받았다" -/
  f2 : w.commence = some 20110927
  /-- [s14] 원문: "그 후 피고는 회생절차개시를 신청하여" -/
  f3 : w.causeBefore = some true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.causeOn = none
  /-- [s16] 원문: "2012. 9. 24. 피고에 대한 회생계획이 인가되고" -/
  f5 : w.confirmed = some true
  /-- [s20] 원문: "회생채권자 목록에 기재되거나 신고되지 않았고" -/
  f6 : w.listed = some false
  /-- [s20] 원문: "회생채권자 목록에 기재되거나 신고되지 않았고" -/
  f7 : w.filed = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.filedOn = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "원고가 회생절차에 참가할 기회를 전혀 얻지 못하였다는 등의 특별한 사정도 보이지 않으므로" -/
  a1 : w.unaware = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ForfeitBase w ∧ ¬ DueProcess w := by
  refine ⟨⟨hf.f5, ?_, Or.inr hf.f6, Or.inl ?_⟩, ?_⟩
  · simp only [Rehab118, hf.f1, CauseBefore, hf.f4, hf.f3]
  · simp only [NotFiled, hf.f8, hf.f7]
  · intro h
    have := h.2.1
    simp [ha.a1] at this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .tort
    commence := some 20110927
    causeBefore := some true
    confirmed := some true
    listed := some false
    filed := some false
    unaware := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2020Da47369
