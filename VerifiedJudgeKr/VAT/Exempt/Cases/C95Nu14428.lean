import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1996-06-14 선고 95누14428 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-06-14_95누14428.md` (sha256 `9c31ceb00c5e616c…`).
문장 대장: `docs/vat26/ledger/95누14428.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C95Nu14428

namespace I2

/-!
## 쟁점 95누14428-2 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s17] 원문: "공익을 목적으로 하는 단체에 해당된다고 할 수 없고"

이 판결이 스스로 세운 법리로 증명함: publicPurpose
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "음악저작권자의 권익을 보호하기 위하여 그 저작권의 신탁관리를 목적으로 설립된 원고 법인" -/
  f1 : w.purpose = some .specificGroup

theorem holding (w : World) (hf : Findings w) : ¬ PublicOrgExempt w := by
  simp [PublicOrgExempt, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    purpose := some .specificGroup }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C95Nu14428
