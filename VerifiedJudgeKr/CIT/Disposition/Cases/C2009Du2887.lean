import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2012-05-09 선고 2009두2887 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2012-05-09_2009두2887.md` (sha256 `8f16c53d63870ca7…`).
문장 대장: `docs/cit67/ledger/2009두2887.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2009Du2887

namespace I2

/-!
## 쟁점 2009두2887-2 — 보정용

법원의 결론: 처분(과세)을 적법하다고 보았다
[s17] 원문: "곧바로 그 인출금 상당액이 사외유출되었다고 보아야 할 것이며"

**미증명** (rule_gap): 경영자의 의사를 법인과 동일시할 수 있는지가 다툼인 성격 규정이고 지분율·고소 같은 원자 사실에서 끌어내는 규칙이 없다. 다툼인 회수 전제와 피용자 예외는 대법원의 판단(s17의 동일시, 묵인·추인)을 전제로 받아 부분 증명까지만 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "1988. 1. 1.부터 원고의 대표이사 회장으로 재직하면서" -/
  f1 : w.position = some .registeredRep
  /-- [s17] 원문: "이 사건 소외 4 회사 인출금 횡령 행위는" -/
  f2 : w.gain = some .misappropriated
  /-- [s10] 원문: "소외 1에 대한 상여로 소득처분한 사실, ③" -/
  f3 : w.disposed = some .bonus

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "소외 1과 원고의 의사를 동일시할 수 있었다고 보여지고" -/
  a1 : w.willIdentified
  /-- [s17] 원문: "이를 사실상 묵인 또는 추인한 것으로 봄이 타당" -/
  a2 : w.waived

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.specialShown ≠ some true → Outflowed w ∧ Insider w ∧ ¬ RecoveryPremised w := by
  intro hs
  refine ⟨?_, ?_, fun h => h.2 ha.a1⟩ <;> simp [Outflowed, EmployeeRetention, Insider, hf.f1, hf.f2, ha.a2, hs]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .registeredRep
    gain := some .misappropriated
    disposed := some .bonus
    willIdentified := True
    waived := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Disposition.Cases.C2009Du2887
