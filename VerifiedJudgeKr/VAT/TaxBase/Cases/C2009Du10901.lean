import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2011-08-25 선고 2009두10901 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-08-25_2009두10901.md` (sha256 `f4a207d4a474762e…`).
문장 대장: `docs/vat29/ledger/2009두10901.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2009Du10901

namespace I1

/-!
## 쟁점 2009두10901-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함되지 않는다
[s12] 원문: "공급가액 합계액은 0원이라 할 것임에도"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "공급을 받은 마이크로파이어스의 이 사건 재화의 수입에 대한 부가가치세의 과세표준에 해당하는 금액" -/
  f1 : w.item = .bondedImportBase
  /-- [s11] 원문: "마이크로파이어스는 위 과세기간 동안 평택세관장에게 이 사건 재화의 수입신고를 하고" -/
  f2 : w.recipientImports = some true
  /-- [s11] 원문: "그 부가가치세를 징수당한 사실" -/
  f3 : w.customsCollected = some true
  /-- [s11] 원문: "2003년 제1기분 부가가치세 과세기간" -/
  f4 : w.date = 20030101

theorem holding (w : World) (hf : Findings w) : ¬ Included w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3, hf.f4] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .bondedImportBase
    recipientImports := some true
    customsCollected := some true
    date := 20030101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2009Du10901
