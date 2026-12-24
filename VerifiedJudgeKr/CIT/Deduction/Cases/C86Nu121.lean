import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1988-05-24 선고 86누121 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-05-24_86누121.md` (sha256 `36e1d93db7f4a932…`).
문장 대장: `docs/cit19/ledger/86누121.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C86Nu121

namespace I2

/-!
## 쟁점 86누121-2 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s40] 원문: "원심까지 그러한 입증을 않고 있는 원고 소송대리인으로서는 법률심인 당원에서 새로이 비난할 수는 없으므로 소론은 받아들일 수 없다"

이 판결이 스스로 세운 법리로 증명함: absent_cost
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s37] 원문: "그것을 인정할 증거자료를 발견할 수 없었음" -/
  f1 : w.noEvidence = true
  /-- [s40] 원문: "사실심인 원심까지 그러한 입증을 않고 있는" -/
  f2 : w.taxpayerNoProof = true

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .absentCost hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noEvidence := true
    taxpayerNoProof := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C86Nu121
