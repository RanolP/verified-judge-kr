import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1978-03-14 선고 77누172 (부동산취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1978-03-14_77누172.md` (sha256 `66d4907179fa5c62…`).
문장 대장: `docs/acq10/ledger/77누172.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C77Nu172

namespace I2

/-!
## 쟁점 77누172-2 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s23] 원문: "원심의 위와 같은 판단은 필경 부동산을 연부로 취득한 경우의 부동산취득세의 과세표준에 관한 법리를 오해한 허물이 있다"

**미증명** (no_facts): 판결문에 1976. 1. 10. 처분이 과세표준으로 삼은 가액의 종류·금액을 말하는 문장이 없다(제1회 연부금 10,000,000원만을 과세표준으로 해야 한다는 원심 판단과 그것이 틀렸다는 대법원 판단만 있다). 또 이 쟁점의 법리(연부금액은 각 구분된 연부금 전액을 뜻한다)는 규칙에 옮겨져 있지 않다. 대법원은 원심의 법리 오해를 이유로 파기환송했고 처분이 적법하다고 직접 말하지는 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [s11] 원문: "원고법인이 이 사건의 토지를 취득한 1974.12.30 당시" -/
  f2 : w.acqDate = 19741230
  /-- [s17] 원문: "원고법인은 1974.12.30에 이 사건의 토지를 대금 102,830,000원에 매수함에있어 이를 연부로 매수하여" -/
  f3 : w.cause = some .sale ∧ w.installment = some true
  /-- [s17] 원문: "원고법인은" -/
  f4 : w.acquirerCorp = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    acqDate := 19741230
    cause := some .sale
    installment := some true
    acquirerCorp := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.AcqBase.Cases.C77Nu172
