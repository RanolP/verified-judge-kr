import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1992-04-28 선고 91누8104 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-28_91누8104.md` (sha256 `f6a7ae6b8091a00a…`).
문장 대장: `docs/vat29/ledger/91누8104.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C91Nu8104

namespace I1

/-!
## 쟁점 91누8104-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s11] 원문: "파기를 면할 수 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "정액의 봉사료를 회비에 가산하여 시설이용료와 함께 그 총액을 골프연습장 사용자로부터 일괄하여 납부받았고" -/
  f1 : w.item = .collectedForWorkers
  /-- [s9] 원문: "시설이용료와 봉사료를 구분하여 납부받지 않았던 사실" -/
  f2 : w.billedApartFromPrice = some false
  /-- [s9] 원문: "그 영수증에는 봉사료를 별도로 기재하지 않는 사실이 인정되는바" -/
  f3 : w.statedSeparately = some false

theorem holding (w : World) (hf : Findings w) : Included w := by
  simp only [Included, hf.f1]
  refine ⟨?_, Or.inl ?_⟩
  · intro h; have := h.2.1; simp [hf.f3] at this
  · simp [SeparatelyCollected, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .collectedForWorkers
    billedApartFromPrice := some false
    statedSeparately := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C91Nu8104
