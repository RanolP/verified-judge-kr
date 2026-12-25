import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2001-01-19 선고 98두10158 (관세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-01-19_98두10158.md` (sha256 `c26d6e2bbba94ea9…`).
문장 대장: `docs/vat26/ledger/98두10158.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C98Du10158

namespace I2

/-!
## 쟁점 98두10158-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s16] 원문: "부가가치세 면제대상에 해당하지 않는다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: donationFromAbroad
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "스위스에서 유상으로 구입하여 우리 나라에 도착된 이 사건 물품이 수입 전에 지방자치단체인 원고에게 기증되고" -/
  f1 : w.boughtThenDonatedBeforeImport = some true

theorem holding (w : World) (hf : Findings w) : ¬ DonatedImportExempt w := by
  simp [DonatedImportExempt, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    boughtThenDonatedBeforeImport := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C98Du10158
