import VerifiedJudgeKr.CIT.BadDebt.Rules

/-!
# 대법원 2017-09-07 선고 2017두36588 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-09-07_2017두36588.md` (sha256 `3e87a5b36ab20952…`).
문장 대장: `docs/cit34/ledger/2017두36588.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.BadDebt.Cases.C2017Du36588

namespace I1

/-!
## 쟁점 2017두36588-1 — 검증용(사후 검증)

법원의 결론: 과세처분(대손 부인·익금산입·충당금 부인)이 적법하다
[s14] 원문: "피합병법인의 합병등기일이 속하는 사업연도의 손금으로 산입하여야 한다는 취지로 판단한 것은 정당하고"

**미증명** (no_facts): 영 제62조 제4항·제19조의2 제4항은 2007. 2. 28. 이후 합병분에 적용되는데 판결문에 합병일(합병등기일)을 적은 문장이 없다. 합병 당시 회수불능이 확정되었다는 판단과 승계 사실은 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "씨앤우방으로부터 이를 인수하여 대손금으로 손금에 산입하였다" -/
  f1 : w.succeededByMerger = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 합병 당시 이미 객관적으로 확정되었으므로" -/
  a1 : w.confirmedBeforeMerger
  /-- [s14] 원문: "법인세법 시행령 제19조의2 제1항 제8호" -/
  a2 : w.ground = .insolvency

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    succeededByMerger := true
    confirmedBeforeMerger := True
    ground := .insolvency }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.BadDebt.Cases.C2017Du36588
