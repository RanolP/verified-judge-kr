import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2005-09-09 선고 2004두11299 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-09-09_2004두11299.md` (sha256 `f0780c68771acbe6…`).
문장 대장: `docs/vat29/ledger/2004두11299.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2004Du11299

namespace I2

/-!
## 쟁점 2004두11299-2 — 보정용

법원의 결론: 그 금액은 과세표준에 포함된다
[s16] 원문: "양도대금 전액을 과세표준으로 보아 산정한 이 사건 부과처분이 적법하다고 판단한 것은 정당"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "기존의 회원들로부터 이 사건 주주골프회원권을 매입할 당시" -/
  f1 : w.resoldByHolder = some true
  /-- [s16] 원문: "이 사건 골프회원권의 양도대금 전액" -/
  f2 : w.item = .depositPartOfMembershipPrice

theorem holding (w : World) (hf : Findings w) : Included w := by
  simp only [Included, hf.f2]
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .depositPartOfMembershipPrice
    resoldByHolder := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.TaxBase.Cases.C2004Du11299
