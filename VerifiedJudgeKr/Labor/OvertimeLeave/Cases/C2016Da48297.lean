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

법원의 결론: 연차휴가권(또는 수당 청구권)이 생기지 않았다
[s18] 원문: "원고 등은 만 61세가 되는 해의 근로에 대한 대가로서의 연차휴가에 관한 권리를 취득할 수 없다"

**미증명** (no_facts): 만 61세가 되는 해가 몇 년인지 적은 구절이 없어 1년의 마지막 날(yearEnd)과 근로관계의 마지막 날(endDate)을 날짜로 옮길 수 없다. 12. 31. 근로관계가 끝났다는 구절(s18)은 이 사건에서 다툰 점에 대한 판단이기도 하고, 정년 규정에서 종료일을 끌어내는 어휘와 규칙도 없다.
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
