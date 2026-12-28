import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2018-06-28 선고 2016다48297 (임금)

원문: precedent-kr `민사/대법원/대법원_2018-06-28_2016다48297.md` (sha256 `fd7a66bf593bf516…`).
문장 대장: `docs/overt56/ledger/2016다48297.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2016Da48297

namespace I1

/-!
## 쟁점 2016다48297-1 — 검증용(사후 검증)

법원의 결론: 1년 근로에 따른 연차휴가권(제60조 제1항)이 생기지 않았다
[s18] 원문: "원고 등은 만 61세가 되는 해의 근로에 대한 대가로서의 연차휴가에 관한 권리를 취득할 수 없다"

**미증명** (other): 순환: 다툰 점은 근로관계가 12. 31. 끝났는지 다음 해 1. 1. 끝났는지다. 12. 31. 근로관계가 당연히 종료하였다는 구절(s15, s18)은 그에 대한 법원의 결론이어서 outlasted = some false로 받지 않았다. 정년 규정(s10)과 정년퇴직 사실(s9)에서 종료일을 끌어내는 규칙은 없고, 그 해가 몇 년인지도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제60조 제1항" -/
  f1 : w.leaveLaw = some .act6974
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.earlierAccrual = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    leaveLaw := some .act6974 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2016Da48297
