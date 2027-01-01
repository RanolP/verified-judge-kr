import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2001-03-13 선고 99두9247 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-03-13_99두9247.md` (sha256 `6a4a84487474339e…`).
문장 대장: `docs/vat6/ledger/99두9247.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C99Du9247

namespace I1

/-!
## 쟁점 99두9247-1 — 보정용

법원의 결론: 재화의 공급이 아니다
[s9] 원문: "이 사건 원단의 선적일을 공급시기로 하여 신고하지 아니하였다는 이유를 들어 영세율 과세표준 신고 불성실 가산세를 부과한 것은 위법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: consignment_no_transfer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 원단" -/
  f1 : w.object = some .movable
  /-- [s9] 원문: "임가공을 목적으로 이 사건 원단을 수출하여" -/
  f2 : w.cause = some .materialsToProcessor

theorem holding (w : World) (hf : Findings w) : ¬ Transferred w := by
  exact not_transferred_of_by hf.f2 (by simp [TransferredBy, TransferCause])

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

end VJK.VAT.Supply.Cases.C99Du9247
