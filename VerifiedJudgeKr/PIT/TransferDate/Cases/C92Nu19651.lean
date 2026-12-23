import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1993-09-14 선고 92누19651 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-09-14_92누19651.md` (sha256 `89826eb0ba125849…`).
문장 대장: `docs/pit98/ledger/92누19651.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C92Nu19651

namespace I1

/-!
## 쟁점 92누19651-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "원심판결을 파기하고 다시 심리판단하게 하기 위하여 사건을 원심법원에 환송하기로"

**미증명** (court_undetermined): 대법원은 취득원인이 서울특별시의 공사비 지급에 갈음한 양도라는 원심 인정(s11)과 1974. 4. 20.에도 취득할 토지가 확정되지 않았다는 원심의 가정적 판단(s12)을 채증법칙 위반·법리오해로 파기하고 다시 심리하도록 환송했다. 취득시기가 어느 날인지, 처분이 적법한지는 스스로 정하지 않았다('특별한 다른 사정이 없는 한 1972. 10. 21. 환지예정지 지정 당시 이미 특정되어 있었다고 보는 것이 상당'이라고만 했다). 그 유보된 판단은 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s12] 원문: "그 취득일은 원고가 소유권이전등기를 한 1989.12.6.로 보아야 할 것이라고 가정적인 판단을 하고 있으나" -/
  f3 : w.acquisition = true
  /-- [s10] 원문: "원고는 토지소유자들과 체결한 1973.8.12.자 환지보장계약에 따라서 공사비의 지급에 갈음하여 이 사건 토지의 소유권을 이전받은 것" -/
  f4 : w.kind = .other
  /-- [s10] 원문: "원고는 토지소유자들과 체결한 1973.8.12.자 환지보장계약에 따라서" -/
  f5 : w.contract = some 19730812
  /-- [s10] 원문: "1989.11.12.자로 환지처분을 정정하면서 편의상 이 사건 토지를 체비지로 정하여 12.2.자로 서울특별시의 명의로 소유권보존등기를 경료한 다음 12.6. 원고의 명의로 소유권이전등기를 경료한 사실" -/
  f6 : w.reg = some 19891206
  /-- [s8] 원문: "원고가 1989.12.6.에 11.30. 양도를 원인으로 한 소유권이전등기를 하였다가" -/
  f7 : w.regCause = some 19891130
  /-- [s8] 원문: "12.18. 소외 1에게 양도한 사실" -/
  f8 : w.transferDate = some 19891218
  /-- [s8] 원문: "그 취득일은 1973.8.12.인데 소득세법(1974.12.24. 법률 제2705호) 부칙 제16조에 따라 취득의제일을 1977.1.1.로 보아" -/
  f9 : w.premise = some (.on 19730812)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acquisition := true
    kind := .other
    contract := some 19730812
    reg := some 19891206
    regCause := some 19891130
    transferDate := some 19891218
    premise := some (.on 19730812) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C92Nu19651
