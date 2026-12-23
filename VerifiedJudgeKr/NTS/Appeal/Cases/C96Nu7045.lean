import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1996-09-06 선고 96누7045 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-09-06_96누7045.md` (sha256 `098de4683bbb690e…`).
문장 대장: `docs/nts55/ledger/96누7045.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C96Nu7045

namespace I1

/-!
## 쟁점 96누7045-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "원심판결에는 전심절차의 준수 여부에 관하여 심리를 다하지 아니하였거나 석명의무를 위반하여 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 부과처분이 통지된 날을 1994. 10. 10.이라고 단정할 수 없다고 하여 심리 미진·석명의무 위반으로 파기환송했을 뿐, 이의신청이 청구기간 안에 제기되었는지의 결론을 내지 않았다. 통지일은 인정된 사실이 없고(결정서의 1994. 10. 17. 기재는 단정할 수 없다는 근거로만 쓰였다), 이의신청일(1994. 12. 14.)은 파기된 원심 판단을 소개한 문장(s7)에만 있어 옮기지 않았다. 1998. 3. 1. 전 지방세 소송의 전치주의와 지방세 청구기간은 규칙에도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "지방세 이의신청에 대한 결정서 및 심사청구에 대한 결정서" -/
  f1 : w.tax = .localTax
  /-- [s11] 원문: "이 사건 부과처분에 대하여 이의신청을 받은 대구광역시장이나 심사청구를 받은 내무부장관" -/
  f2 : (w.claim .objection).made = true
  /-- [s11] 원문: "이 사건 부과처분에 대하여 이의신청을 받은 대구광역시장이나 심사청구를 받은 내무부장관" -/
  f3 : (w.claim .review).made = true
  /-- [s9] 원문: "지방세 이의신청에 대한 결정서 및 심사청구에 대한 결정서" -/
  f4 : ∃ d, (w.claim .objection).decided = some d
  /-- [s9] 원문: "지방세 이의신청에 대한 결정서 및 심사청구에 대한 결정서" -/
  f5 : ∃ d, (w.claim .review).decided = some d

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .localTax
    claim := fun s => match s with
      | .objection => { made := true, decided := some 19950101 }
      | .review => { made := true, decided := some 19950601 }
      | _ => {} }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, rfl⟩, ⟨_, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C96Nu7045
