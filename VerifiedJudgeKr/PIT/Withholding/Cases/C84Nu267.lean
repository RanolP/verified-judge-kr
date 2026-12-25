import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1985-10-08 선고 84누267 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-08_84누267.md` (sha256 `a47526407b9460fa…`).
문장 대장: `docs/pit127/ledger/84누267.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C84Nu267

namespace I3

/-!
## 쟁점 84누267-3 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s14] 원문: "동법 제142조 제1항은 갑종에 의한 근로소득금액에 대한 소득세의 원천징수의무를 규정하고 있을 뿐"

**미증명** (no_facts): 빠진 사실: 급여의 귀속연도. 1989. 1. 1. 전 소득분인지에 따라 국내지점 비용계상의 효과가 다른데, 판결의 1976·1977 사업연도(s11)는 법인세 추계조사에 관한 것이고 원천징수 대상 급여의 연도를 적은 문장이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고법인의 본사가 수표로 근로자들에게 직접 지급하였으며" -/
  f1 : w.wagePayer = some .foreignOffice
  /-- [s12] 원문: "그 비용을 원고의 국내지점 비용으로 계상한" -/
  f2 : w.wageExpensedAtBranch = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    wagePayer := some .foreignOffice
    wageExpensedAtBranch := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C84Nu267
