import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1981-03-10 선고 80누303 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1981-03-10_80누303.md` (sha256 `1ce40a876f4c3f9d…`).
문장 대장: `docs/pit98/ledger/80누303.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C80Nu303

namespace I1

/-!
## 쟁점 80누303-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "위 토지의 등기부상 양도일자가 곧 바로 양도소득세에 있어서의 양도시기가 된다고 단정한 것은 양도시기에 관한 법리를 오해함으로써 심리를 다하지 아니한 잘못이 있다"

**미증명** (court_undetermined): 대법원은 신고가 없다고 해서 등기부상 양도일자를 양도시기로 보는 법리는 없고 양도시기는 증거로 인정해야 한다며 심리미진으로 파기환송했다. 실제 양도시기(계약금 외 대가를 영수한 날 등)는 정해지지 않았고, 그런 날을 말하는 인정사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s16] 원문: "자산의 양도시기는 증거에 의하여 이를 인정하여야 할 것" -/
  f3 : w.acquisition = false
  /-- [s8] 원문: "동 토지의 등기부상 양도일로 되어 있는 1978.2.25에 이를 타에 양도한 것으로 보고" -/
  f4 : w.premise = some (.on 19780225)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    premise := some (.on 19780225) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C80Nu303
