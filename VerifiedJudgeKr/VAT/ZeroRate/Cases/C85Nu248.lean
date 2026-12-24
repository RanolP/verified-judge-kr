import VerifiedJudgeKr.VAT.ZeroRate.Rules

/-!
# 대법원 1985-09-24 선고 85누248 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-09-24_85누248.md` (sha256 `7bd14d0dcc9f2c4b…`).
문장 대장: `docs/vat21/ledger/85누248.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.ZeroRate.Cases.C85Nu248

namespace I1

/-!
## 쟁점 85누248-1 — hold-out(사후 검증)

법원의 결론: 영세율을 적용한다(과세관행으로 보호하는 경우 포함)
[s19] 원문: "원심의 위 사실인정 및 판단은 정당하게 시인되고"

이 판결이 스스로 세운 법리로 증명함: pe_direct
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "외국법인과의 직접계약에 의하여" -/
  f1 : w.recipient = some .foreign
  /-- [s18] 원문: "직접계약에 의하여 국내사업장을 거치지 않고 용역을 공급하고" -/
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

end VJK.VAT.ZeroRate.Cases.C85Nu248
