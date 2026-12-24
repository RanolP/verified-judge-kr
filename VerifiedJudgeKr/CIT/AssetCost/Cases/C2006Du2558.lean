import VerifiedJudgeKr.CIT.AssetCost.Rules

/-!
# 대법원 2008-09-11 선고 2006두2558 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-11_2006두2558.md` (sha256 `2c38dd53dff30a54…`).
문장 대장: `docs/cit41/ledger/2006두2558.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.AssetCost.Cases.C2006Du2558

namespace I1

/-!
## 쟁점 2006두2558-1 — 보정용

법원의 결론: 과세처분(처분이 쓴 취득가액·익금 산정)이 적법하다
[s14] 원문: "같은 취지의 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: goodwill_excess
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 영업양도계약 당시" -/
  f1 : w.businessTransfer = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "객관적이고 공정한 평가를 거쳐 영업권으로 산정하였다고 보기 어려울" -/
  a1 : ¬ w.excessPowerEvaluated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ GoodwillAcquired w := by
  intro h
  exact ha.a1 h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    businessTransfer := true
    excessPowerEvaluated := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.AssetCost.Cases.C2006Du2558
