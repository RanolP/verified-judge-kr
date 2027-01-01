import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2004-04-09 선고 2002두3942 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-04-09_2002두3942.md` (sha256 `8c903fe8db88a968…`).
문장 대장: `docs/pit20/ledger/2002두3942.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2002Du3942

namespace I1

/-!
## 쟁점 2002두3942-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s9] 원문: "기타소득에 해당한다기보다는 원고들이 입은 현실적인 손해를 전보하기 위하여 지급된 손해배상금으로 보는 것이 상당하다"

이 판결이 스스로 세운 법리로 증명함: actual_loss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 2 회사로부터 계약금 상당액인 3억 원을 손해배상금으로 지급받기로 약정한 사실" -/
  f1 : w.payment = some .terminationSettlement
  /-- [s8] 원문: "계약금 상당액인 3억 원을 손해배상금으로 지급받기로 약정한 사실" -/
  f2 : w.received = some 300000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고들의 손해를 합계 금 682,186,300원으로 산정" -/
  a1 : w.creditedLoss = some 682186300

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ContractDamages w := by
  intro h
  rcases h.2.2 with h1 | h1
  · exact absurd (hf.f1.symm.trans h1) (by decide)
  · exact h1.2.2.2 ⟨_, _, ha.a1, hf.f2, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payment := some .terminationSettlement
    creditedLoss := some 682186300
    received := some 300000000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2002Du3942
