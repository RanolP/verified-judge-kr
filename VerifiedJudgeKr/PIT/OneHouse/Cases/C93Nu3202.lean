import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-08-24 선고 93누3202 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-08-24_93누3202.md` (sha256 `23a3bb283efe9ec9…`).
문장 대장: `docs/pit_onehouse/ledger/93누3202.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu3202

namespace I1

/-!
## 쟁점 93누3202-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s8] 원문: "1주택의 일부를 양도한 것에 불과하여 양도소득세 비과세 대상에 해당된다 할 것이다"

**미증명** (no_facts): 판결문에 양도일, 취득일, 보유·거주기간, 세대의 다른 주택 유무를 말하는 구절이 없다. 있는 것은 '원심이 확정한 바와 같이 원고가 비과세 요건을 갖춘 1세대 1주택과 이에 부수되는 토지에 대한 각 10분의 1 지분을 소외 9인에게 각 양도한 것이라면'이라는 구절뿐인데, '비과세 요건을 갖춘 1세대 1주택'은 결론(OneHouse w) 자체여서 판단 전제로 받으면 순환이다. 표기도 양도일도 없어 조문 버전도 정할 수 없다. 이 판결의 쟁점인 분할양도(구 시행규칙 제6조 제2항 후단: 지분 양도는 1주택의 분할양도가 아니라 일부 양도)는 Rules.lean에 옮겨져 있지도 않다. 그런데 양도일이 없으면 반대 결론(¬ OneHouse w)은 증명된다. RefDate가 양도일(w.transfer)이 none이면 거짓이어서 PeriodOk w가 거짓이 되기 때문이다. 사실이 뒷받침하는 결론이 아니라 규칙이 '모름'을 '없음'으로 읽은 결과다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C93Nu3202
