import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2007-02-22 선고 2006두16397 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-02-22_2006두16397.md` (sha256 `988223821d858e31…`).
문장 대장: `docs/pit_onehouse/ledger/2006두16397.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2006Du16397

namespace I1

/-!
## 쟁점 2006두16397-1 — 보정용

법원의 결론: 1세대1주택으로 비과세한다
[s24] 원문: "같은 취지의 원심의 판단은 옳고"

**미증명** (no_facts): 대법원 판결문은 법리(s8~s23)만 설시하고 '같은 취지의 원심의 판단은 옳고'라고만 했다. 양도 자산이 조합원 분양권이라는 사실, 양도일, 양도 당시 다른 주택이 없다는 사실, 1년 이상 거주, 질병 치료·요양 사유(부득이한 사유)를 이 사건에 관해 인정·판단한 구절이 없다(모두 일반 법리 문장에만 나온다). OneHouseExcused w의 SubjectOk·Single·Excused 어느 것도 전제를 댈 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [m3] 원문: "구 소득세법 시행령(2003. 12. 30. 대통령령 제18173호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 18173
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    decreeBefore := some 18173 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두16397-2 — 보정용

법원의 결론: 1세대1주택으로 비과세한다
[s29] 원문: "이 점에 관한 상고이유의 주장은 이유 없다"

**미증명** (no_facts): '1년 이상 거주' 요건에 세대 전원의 거주가 필요하지 않다는 법리(s27)만 있고, 이 사건에서 누가 얼마 동안 거주했는지, 부득이한 사유가 있는지를 인정·판단한 구절이 없다. 거주기간(resMonths)도 부득이한 사유(unavoidable)도 전제로 둘 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [m3] 원문: "구 소득세법 시행령(2003. 12. 30. 대통령령 제18173호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 18173
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    decreeBefore := some 18173 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C2006Du16397
