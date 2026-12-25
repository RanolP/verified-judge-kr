import VerifiedJudgeKr.NTS.Substance.Rules

/-!
# 대법원 1996-12-10 선고 96누617 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-12-10_96누617.md` (sha256 `fc9b14116c36828d…`).
문장 대장: `docs/nts14/ledger/96누617.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Substance.Cases.C96Nu617

namespace I1

/-!
## 쟁점 96누617-1 — hold-out(사후 검증)

법원의 결론: 과세처분(또는 과세관청의 처리)이 적법하다
[s23] 원문: "판결에 영향을 미친 위법"

이 판결이 스스로 세운 법리로 증명함: false_invoice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "공급자를 동산으로 한 세금계산서" -/
  f1 : .holder ∈ w.titled
  /-- [s20] 원문: "경남이 공사를 시작하자" -/
  f2 : .behind ∈ w.operated
  /-- [s20] 원문: "원고는 그 선급금과 기성고에 따른 공사대금을 경남에" -/
  f3 : .behind ∈ w.received

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s22] 원문: "알지 못한 점에 과실이 없다고 할 수 없을 것" -/
  a1 : w.recipientAtFault

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : FalseSupplierNotDeductible w := by
  exact ⟨hf.f1, hf.f2, hf.f3, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    operated := [.behind],
    received := [.behind],
    recipientAtFault := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C96Nu617
