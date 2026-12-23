import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 1995-06-30 선고 94누8402 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-06-30_94누8402.md` (sha256 `63b4e27b1a765a45…`).
문장 대장: `docs/inh60/ledger/94누8402.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C94Nu8402

namespace I3

/-!
## 쟁점 94누8402-3 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s18] 원문: "이 사건 임야 및 상가의 시가에 대하여 심리판단하지도 아니한 채 판시와 같은 이유만으로 기준시가에 의하여 그 가액을 평가하였음은 상속재산평가에 관한 법리를 오해한 위법이나 필요한 심리를 다하지 아니한 위법을 저지른 것이라 할 것이고"

**미증명** (court_undetermined): 대법원은 임야·상가의 취득가액을 상속개시 당시의 시가로 볼 여지가 충분히 있다고만 하고(s17), 원심이 그 취득가액을 시가로 인정할 수 있는지 심리·판단하지 않았다는 이유로 파기환송했다(s18). 취득가액이 시가인지, 기준시가에 의한 평가가 적법한지에 관한 결론을 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법 (1993.12.31. 법률 제4662호로 개정되기 전의 것) 제9조 제1항" -/
  f1 : w.act = some .old
  /-- [s15] 원문: "이 사건 상속재산 중 이 사건 임야 및 상가의 가액을 평가함에 있어서" -/
  f2 : w.cause = .inheritance
  /-- [s15] 원문: "피고가 이 사건 과세처분시 이에 대한 평가를 기준시가에 의하여 하고 있다" -/
  f3 : w.method = .supplementary
  /-- [s13] 원문: "금 1억 5,000만원으로 이 사건 임야를" -/
  f4 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.amount = 150000000
  /-- [s13] 원문: "금 9,800만원으로 이 사건 상가를" -/
  f5 : ∃ e, e ∈ w.evidence ∧ e.kind = .sale ∧ e.own = true ∧ e.amount = 98000000

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .old
    cause := .inheritance
    method := .supplementary
    evidence := [{ kind := .sale, amount := 150000000, date := none, own := true }, { kind := .sale, amount := 98000000, date := none, own := true }] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, ⟨_, List.mem_cons_self _ _, rfl, rfl, rfl⟩, ⟨_, List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl), rfl, rfl, rfl⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.Gift.Valuation.Cases.C94Nu8402
