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

이 판결이 스스로 세운 법리로 증명함: actual_loss
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 매매계약이 아남건설의 귀책사유로 인하여 해제됨에 따라 연대보증인인 아남반도체로부터" -/
  f1 : w.payment = some .terminationSettlement
  /-- [s11] 원문: "매매계약 당시의 1주당 주가 130,000원과 해제 당시의 이 사건 주식의 1주당 주가인 34,418원과의 차액에다가 매도 주식수를 곱한 금액에 상당하는 이 사건 손해배상금을 교부받은 사실" -/
  f2 : w.received = some (118000 * (130000 - 34418))

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "위 가치하락액과 일치할 뿐만 아니라 이 사건 약정매매대금을 초과하지 아니하는 점을 고려하면, 이 사건 손해배상금은 원고들이 입은 현실적인 손해를 전보하기 위하여 지급된 것" -/
  a1 : w.creditedLoss = some (118000 * (130000 - 34418))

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
    creditedLoss := some (118000 * (130000 - 34418))
    received := some (118000 * (130000 - 34418)) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2006Du12692
