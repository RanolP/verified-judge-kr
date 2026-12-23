import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2003-11-14 선고 2002두6422 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-11-14_2002두6422.md` (sha256 `d62db4b6bea60c7b…`).
문장 대장: `docs/pit98/ledger/2002두6422.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2002Du6422

namespace I1

/-!
## 쟁점 2002두6422-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s9] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 대법원 판결문은 일반 법리(s8)와 '같은 취지의 원심판결은 정당하다'(s9)만 적고 이 사건의 사실을 적지 않았다. 재산분할 전 최초 취득일(priorAcq)이 언제인지, 이 사건 부동산이 재산분할로 이전받은 것이라는 인정사실, 처분이 전제한 취득시기를 말하는 구절이 모두 없다. 이 판결의 법리(Timing.division)는 priorAcq의 날짜가 있어야 쓸 수 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s9] 원문: "부동산의 취득시기에 관한 법리오해" -/
  f3 : w.acquisition = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquisition := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2002Du6422
