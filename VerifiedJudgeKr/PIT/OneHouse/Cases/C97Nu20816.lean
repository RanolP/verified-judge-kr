import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1998-07-10 선고 97누20816 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-07-10_97누20816.md` (sha256 `dad1e534f13b721c…`).
문장 대장: `docs/pit_onehouse/ledger/97누20816.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu20816

namespace I1

/-!
## 쟁점 97누20816-1 — 옛 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "1세대 1주택의 비과세요건에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다고 할 것이다"

**미증명** (court_undetermined): 법원은 '양도 당시 고급주택이 아니면 거주·보유기간 산정에서 고급주택이었던 기간을 제외하지 않는다'는 법리만 밝혀 원심을 파기환송했고, 이 사건 주택이 1세대1주택 비과세 요건을 갖추었는지는 스스로 결론 내지 않았다. 판결문에는 양도일·취득일·거주기간·다른 주택 유무를 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항" -/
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

end VJK.PIT.OneHouse.Cases.C97Nu20816
