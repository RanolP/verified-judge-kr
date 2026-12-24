import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1989-11-14 선고 88누6412 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-14_88누6412.md` (sha256 `30747f0cd462112b…`).
문장 대장: `docs/cit19/ledger/88누6412.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C88Nu6412

namespace I1

/-!
## 쟁점 88누6412-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s12] 원문: "원고의 비용지출만을 들어 손금으로 판단한 원판결은 위법하다고 하지 않을 수 없다"

이 판결이 스스로 세운 법리로 증명함: others_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "수출상인 원고가 사전약정에 따라 은행에 지급하게 된 보상조의 이자" -/
  f1 : w.paid = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "수입상이 부담하여야 할 것을 원고가 은행과의 약정에 따라 대신 지급한 것" -/
  a1 : w.othersBurden

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotDeductible w := by
  exact .paidForOthers hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true
    othersBurden := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C88Nu6412
