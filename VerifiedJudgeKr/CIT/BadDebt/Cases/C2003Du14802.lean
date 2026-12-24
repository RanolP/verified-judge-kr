import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2004-11-25 선고 2003두14802 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-11-25_2003두14802.md` (sha256 `4dcfbfe71bc6a7cf…`).
문장 대장: `docs/cit34/ledger/2003두14802.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2003Du14802

namespace I1

/-!
## 쟁점 2003두14802-1 — 보정용

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s16] 원문: "대손금에 관한 법리를 오해하여 판결에 영향을 미친 위법"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1997. 1. 23. 부도를 내고" -/
  f1 : w.ground = .insolvency

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "이 사건 리스료가 객관적으로 회수불능이 되었다고 할 수 없으므로" -/
  a1 : ¬ w.confirmedUncollectible

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LossDeductible w := by
  intro h
  have hg := h.2.2.2.2.2.1
  simp [GroundMet, hf.f1] at hg
  exact ha.a1 hg

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := .insolvency
    confirmedUncollectible := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.BadDebt.Cases.C2003Du14802
