import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2011-09-29 선고 2009두11157 (법인세경정청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-09-29_2009두11157.md` (sha256 `1170a5feafffb622…`).
문장 대장: `docs/cit40/ledger/2009두11157.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2009Du11157

namespace I1

/-!
## 쟁점 2009두11157-1 — 보정용

법원의 결론: 처분(귀속 판단)이 적법하다
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 구상채권은 취득한 사업연도에 성숙되지 않았다는 판단 자체가 결론이다. 다른 기준일(회수·회수불능)은 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 2006. 12. 8. 이를 거부하는 이 사건 처분을 한 사실" -/
  f1 : w.disp = false
  /-- [s9] 원문: "보험계약자 등에 대해 취득하는 구상채권" -/
  f2 : w.item = .claim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := false
    item := .claim }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2009Du11157
