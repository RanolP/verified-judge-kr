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

이 판결이 스스로 세운 법리로 증명함: actual_builder, false_invoice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "공급자를 동산으로 한 세금계산서" -/
  f1 : .holder ∈ w.titled
  /-- [s20] 원문: "경남이 공사를 시작하자 원고는 그 선급금과 기성고에 따른 공사대금을 경남에" -/
  f2 : .behind ∈ w.operated
  /-- [s20] 원문: "원고는 그 선급금과 기성고에 따른 공사대금을 경남에" -/
  f3 : .behind ∈ w.received
  /-- [s20] 원문: "1989. 11.경 원고 등 3자가 공사속행의 합의를 함에 있어 경남이 동산의 건설업면허를 빌려 공사를 속행하되 세금계산서는 동산 명의로 교부하기로 약정하면서 그 합의서의 작성일을 당초 계약일인 같은 해 7. 26.로 함과 동시에 그 내용을 소급적용하기로 하고, 이에 따라 원고가 1989. 12. 31. 공급자를 동산으로, 공급가액을 200,000,000원으로 한 세금계산서 1매와" -/
  f4 : w.agreedNomineeInvoice = true

theorem holding (w : World) (hf : Findings w) : FalseSupplierNotDeductible w := by
  exact ⟨hf.f1, hf.f2, hf.f3, Or.inl hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    titled := [.holder],
    operated := [.behind],
    received := [.behind],
    agreedNomineeInvoice := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Substance.Cases.C96Nu617
