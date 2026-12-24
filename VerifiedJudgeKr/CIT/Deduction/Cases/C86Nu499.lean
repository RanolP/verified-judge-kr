import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1988-12-27 선고 86누499 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1988-12-27_86누499.md` (sha256 `c6c5c142e704cea0…`).
문장 대장: `docs/cit19/ledger/86누499.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C86Nu499

namespace I2

/-!
## 쟁점 86누499-2 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s15] 원문: "매출누락분과 매출원가를 제외한 나머지 비용에 관한 원심인정에 수긍이 가고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "그밖의 위 매출누락액에 대응하는 경비에 관하여는" -/
  f1 : w.claimsExtraCost = true
  /-- [s7] 원문: "원고가 장부 및 증빙등을 제시하지 못하고 관계장부상 소요된 경비를 발견할 수 없었고" -/
  f2 : w.noEvidence = true

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .unprovedExtra hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimsExtraCost := true
    noEvidence := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C86Nu499
