import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1985-10-08 선고 84누267 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-08_84누267.md` (sha256 `a47526407b9460fa…`).
원심: 대구고등법원 1984-03-15 선고 82구277, precedent-kr `세무/하급심/대구고등법원_1984-03-15_82구277.md` (sha256 `4b07b6df47b8d166…`).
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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고법인의 본사가 수표로 근로자들에게 직접 지급하였으며" -/
  f1 : w.wagePayer = some .foreignOffice
  /-- [s12] 원문: "그 비용을 원고의 국내지점 비용으로 계상한" -/
  f2 : w.wageExpensedAtBranch = true
  /-- [원심 대구고등법원 1984-03-15 선고 82구277 · a27] 원문: "그 나머지 금액(1976년 금 29,415,462원, 1977년 금 30,744,940원)은 원고의 외국인 근로자들에 대한 급여, 상여금 부분"
  상급심이 수긍함: [s12] "원심의 위 사실인정은 정당하게 시인되고" -/
  f3 : w.incomeYear = some 1976
  /-- [s12] 원문: "이 사건 원고에 대한 갑종 근로소득세등 원천제세부과처분" -/
  f4 : w.collected = true

theorem holding (w : World) (hf : Findings w) : CollectionUnlawful w := by
  exact .classB hf.f4 ⟨hf.f1, 1976, hf.f3, by decide⟩ (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    wagePayer := some .foreignOffice
    wageExpensedAtBranch := true
    incomeYear := some 1976
    collected := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C84Nu267
