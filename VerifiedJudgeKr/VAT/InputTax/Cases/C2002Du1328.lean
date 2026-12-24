import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2002-05-14 선고 2002두1328 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-05-14_2002두1328.md` (sha256 `4db8111e03a349c9…`).
문장 대장: `docs/vat17/ledger/2002두1328.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2002Du1328

namespace I1

/-!
## 쟁점 2002두1328-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s8] 원문: "이러한 원심의 사실인정과 판단은 모두 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "낙찰대금 중 일부를 부가가치세 거래징수분으로 보아 소외인에게 교부하였거나 과세관청에 납부한 바 없는 사실" -/
  f1 : w.vatCharged = some false

theorem holding (w : World) (hf : Findings w) : Barred w := by
  have h : NoVat w := hf.f1
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    vatCharged := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2002Du1328
