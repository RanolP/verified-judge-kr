import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1990-01-23 선고 89누923 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-01-23_89누923.md` (sha256 `dbfb7595da04e010…`).
문장 대장: `docs/nts55/ledger/89누923.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C89Nu923

namespace I1

/-!
## 쟁점 89누923-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s22] 원문: "나머지 원고들은 다시 전심절차를 거칠 필요없이 제소할 수 있다고 보아야할 것이다"

**미증명** (no_facts): 규칙의 Excused.general은 다른 처분(같은 처분의 다른 납세의무자 부분)에 대한 본안 결정(priorMerits), 판단 기회(opportunity), 가혹함(harsh)을 요구한다. 판결문은 민병호가 심사청구·심판청구 절차를 '거쳤다'고만 하고 그 결정이 본안 결정(각하 아님)인지 적지 않았으며, 다시 거치게 하는 것이 가혹하다는 판단 구절도 없다("거듭 거치도록 요구할 합리적인 필요성이 없다"고만 했다). 이 판결의 법리(공동상속인 대표자가 전심절차를 거치면 나머지 상속인은 거칠 필요가 없다)는 규칙에 따로 옮겨져 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고들이 이 사건 상속세등 납세고지서를 송달받은 후" -/
  f1 : w.tax = .national
  /-- [s10] 원문: "나머지 원고들은 자신들의 이름으로 심사청구등 국세기본법 소정의 전심절차를 거친 바 없음" -/
  f2 : (w.claim .review).made = false
  /-- [s10] 원문: "나머지 원고들은 자신들의 이름으로 심사청구등 국세기본법 소정의 전심절차를 거친 바 없음" -/
  f3 : (w.claim .tribunal).made = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "과세대상인 유산전체에 대한 상속세의 과세표준과 세액에 대하여 다시 검토하고 시정할 수 있는 기회가 충분히 주어진 것이어서" -/
  a1 : w.opportunity

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun _ => {}
    opportunity := True }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl⟩, ⟨trivial⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C89Nu923
