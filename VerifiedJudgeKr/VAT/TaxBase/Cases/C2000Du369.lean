import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2001-10-09 선고 2000두369 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-10-09_2000두369.md` (sha256 `1b24c54de6f16dbc…`).
문장 대장: `docs/vat29/ledger/2000두369.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2000Du369

namespace I1

/-!
## 쟁점 2000두369-1 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s8] 원문: "과세표준에서 제외할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: grantNeedsPerformer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "위 대금은 그 전액이 국고보조금에서 나온 것" -/
  f1 : w.item = .publicGrant
  /-- [s6] 원문: "공사업자인 원고는 1996년 11월 하순경 강원 철원군 (주소 생략) 등에 거주하는 주민들의 대표들로 구성된 농경지복구추진위원회와 그 피해복구를 위한 공사도급계약을 체결하고" -/
  f2 : w.supplierRunsSubsidizedProject = some false

theorem holding (w : World) (hf : Findings w) : Included w := by
  simp only [Included, hf.f1]
  exact Or.inl (Or.inl hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .publicGrant
    supplierRunsSubsidizedProject := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C2000Du369
