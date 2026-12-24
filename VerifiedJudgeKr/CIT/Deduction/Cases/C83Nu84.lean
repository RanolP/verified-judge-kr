import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1984-04-10 선고 83누84 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-10_83누84.md` (sha256 `dec64833eccaf2f5…`).
문장 대장: `docs/cit19/ledger/83누84.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C83Nu84

namespace I3

/-!
## 쟁점 83누84-3 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s14] 원문: "할인수수료 금 52,146,560원을 초과하여 비용을 지출하였다고 볼 자료가 없다고 한 원심의 조치에 수긍이 가며"

**미증명** (rule_gap): 근거 문장은 원고가 별도 비용을 주장했다는 사실을 말하지 않는다. 별도 비용의 증명책임 법리는 이 판결에 없고, 규칙의 출처 법리는 누락수입에 대응하는 비용에 관한 것이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "할인수수료 금 52,146,560원을 초과하여 비용을 지출하였다고" -/
  f1 : w.claimsExtraCost = true
  /-- [s14] 원문: "볼 자료가 없다고 한 원심의 조치" -/
  f2 : w.noEvidence = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.claimsExtraCost = true ∧ w.noEvidence = true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claimsExtraCost := true
    noEvidence := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Deduction.Cases.C83Nu84
