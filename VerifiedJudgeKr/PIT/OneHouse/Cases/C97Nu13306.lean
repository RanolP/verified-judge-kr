import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1998-07-10 선고 97누13306 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-10_97누13306.md` (sha256 `96b52b543f2240bb…`).
문장 대장: `docs/pit_onehouse/ledger/97누13306.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu13306

namespace I1

/-!
## 쟁점 97누13306-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s9] 원문: "원고가 1세대 2주택을 보유한 것임을 전제로 한 이 사건 부과처분은 위법하다 하여 이를 취소하였는바, 원심의 이와 같은 조치는 위 구 소득세법시행령 규정 내용에 따른 것으로 정당하고"

**미증명** (rule_gap): 법원은 구 시행령 제15조 제14항(공동상속주택은 지분이 같으면 그 주택에 거주하는 상속인만을 소유자로 본다)을 양도하는 공동상속주택 자체에 적용해, 원고를 이 사건 주택의 소유자로 보지 않으므로 1세대 2주택 전제의 과세가 위법하다고 했다. 규칙의 Single은 다른 주택(1993. 8. 10. 취득)이 있으면 일시적 2주택·SpecialOk(다른 주택이 상속주택 등인 경우)만 두고 있어, 양도 주택이 공동상속주택이고 양도자가 그 소유자로 의제되지 않는 경우를 담고 있지 않다. 법원은 일시적 2주택 요건도 따로 갖출 필요가 없다고 했다(s10). 원심 인정사실의 매도일 1994. 12. 23.(s9)을 인정사실에 넣으면 반대 결론(¬ OneHouse w)이 증명된다(원인은 위의 규칙 공백). 지금 대장에는 양도일이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 14467
  /-- [s9] 원문: "1994. 12. 23. 소외 1 등과 함께 이 사건 주택을 매도하였는데" -/
  f3 : w.subject = .house
  /-- [s9] 원문: "원고는 1984. 4. 4. 부친의 사망으로 모친인 소외 1 및 동생인 소외 2와 함께 이 사건 주택의 각 3분의 1지분을 상속한 후" -/
  f4 : w.acquired = some 19840404
  /-- [s9] 원문: "1993. 8. 10. 다른 주택을 취득하고" -/
  f5 : w.others = [{ acquired := some 19930810 }]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    acquired := some 19840404
    others := [{ acquired := some 19930810 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu13306
