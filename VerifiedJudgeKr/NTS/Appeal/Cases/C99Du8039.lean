import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2001-03-27 선고 99두8039 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-03-27_99두8039.md` (sha256 `db1f39b690561ccb…`).
문장 대장: `docs/nts55/ledger/99두8039.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C99Du8039

namespace I1

/-!
## 쟁점 99두8039-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s12] 원문: "원고 2는 독자적으로 전심절차를 거치지 않고서는 이 사건 부과처분의 취소청구소송을 제기할 수 없다고 보아 원고 2의 이 사건 소를 각하하였다"

**미증명** (no_facts): 전심 요건의 흠(NotExhausted)은 필요한 청구를 하지 않았다는 사실(made = false)이나 청구기간을 넘겼다는 날짜(수령일·청구일)에서 나온다. 판결문에는 원고 2가 심사청구·심판청구를 하지 않았다고 적은 구절도, 청구일·통지일도 없다("판시와 같은 사실을 인정한 다음"으로 생략). 오히려 경비원의 우편물 수령권한을 따진 부분(s9)은 원고 2가 청구를 했으나 기간을 넘긴 사안일 가능성을 보여 주어 "청구하지 않았다"로 옮길 수 없다. 법원이 정당한 사유를 부정한 판단(판단 기회 없음, 가혹하지 않음)은 판단 전제로 옮겼으나, 규칙의 Unlawful은 본문 요건의 흠이라 이것만으로는 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고들에 대한 이 사건 각 처분은 소외인이 원고들에게 신주 인수자금을 증여한 것이라는 점에서 공통될 뿐 원고들에게 개별적으로 별개의 신주 인수자금을 증여한 것을 과세원인으로 하고 있는 데다가" -/
  f1 : w.tax = .national

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 원고는 부재시의 등기우편물 등의 수령권한을 아파트 경비원에게 묵시적으로 위임한 것이라고 봄이 상당하다고 판단하였는바" -/
  a1 : w.agentAuthorized
  /-- [s12] 원문: "원고 2에 대한 과세처분에 관한 사실관계와 법률문제에 대하여도 판단할 수 있는 기회를 부여하였다고 볼 수 없음은 물론" -/
  a2 : ¬ w.opportunity
  /-- [s12] 원문: "원고 2로 하여금 별도로 전심절차를 거치게 하는 것이 가혹하다고 볼 사정도 없으므로" -/
  a3 : ¬ w.harsh

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    agentAuthorized := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl⟩, ⟨trivial, not_false, not_false⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C99Du8039
