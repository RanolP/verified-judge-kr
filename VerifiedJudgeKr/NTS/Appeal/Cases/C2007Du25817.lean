import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2009-05-28 선고 2007두25817 (의제배당소득세및가산세처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-05-28_2007두25817.md` (sha256 `2a334c0009184760…`).
문장 대장: `docs/nts55/ledger/2007두25817.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2007Du25817

namespace I1

/-!
## 쟁점 2007두25817-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s13] 원문: "원고의 이 사건 소는 전심절차를 거치지 아니한 채 제기된 것으로서 부적법하다고 판단하였는바, 앞서 본 법리와 기록에 비추어 살펴보면, 이러한 원심의 판단은 정당한 것으로 수긍이 가고"

**미증명** (no_facts): 본문 흠(NotExhausted)을 증명하려면 원고가 다투는 처분(종합소득세 등 부과처분)에 대하여 심사청구도 심판청구도 하지 않았다는 인정사실이 있어야 하는데, 판결문에는 그 구절이 결론 구절('전심절차를 거치지 아니한 채 제기된 것으로서 부적법하다') 밖에는 없다. 원심의 사실인정은 '그 판시와 같은 사실'로만 적혀 있다. 결론 구절을 전제로 삼으면 순환이므로 넣지 않았다. 전심 생략의 정당한 사유가 없다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 소로써 취소를 구하는 피고의 원고에 대한 위 의제배당소득 등과 관련한 이 사건 종합소득세 등 부과처분" -/
  f1 : w.tax = .national
  /-- [s13] 원문: "국세심판원이 원고의 심판청구를 당사자적격이 인정되지 않는다는 이유로 각하한 점" -/
  f2 : w.priorMerits = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "국세심판원으로 하여금 기본적 사실관계와 법률문제에 대하여 다시 판단할 수 있는 기회를 부여하였다고 보기 어려울 뿐만 아니라" -/
  a1 : ¬ w.opportunity
  /-- [s13] 원문: "원고로 하여금 또 전심절차를 거치게 하는 것이 가혹하다고 보이는 정당한 사유가 있다고 보기도 어렵다" -/
  a2 : ¬ w.harsh

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Excused w := by
  intro h
  cases h with
  | general _ ho _ => exact ha.a1 ho
  | superseding _ hp _ => simp [hf.f2] at hp

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨fun h => h, fun h => h⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2007Du25817
