import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2004-07-22 선고 2003두5624 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-07-22_2003두5624.md` (sha256 `6c7bc922ab0dc977…`).
문장 대장: `docs/cit40/ledger/2003두5624.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2003Du5624

namespace I1

/-!
## 쟁점 2003두5624-1 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s9] 원문: "원심의 인정 및 판단은 정당하고"

**미증명** (no_facts): 1996 사업연도의 기간과 환입(계상)한 날짜가 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 1996 사업연도에 이 사건 운용리스계약의 중도해지로 인하여 리스이용자 또는 보증인으로부터 회수한 금액(규정손실금)" -/
  f1 : w.item = .claim

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "위 규정상의 일반적으로 공정·타당하다고 인정되는 기업회계기준에 해당하는 리스회계처리기준에 따른 것" -/
  a1 : w.fairPractice

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .claim }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2003Du5624
