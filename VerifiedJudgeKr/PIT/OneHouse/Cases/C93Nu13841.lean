import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1994-01-28 선고 93누13841 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-01-28_93누13841.md` (sha256 `7021dc6420b812f3…`).
문장 대장: `docs/pit_onehouse/ledger/93누13841.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu13841

namespace I1

/-!
## 쟁점 93누13841-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심으로서는 과연 원고의 주장과 같은 명의신탁 사실이 인정되어 원고가 위 아파트를 5년 이상 보유한 사실이 있는지 여부 등을 살핀 다음 위 주장이 받아들일 수 있는 주장인지에 대하여 판단을 하였어야 함에도 불구하고"

**미증명** (court_undetermined): 대법원은 5년 이상 보유하면 거주하지 않았어도 비과세 대상이고 5년 보유는 등기부등본 외의 자료로도 입증할 수 있다는 법리만 밝히고, 명의신탁 사실과 5년 이상 보유 여부를 심리하라고 파기환송했다. 취득일(보유기간)이 확정되지 않아 결론이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s9] 원문: "2년도 안된 1991.7.11. 양도한 사실은 원고가 이를 자인하고 있으며" -/
  f3 : w.transfer = some 19910711
  /-- [s9] 원문: "원고가 위 아파트에 거주한 사실이 없고" -/
  f4 : w.resMonths = some 0

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 19910711
    resMonths := some 0 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C93Nu13841
