import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2014-01-23 선고 2013다56839 (주주총회결의부존재확인)

원문: precedent-kr `민사/대법원/대법원_2014-01-23_2013다56839.md` (sha256 `31f1d0b673749e68…`).
문장 대장: `docs/shmeet376/ledger/2013다56839.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2013Da56839

namespace I1

/-!
## 쟁점 2013다56839-1 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s36] 원문: "위와 같은 원심의 판단은 앞서 본 법리에 기초한 것으로서"

**미증명** (other): 순환: 의사록이 1인 주주인 원고의 의사에 따라 작성되었는지(soleDecided)가 다투어졌다. 의사록은 질권자인 은행이 위임장에 기초해 만들었고, 그것이 위임 범위 안이어서 원고의 의결로 본다는 것은 법원의 결론(s33, s35)이다. 대리행사와 위임 범위를 원자 사실에서 판단하는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "이 사건 주주총회가 실제 개최되지는 아니하였지만" -/
  f1 : w.held = some false
  /-- [s22] 원문: "원고는 소외 1로부터 그가 보유하고 있던 피고 발행 주식 전부를 인수하였고" -/
  f2 : w.soleShareholder = some true
  /-- [s25] 원문: "2011. 8. 18. 원고를 대리한 소외 6 은행 직원 소외 3이 참석한 상태에서" -/
  f3 : w.meetingDate = some 20110818

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some false
    soleShareholder := some true
    meetingDate := some 20110818 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다56839-2 — 보정용

법원의 결론: 결의에 그런 하자가 없거나 치유되었다
[s30] 원문: "이 사건 위임장이 원고 주주의결권을 포괄적으로 위임한 것이라거나 이 사건 주주총회에서의 의결권 행사가 원고의 위임 범위를 벗어난 것이어서 무효라는 원고의 주장을 배척한 원심의 판단은 이와 같은 취지로서"

**미증명** (rule_gap): 의결권의 대리행사(제368조 제2항)를 포괄적으로 위임할 수 있는지, 담보권 실행을 위한 약정에 따라 위임받은 의결권의 행사가 위임 범위 안인지에 관한 규칙과 어휘가 없다.
-/

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2013Da56839
