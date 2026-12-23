import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1992-07-28 선고 91누10695 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-28_91누10695.md` (sha256 `d539c7e3cab41b3d…`).
문장 대장: `docs/nts55/ledger/91누10695.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C91Nu10695

namespace I1

/-!
## 쟁점 91누10695-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s15] 원문: "원고가 전치절차를 경유하였음이 위와 같은 이상"

**미증명** (vocab_gap): 법원은 이의신청·심사청구·심판청구의 취지를 해석하여 이 사건 갑종근로소득세 부과처분에 대한 불복과 실질적 심리판단이 있었다고 보았다. 어느 청구가 '그 처분'에 대한 것인지의 해석은 World 어휘와 규칙에 없다(rules_notes도 규칙 밖이라고 적는다). 청구를 한 것으로 받더라도 Exhausted는 각 청구의 청구기간 준수(처분 통지일, 이의신청·심사 결정 통지일)와 심판 결정의 존재를 요구하는데, 판결문에는 처분일(1987. 7. 1.)과 원심이 적은 청구일(87. 7. 1., 87. 9. 9., 87. 12. 28.)만 있고 통지일이 없다. 그 청구일도 원심이 다른 처분에 대한 청구로 보면서 적은 것이라 인정사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1987. 7. 1.이 사건 갑종근로소득세의 부과처분을 하였음에도" -/
  f1 : w.tax = .national
  /-- [s10] 원문: "1987. 7. 1.이 사건 갑종근로소득세의 부과처분을 하였음에도" -/
  f2 : w.dispDate = some 19870701

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "소득금액변동통지 자체의 취소를 구하는 것이 아니라 그에 뒤따른 과세처분에 대하여 불복하는 취지임을 알아보기에는 충분하고" -/
  a1 : (w.claim .objection).made = true
  /-- [s12] 원문: "소득금액변동통지 자체의 취소를 구하는 것이 아니라 그에 뒤따른 과세처분에 대하여 불복하는 취지임을 알아보기에는 충분하고" -/
  a2 : (w.claim .review).made = true
  /-- [s12] 원문: "소득금액변동통지 자체의 취소를 구하는 것이 아니라 그에 뒤따른 과세처분에 대하여 불복하는 취지임을 알아보기에는 충분하고" -/
  a3 : (w.claim .tribunal).made = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19870701
    claim := fun _ => { made := true } }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C91Nu10695
