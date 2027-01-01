import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2011-01-27 선고 2009두13436 (제2차 납세의무 지정취소)

원문: precedent-kr `세무/대법원/대법원_2011-01-27_2009두13436.md` (sha256 `2a8e8bcb4e482105…`).
문장 대장: `docs/nts55/ledger/2009두13436.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2009Du13436

namespace I1

/-!
## 쟁점 2009두13436-1 — 보정용

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s42] 원문: "납세의무자가 전심절차를 거치지 아니하고도 그 처분의 취소를 구하는 행정소송을 제기할 수 있다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: excuse
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "위 회사가 체납하였으나 위 2005. 12. 12.자 납부통지 당시 누락한 부가가치세 등에 관하여 원고들과" -/
  f1 : w.tax = .national
  /-- [s39] 원문: "제1차 처분에 대한 원고들의 심판청구가 2006. 12. 22. 기각된 직후인 2007. 1. 15. 행하여졌는바" -/
  f2 : w.priorMerits = true
  /-- [s36] 원문: "2는 제1차 처분에 관하여만 전심절차를 거쳤고" -/
  f3 : (w.claim .review).made = false
  /-- [s36] 원문: "2는 제1차 처분에 관하여만 전심절차를 거쳤고" -/
  f4 : (w.claim .tribunal).made = false
  /-- [s25] 원문: "2를 제2차 납세의무자로 추가지정하고 그들의 각 출자지분에 해당하는 세액을 납부통지" -/
  f5 : w.priorPair = some .secondaryRounds

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s39] 원문: "사실상 필요한 심리를 하여 이를 재고, 시정할 수 있는 기회가 있었다고 봄이 상당할 뿐만 아니라" -/
  a2 : w.opportunity
  /-- [s39] 원문: "별도로 전심절차를 밟게 하는 것은 비용과 시간의 측면에서 무의미하며 원고들에게 가혹한 것으로 보인다" -/
  a3 : w.harsh

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ExhaustOk w := by
  exact exhaustOk_of_excused w (.general hf.f2 ha.a2 ha.a3 (by simp [IndependentPair, hf.f5]))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorMerits := true
    opportunity := True
    harsh := True
    priorPair := some .secondaryRounds }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨trivial, trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2009Du13436
