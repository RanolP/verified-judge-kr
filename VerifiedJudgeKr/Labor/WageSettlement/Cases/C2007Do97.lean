import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2007-03-29 선고 2007도97 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2007-03-29_2007도97.md` (sha256 `29d5ad361f373443…`).
문장 대장: `docs/wage36/ledger/2007도97.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2007Do97

namespace I1

/-!
## 쟁점 2007도97-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s17] 원문: "피고인의 행위는 죄가 되지 아니한다고 판단하여 피고인에게 무죄를 선고한 원심의 조치는 충분히 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: no_intent_or_blame
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s14] 원문: "우편으로 사직서를 제출하고 출근하지 않으면서" -/
  f2 : w.endKind = some .retire

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "퇴직금을 지급할 의무가 없다고 믿은 데 정당한 이유가 있다" -/
  a1 : w.believedNoDuty
  /-- [s11] 원문: "근로자인" -/
  a2 : w.worker

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  exact exempt_of_noIntent w (Or.inr (Or.inl ha.a1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    believedNoDuty := True
    worker := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2007Do97
