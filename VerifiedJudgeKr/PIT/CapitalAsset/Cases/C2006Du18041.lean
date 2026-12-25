import VerifiedJudgeKr.PIT.CapitalAsset.Rules

/-!
# 대법원 2007-11-29 선고 2006두18041 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-29_2006두18041.md` (sha256 `50456c16f21ea3bb…`).
문장 대장: `docs/pit94/ledger/2006두18041.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.CapitalAsset.Cases.C2006Du18041

namespace I1

/-!
## 쟁점 2006두18041-1 — 보정용

법원의 결론: 과세대상 자산의 양도로 과세한 것이 적법하다
[s24] 원문: "원고 주장을 배척한 제1심판결을 그대로 유지한 것은 정당하고"

**미증명** (no_facts): 판결문에 원고의 주식(종류, 상장 여부, 지분율, 시가총액)을 말하는 인정사실 문장이 없다. 법원은 시행령 제157조 제5항 제2호의 해석과 효력만 판단했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2000. 12. 29. 법률 제6292호로 개정되기 전의 것) 제4조 제1항 제3호" -/
  f1 : w.lawBefore = some 6292

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s26] 원문: "이를 조세법률주의에 위반하여 무효라고 할 수는 없다" -/
  a1 : w.decreeValid

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6292
    decreeValid := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.CapitalAsset.Cases.C2006Du18041
