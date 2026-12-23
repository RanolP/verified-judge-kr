import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2009-12-24 선고 2009두13702 (양도소득세경정처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-12-24_2009두13702.md` (sha256 `7ab650ecb258401a…`).
문장 대장: `docs/pit_onehouse/ledger/2009두13702.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2009Du13702

namespace I1

/-!
## 쟁점 2009두13702-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 아파트의 양도일이 없고 '개정되기 전의 것' 표기도 없어, 조합원입주권을 주택 수에 넣는 법 제89조 제2항(법률 제7837호, 2006. 1. 1. 이후 양도분)이 이 양도에 적용되는지(LawOn w 7837 20060101)를 규칙으로 정할 수 없다. 분양권(조합원입주권)의 소유자가 누구인지('원고 등 1세대'), 그 밖의 특례(제156조의2 등)가 적용되지 않는다는 판단 구절도 없다. 원심이 인정한 사실은 '판시와 같은 사실'로만 인용되어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none
  /-- [s9] 원문: "이 사건 아파트를 양도한 것이어서" -/
  f4 : w.subject = .house
  /-- [s9] 원문: "이 사건 분양권은 2006. 1. 1. 이후에 관리처분계획이 인가된 것이므로" -/
  f5 : ∃ o, o ∈ w.others ∧ o.kind = .memberRight ∧ ∃ ap, o.approval = some ap ∧ 20060101 ≤ ap

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    others := [{ kind := .memberRight, approval := some 20060101 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2009Du13702
