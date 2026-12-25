import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2007-04-13 선고 2006두12692 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-04-13_2006두12692.md` (sha256 `6e0f8a13d13e37cb…`).
문장 대장: `docs/pit20/ledger/2006두12692.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2006Du12692

namespace I1

/-!
## 쟁점 2006두12692-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s11] 원문: "기타소득에 해당한다고 볼 수 없다고 판단하였는바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 매매계약이 아남건설의 귀책사유로 인하여 해제됨에 따라 연대보증인인 아남반도체로부터" -/
  f1 : w.payment = some .terminationSettlement

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 손해배상금은 원고들이 입은 현실적인 손해를 전보하기 위하여 지급된 것" -/
  a1 : ¬ w.beyondPerformanceLoss

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ContractDamages w := by
  intro h
  rcases h.2.2 with h1 | h1
  · exact absurd (hf.f1.symm.trans h1) (by decide)
  · exact ha.a1 h1.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payment := some .terminationSettlement }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2006Du12692
