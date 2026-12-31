import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1987-02-10 선고 84누244 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-02-10_84누244.md` (sha256 `98d3fa9ec34ba7a0…`).
문장 대장: `docs/pit96/ledger/84누244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C84Nu244

namespace I1

/-!
## 쟁점 84누244-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s8] 원문: "결국 양도가액과 취득가액을 모두 같은조 제1항 제1호 (나)목에 따라 지방세법상의 과세시가표준액에 의한 가액을 기준시가로 하여 이를 근거로 양도차익을 계산하여야 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: zone_at_acq
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "원고가 1969.6.2 서울 강동구 (주소 생략) 임야 3,420평을 취득하여 1980.9.29 소외인에게 금 181,260,000원에 양도하고서" -/
  f1 : w.transferDate = some 19800929
  /-- [s7] 원문: "원고가 1969.6.2 서울 강동구 (주소 생략) 임야 3,420평을 취득하여 1980.9.29 소외인에게 금 181,260,000원에 양도하고서" -/
  f2 : w.acqDate = some 19690602
  /-- [s7] 원문: "임야 3,420평" -/
  f3 : w.asset = .realty
  /-- [s7] 원문: "1980.9.29 소외인에게 금 181,260,000원에 양도하고서" -/
  f4 : w.transferPrice = some 181260000
  /-- [s7] 원문: "피고는 이 사건 부동산의 양도가액은 실지거래가액인 위 금 181,260,000원으로 확인되었으므로 취득가액은 위 양도당시 시행되던 구 소득세법시행령(1980.12.31. 대통령령 제10120호로 개정되기 전의 것) 제170조 제1항 단서에 의하여 지가지수에 따라 환산한 가액인 금 4,531,500원으로 결정하여" -/
  f5 : w.assessed = .mixed
  /-- [s8] 원문: "소득세법시행령(1980.12.31. 대통령령 제10120호로 개정되기 전의 것) 제115조 제1항 제1호(가)목" -/
  f6 : w.decreeBefore = some 10120
  /-- [s7] 원문: "구 소득세법(1980.12.13. 법률 제3271호로서 개정되기 전의 것) 제23조 제4항" -/
  f7 : w.lawBefore = some 3271
  /-- [s8] 원문: "위 부동산 소재지가 1978.2.15 특정지역으로 고시(1978.2.10부터 적용됨)된 사실" -/
  f8 : w.multiplierZone = some 19780210

theorem holding (w : World) (hf : Findings w) : Unlawful w ∧ StdByLocalTax w := by
  constructor
  · simp only [Unlawful, hf.f5]
    exact Or.inl ⟨by simp [OldActualEra, LawLacks, Lacks, hf.f1], by simp [DecHas, Has, hf.f1]⟩
  · exact ⟨by simp [DecHas, Has, hf.f1], by simp [DecLacks, Lacks, hf.f1], hf.f3, _, _, hf.f2, hf.f8, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19800929
    acqDate := some 19690602
    transferPrice := some 181260000
    assessed := .mixed
    decreeBefore := some 10120
    lawBefore := some 3271
    multiplierZone := some 19780210 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C84Nu244
