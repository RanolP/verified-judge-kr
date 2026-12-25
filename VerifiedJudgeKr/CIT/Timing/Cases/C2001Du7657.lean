import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 2002-10-11 선고 2001두7657 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-10-11_2001두7657.md` (sha256 `8e21aaa26d856f1a…`).
문장 대장: `docs/cit40/ledger/2001두7657.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C2001Du7657

namespace I1

/-!
## 쟁점 2001두7657-1 — 보정용

법원의 결론: 처분(귀속 판단)이 위법하다
[s9] 원문: "원심의 인정과 판단은 정당하고"

**미증명** (no_facts): 인도일(공사 완료일)과 문제된 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 공사에 관한 원고의 장부 내용이 불비하여" -/
  f1 : w.item = .progress

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "공사의 작업진행율이 분명하지 아니한 때에 해당" -/
  a1 : w.progressUnknown

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .progress }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C2001Du7657
