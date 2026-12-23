import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1998-05-29 선고 97누19465 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-05-29_97누19465.md` (sha256 `6354e16c47b81e82…`).
문장 대장: `docs/pit_onehouse/ledger/97누19465.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu19465

namespace I1

/-!
## 쟁점 97누19465-1 — 옛 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s10] 원문: "위 '1세대'의 해석에 관한 법리를 오해한 것으로 이는 판결 결과에 영향을 미쳤다 할 것이다"

**미증명** (court_undetermined): 대법원은 거주자의 배우자는 배우자라는 사실만으로 1세대를 구성한다는 법리만 밝히고(규칙의 InHousehold가 이미 그렇게 되어 있다) 사건을 다시 심리·판단하도록 환송했다. 이 사건 주택 양도가 비과세인지 결론을 내지 않았다. 배우자가 양도 당시 아파트를 소유했다는 것도 원심이 '소유하고 있었다고 하더라도'라고 가정했을 뿐 인정사실로 적은 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 14467
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu19465
