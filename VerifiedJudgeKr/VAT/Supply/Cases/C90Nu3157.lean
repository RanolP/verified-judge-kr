import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1990-08-10 선고 90누3157 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-08-10_90누3157.md` (sha256 `7041703d558dded1…`).
문장 대장: `docs/vat6/ledger/90누3157.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C90Nu3157

namespace I1

/-!
## 쟁점 90누3157-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s15] 원문: "원자재를 제공한 것은 위에서 본 바와 같이 재화의 공급에 해당하지 않으므로"

이 판결이 스스로 세운 법리로 증명함: consigned_goods_consumed, consignment_no_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원피와 화공약품 등 원자재를 제공하여" -/
  f1 : w.object = some .movable
  /-- [s14] 원문: "임가공계약을 체결하고, 그 임가공을 위하여" -/
  f2 : w.cause = some .materialsToProcessor

theorem holding (w : World) (hf : Findings w) : ¬ Supplied w := by
  exact not_supplied_of_cause hf.f2 (by simp [TransferCause])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .movable
    cause := some .materialsToProcessor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C90Nu3157
