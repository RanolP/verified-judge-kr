import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2019-01-31 선고 2016두30644 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-01-31_2016두30644.md` (sha256 `50fbf4349ff59314…`).
문장 대장: `docs/gift45/ledger/2016두30644.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2016Du30644

namespace I1

/-!
## 쟁점 2016두30644-1 — 검증용(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s23] 원문: "이에 대하여 이 사건 법률조항을 다시 적용하여 과세할 수 없다"

이 판결이 스스로 세운 법리로 증명함: merger_exchange_conversion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제45조의2 제1항" -/
  f1 : w.lawBefore = some 8828
  /-- [s17] 원문: "소외인으로부터 피합병회사의 주식을 명의신탁받았던 원고들은 위 합병에 따라 합병구주에 상응하는 합병신주를 배정받아" -/
  f2 : w.origin = .merger
  /-- [s18] 원문: "명의신탁받았던 합병구주 합계 75,000주에 대하여 명의신탁에 따른 증여세를 신고·납부하였다" -/
  f3 : w.priorTaxed = true
  /-- [s20] 원문: "원고 4, 원고 5, 원고 6, 원고 7, 원고 8이 합병구주 합계 182,143주를 소외인으로부터 명의신탁받았다고 보아 증여세를 부과하였고" -/
  f4 : w.priorTaxed = true
  /-- [s17] 원문: "주주명부에 원고들 명의로 등재를 마쳤다" -/
  f5 : w.record = .shareRegister

theorem holding (w : World) (hf : Findings w) : ¬ w.severed → Repeated w := by
  intro hs
  refine Or.inl ?_
  simp only [hf.f2]
  exact ⟨Or.inl hf.f3, hs⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    origin := .merger
    priorTaxed := true
    record := .shareRegister }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C2016Du30644
