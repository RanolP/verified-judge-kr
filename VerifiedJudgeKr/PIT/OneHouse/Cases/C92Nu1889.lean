import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1992-05-12 선고 92누1889 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-05-12_92누1889.md` (sha256 `f962c9dcce2876bf…`).
문장 대장: `docs/pit_onehouse/ledger/92누1889.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C92Nu1889

namespace I1

/-!
## 쟁점 92누1889-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "“1세대 1주택”의 비과세요건에 관한 법리를 오해한 나머지 심리를 제대로 하지 아니한 위법이 있다"

**미증명** (court_undetermined): 대법원은 '철거 당시 종전 주택이 1세대1주택 비과세요건을 갖추었다면 나대지로 양도되었다는 이유만으로 과세할 수 없다'는 법리를 밝혔을 뿐, 종전 주택이 원고가 신축한 단독주택이었는지, 도시계획사업으로 철거되었는지, 세대에 다른 주택이 없었는지는 '원고가 주장하고 있는 바와 같이 … 라면'이라는 가정으로만 말하고 심리 미진으로 파기환송했다. 주택 신축(1980. 3.경)·철거(1982. 11.경)는 원고 주장으로만 적혀 있어 인정사실로 옮기지 않았다. 부수토지(appurtenant) 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령(1989.8.1. 대통령령 제12767호로 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 12767
  /-- [s8] 원문: "1989.4.18. 소외 2에게 이를 양도한 사실" -/
  f3 : w.transfer = some 19890418
  /-- [s13] 원문: "이 사건 토지가 나대지의 상태로 양도되었다는 점" -/
  f4 : w.subject = .land

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12767
    transfer := some 19890418
    subject := .land }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C92Nu1889
