import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-12-26 선고 97누7479 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-12-26_97누7479.md` (sha256 `3feeb21d66c51714…`).
문장 대장: `docs/pit_onehouse/ledger/97누7479.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu7479

namespace I1

/-!
## 쟁점 97누7479-1 — 옛 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s12] 원문: "원고와 자녀 1인이 이 사건 주택에서 3년 이상 거주한 것이라면, 이 사건 주택은 양도소득세 비과세 대상인 1세대 1주택에 해당한다고 할 것이다"

**미증명** (no_facts): 3년 거주 요건(Res w 36 ∧ HoldBy w e 3)에 필요한 취득일을 말하는 구절이 없다. 판결문은 '이 사건 주택을 취득할 무렵인 1989. 6. 1.부터' 거주했다고만 적어 취득일이 1989. 6. 29. 이전인지, 취득일 이후의 거주가 36개월 이상인지 정해지지 않는다. 법원의 결론도 '3년 이상 거주한 것이라면'이라는 조건부이고 나머지 상고이유 판단을 생략한 채 파기환송했다. 양도일 현재 다른 주택이 없다는 구절도 없다. 또 '세대원 전원이 거주할 필요는 없다'는 이 판결의 법리는 규칙에 없다(resMonths는 세대의 거주기간).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 14083
  /-- [s12] 원문: "이 사건 주택의 양도시인 1992. 6. 29.까지 거주하였음을 알 수 있는바" -/
  f3 : w.transfer = some 19920629
  /-- [s12] 원문: "이 사건 주택의 양도시인 1992. 6. 29.까지 거주하였음을 알 수 있는바" -/
  f4 : w.subject = .house

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14083
    transfer := some 19920629 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu7479
