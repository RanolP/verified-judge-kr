import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1999-05-28 선고 97누16329 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-28_97누16329.md` (sha256 `81e4868a9f82bb7c…`).
문장 대장: `docs/nts55/ledger/97누16329.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C97Nu16329

namespace I1

/-!
## 쟁점 97누16329-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s14] 원문: "제3차 처분만이 이 사건 소송의 대상이 됨을 전제로, 피고의 본안전 항변을 배척한 것은 수긍이 가고"

**미증명** (rule_gap): 쟁점은 소송의 대상이 어느 처분인가이다(제1차 처분이 증액경정처분인 제3차 처분에 흡수되어 제3차 처분만이 쟁송의 대상이 된다). 쟁송 대상 처분을 정하는 법리는 규칙 밖이다. 제3차 처분에 대한 전심 요건 쪽으로도, 심사청구·심판청구를 했는지와 그 날짜, 결정 통지일, 소 제기일을 말하는 구절이 없다. 원심의 '제3차 처분에 대하여 적법한 전심절차를 거쳤고'(s9)는 증명하려는 결론(전심 요건 충족) 자체에 해당하는 평가라 판단 전제로 받지 않았다. 제3차 결정일(1993. 8. 5.)은 있으나 납세고지일은 적혀 있지 않아 처분일로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "상속인별 상속세액을 결정, 부과한 사실" -/
  f1 : w.tax = .national

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  exact ⟨rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C97Nu16329
