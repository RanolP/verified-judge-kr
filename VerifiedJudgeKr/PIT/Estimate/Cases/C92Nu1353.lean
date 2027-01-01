import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1992-09-14 선고 92누1353 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-14_92누1353.md` (sha256 `eca1bd661ded52a3…`).
문장 대장: `docs/pit80/ledger/92누1353.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C92Nu1353

namespace I2

/-!
## 쟁점 92누1353-2 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s18] 원문: "그 부분추계에 터잡은 이 사건 종합소득세의 과세표준 등 산정방식이 적법하다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: mixed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "같은 1987. 제1기분 과세기간의 실지조사한 다른 3개월분의 수입" -/
  f1 : (⟨.incomeTax, 1987, 1⟩ : TaxObject) ∈ w.auditedParts
  /-- [s17] 원문: "피고가 위와 같이 추계한 3개월분의 수입을" -/
  f2 : (⟨.incomeTax, 1987, 1⟩ : TaxObject) ∈ w.estimatedParts

theorem holding (w : World) (hf : Findings w) : Mixed w := by
  exact ⟨_, hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auditedParts := [⟨.incomeTax, 1987, 1⟩]
    estimatedParts := [⟨.incomeTax, 1987, 1⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Estimate.Cases.C92Nu1353
