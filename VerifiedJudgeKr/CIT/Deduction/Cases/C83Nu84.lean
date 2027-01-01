import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1984-04-10 선고 83누84 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-04-10_83누84.md` (sha256 `dec64833eccaf2f5…`).
원심: 서울고등법원 1983-02-01 선고 81구776, precedent-kr `세무/하급심/서울고등법원_1983-02-01_81구776.md` (sha256 `dae8f9ca1ee3dadb…`).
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
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 서울고등법원 1983-02-01 선고 81구776 · a28] 원문: "원고의 전 거증에 의하더라도 위 할인료이외에 원고가 추가로 이자를 부담하였다고 볼 자료가 없으므로"
  상급심이 수긍함: [s14] "할인수수료 금 52,146,560원을 초과하여 비용을 지출하였다고 볼 자료가 없다고 한 원심의 조치에 수긍이 가며" -/
  a1 : w.taxpayerNoProof = true
  /-- [s14] 원문: "볼 자료가 없다고 한 원심의 조치" -/
  a2 : w.noEvidence = true

theorem holding (w : World) (ha : Assessments w) : NotDeductible w := by
  exact .absentCost ha.a2 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    noEvidence := true
    taxpayerNoProof := true }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT.Deduction.Cases.C83Nu84
