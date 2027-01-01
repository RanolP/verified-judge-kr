import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2017-11-14 선고 2014두47099 (전부금)

원문: precedent-kr `세무/대법원/대법원_2017-11-14_2014두47099.md` (sha256 `2e2aee98e0fcc578…`).
문장 대장: `docs/vat6/ledger/2014두47099.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2014Du47099

namespace I1

/-!
## 쟁점 2014두47099-1 — 검증용(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s21] 원문: "부가가치세 과세원인이 되는 재화의 공급 자체를 상정할 수 없다"

이 판결이 스스로 세운 법리로 증명함: beneficiary_no_supply
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고의 소외 회사에 대한 채권의 보전 등을 목적으로 원고를 우선수익자, 한국자산신탁 주식회사를 수탁자로 하여" -/
  f1 : w.cause = some .trustForCreditor

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_cause hf.f1 (by simp [TransferCause])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := some .trustForCreditor }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2014Du47099
