import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1985-02-26 선고 84누571 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-02-26_84누571.md` (sha256 `baf16297e9208a07…`).
문장 대장: `docs/vat21/ledger/84누571.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C84Nu571

namespace I1

/-!
## 쟁점 84누571-1 — hold-out(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s20] 원문: "국내사업장이 있다고 하더라도 이를 거치지 아니한 국내에서의 직접거래를 영세율적용 대상으로 본 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: pe_direct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "외국법인에게 용역을 공급한 경우" -/
  f1 : w.recipient = some .foreign
  /-- [s11] 원문: "국내사업장이 있다고 하더라도 그것이 배제된 채 외국법인과 직접 계약에 의하여" -/
  f2 : w.directNotViaPE = some true

theorem holding (w : World) (hf : Findings w) : RecipientQualifies w := by
  exact ⟨hf.f1, Or.inr hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipient := some .foreign
    directNotViaPE := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.ZeroRate.Cases.C84Nu571
