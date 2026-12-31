import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2012-09-27 선고 2012두5770 (양도소득세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2012-09-27_2012두5770.md` (sha256 `09b28583e980dbdd…`).
문장 대장: `docs/pit96/ledger/2012두5770.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2012Du5770

namespace I1

/-!
## 쟁점 2012두5770-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s37] 원문: "그 취득 당시의 실지거래가액으로 상속세의 과세표준에 해당하는 개별공시지가에 의하여 평가한 가액을 적용한 이 사건 처분이 적법하다고 본 것은 정당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.transferDate = none
  /-- [m1] 원문: "구 소득세법(2008. 12. 26. 법률 제9270호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 9270
  /-- [s37] 원문: "상속세의 과세표준에 해당하는 개별공시지가에 의하여 평가한 가액을 적용한" -/
  f3 : w.acqMode = some .inherit
  /-- [s37] 원문: "상속세의 과세표준에 해당하는 개별공시지가에 의하여 평가한 가액을 적용한" -/
  f4 : w.landPriceNoticed = true
  /-- [s37] 원문: "그 취득 당시의 실지거래가액으로 상속세의 과세표준에 해당하는 개별공시지가에 의하여 평가한 가액을 적용한 이 사건 처분" -/
  f5 : w.acqUsed = some .inheritTaxValue

theorem holding (w : World) (hf : Findings w) : NewActualEra w ∧ AcqCountsActual w := by
  exact ⟨Or.inl (by simp [LawHas, Has, hf.f1, hf.f2]),
    Or.inr ⟨by simp [LawHas, Has, hf.f1, hf.f2], Or.inl hf.f3, hf.f4, hf.f5⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9270
    acqMode := some .inherit
    landPriceNoticed := true
    acqUsed := some .inheritTaxValue }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2012Du5770
