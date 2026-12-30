import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2016-10-13 선고 2014다234032 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_2016-10-13_2014다234032.md` (sha256 `83077eafc98e5ad2…`).
문장 대장: `docs/opens65/ledger/2014다234032.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2014Da234032

namespace I1

/-!
## 쟁점 2014다234032-1 — 보정용

법원의 결론: 문제된 급여분을 감액할 수 있다
[s11] 원문: "재직기간이 합산되었더라도 공무원 재직기간에 대하여는 제한된 퇴직연금이 지급되어야 한다고 판단하였다"

**미증명** (no_facts): 판결은 구 공무원연금법 제64조 제1항에 따라 1/2로 감액된 연금을 받고 있었다고만 하고, 감액사유가 형(제1호)인지 파면(제2호)인지, 그 형의 내용과 확정일이나 파면일이 무엇인지 적지 않았다. 문제된 급여분의 기간도 없다. 그래서 공무원 재직기간분을 공무원연금법이 정한다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2006. 8. 1. 사립학교 사무직원으로 채용된 사실" -/
  f1 : w.scheme = some .school
  /-- [s11] 원문: "2006. 8. 1. 사립학교 사무직원으로 채용된 사실" -/
  f2 : w.schoolRole = some .clerk
  /-- [s11] 원문: "1980. 12. 22. 공무원으로 임용되어 2001. 12. 9. 면직되었는데" -/
  f3 : w.part = some (.prior .civil)
  /-- [s11] 원문: "2011. 9. 2. 퇴직한 사실" -/
  f4 : w.exit = some (.actual 20110902)
  /-- [s11] 원문: "재직기간이 합산되었더라도" -/
  f5 : w.merged = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Governs w .civil ∧ ¬ Governs w .school := by
  exact ⟨Or.inr hf.f3, by simp [Governs, hf.f3]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .school
    schoolRole := some .clerk
    part := some (.prior .civil)
    exit := some (.actual 20110902)
    merged := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2014Da234032
