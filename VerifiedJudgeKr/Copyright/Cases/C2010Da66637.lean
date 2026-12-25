import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2012-02-23 선고 2010다66637 (저작권침해금지 등)

원문: precedent-kr `민사/대법원/대법원_2012-02-23_2010다66637.md` (sha256 `e55b4200cf72d131…`).
문장 대장: `docs/copyright/ledger/2010다66637.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2010Da66637

namespace I1

/-!
## 쟁점 2010다66637-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s31] 원문: "저작물에 해당한다고 할 수 없으므로"

이 판결이 스스로 세운 법리로 증명함: minor_change
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원저작물의 일부 내용을 발췌하였을 뿐이고" -/
  f1 : w.excerptOfPriorWork

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "구체적인 표현을 가미하거나 수정한 내용이 거의 없어서" -/
  a1 : w.negligibleAddedExpression

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotInfringes w .reproduction ∧ NotInfringes w .distribution := by
  exact ⟨.noWork (.bareExcerpt hf.f1 ha.a1), .noWork (.bareExcerpt hf.f1 ha.a1)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    excerptOfPriorWork := True
    negligibleAddedExpression := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다66637-2 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s35] 원문: "원심의 이 부분 판단은 정당하고"

**미증명** (no_facts): 번역·무허락은 부분 증명된다. 나머지 이야기의 창작성 다툼은 "스스로 창작한 것으로 보여서 독창적인 저작물이 아니라고 할 수 없"다는 판단뿐이고 원자 사실이 없다. 빠진 사실: 나머지 이야기마다 원자료와 달라진 표현.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "원고의 허락 없이 이 사건 중문 서적에 수록된 이야기들을 번역한 것" -/
  f1 : ¬ w.holderLicense
  /-- [s34] 원문: "원고의 허락 없이 이 사건 중문 서적에 수록된 이야기들을 번역한 것" -/
  f2 : w.translatedWithoutLicense

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Uses w .derivativeWork ∧ Unpermitted w .derivativeWork := by
  exact ⟨.translation hf.f2, .noLicense hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    holderLicense := False
    translatedWithoutLicense := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2010Da66637
