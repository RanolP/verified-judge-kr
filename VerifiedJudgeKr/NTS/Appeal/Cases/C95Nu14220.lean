import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1995-12-26 선고 95누14220 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-12-26_95누14220.md` (sha256 `8897560ee7dd7010…`).
문장 대장: `docs/nts55/ledger/95누14220.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C95Nu14220

namespace I1

/-!
## 쟁점 95누14220-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심판결에는 행정소송의 소송요건심리에 관한 법리를 오해하여 심리를 다하지 아니하였거나 석명의무를 위반함으로써 판결결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 처분의 통지를 받은 날이 1993. 12. 21.이라고 단정할 수 없다고 하여 심리 미진·석명의무 위반으로 파기환송했을 뿐, 심사청구가 청구기간 안에 제기되었는지(전심 요건을 갖추었는지)의 결론을 내지 않았다. 처분 통지일과 심사청구일은 인정된 사실이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 처분에 대한 심사청구를 받은 국세청장이나 심판청구를 받은 국세심판소장" -/
  f1 : w.tax = .national
  /-- [s8] 원문: "이 사건 처분에 대한 심사청구를 받은 국세청장이나 심판청구를 받은 국세심판소장" -/
  f2 : (w.claim .review).made = true
  /-- [s8] 원문: "이 사건 처분에 대한 심사청구를 받은 국세청장이나 심판청구를 받은 국세심판소장" -/
  f3 : (w.claim .tribunal).made = true
  /-- [s8] 원문: "원고의 심사청구 및 심판청구를 기각하였고" -/
  f4 : ∃ d, (w.claim .review).decided = some d
  /-- [s8] 원문: "원고의 심사청구 및 심판청구를 기각하였고" -/
  f5 : ∃ d, (w.claim .tribunal).decided = some d
  /-- [s8] 원문: "원고의 심사청구 및 심판청구를 기각하였고" -/
  f6 : (w.claim .review).reinvest = false
  /-- [s8] 원문: "원고의 심사청구 및 심판청구를 기각하였고" -/
  f7 : (w.claim .tribunal).reinvest = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .review => { made := true, decided := some 19940101 }
      | .tribunal => { made := true, decided := some 19940601 }
      | _ => {} }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, rfl⟩, ⟨_, rfl⟩, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C95Nu14220
