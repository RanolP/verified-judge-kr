import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2015-11-12 선고 2012두28056 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-11-12_2012두28056.md` (sha256 `a38c3dc6163afaf3…`).
문장 대장: `docs/vat17/ledger/2012두28056.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2012Du28056

namespace I1

/-!
## 쟁점 2012두28056-1 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제하지 않는다
[s12] 원문: "매출세액에서 공제하지 아니한 이 사건 처분이 정당하다고 본 원심의 결론은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2006년 제2기부터 2008년 제1기까지" -/
  f1 : w.supplyYear = some 2006
  /-- [s11] 원문: "원고가 아파트 신축·분양사업을 위한 토지를 취득하면서" -/
  f2 : LandWork.formation ∈ w.landWork

theorem holding (w : World) (hf : Findings w) : Barred w := by
  have h : LandCost w := ⟨Or.inl ⟨2006, hf.f1, by omega⟩, Or.inl hf.f2⟩
  simp [Barred, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2006
    landWork := [LandWork.formation] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2012Du28056
