import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1991-02-22 선고 90누6958 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-02-22_90누6958.md` (sha256 `5a02537fc7f5c530…`).
문장 대장: `docs/vat3/ledger/90누6958.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C90Nu6958

namespace I1

/-!
## 쟁점 90누6958-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s9] 원문: "사업자인 원고에게 이 사건 부가가치세의 납부의무가 있다고 판단한 결론에는 아무런 영향을 주지않는 것이다"

이 판결이 스스로 세운 법리로 증명함: collection_irrelevant
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 이 사건 차량부품을 공급한" -/
  f1 : w.supplier = some .subject
  /-- [s9] 원문: "차량부속품의 도매 및 소매업을 경영하는 원고" -/
  f2 : w.runsSameLine = true

theorem holding (w : World) (hf : Findings w) : LiableRegardless w := by
  exact fun _ => Or.inl ⟨Supplies.own hf.f1, InBusiness.sameLine hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject
    runsSameLine := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C90Nu6958
