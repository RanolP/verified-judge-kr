import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2002-09-24 선고 2001두489 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-24_2001두489.md` (sha256 `2c951df141cdbefa…`).
문장 대장: `docs/cit34/ledger/2001두489.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2001Du489

namespace I1

/-!
## 쟁점 2001두489-1 — 보정용

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s11] 원문: "이와 같은 원심의 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: booking
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "자금부족으로 부도처리된 주식회사 한주개발" -/
  f1 : w.ground = .insolvency

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "1996 사업연도에 이 사건 채권의 회수불능 사실이 객관적으로 확정되었다고 보기는 어려워" -/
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

end VJK.CIT.BadDebt.Cases.C2001Du489
