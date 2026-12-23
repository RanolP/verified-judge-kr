import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1986-11-11 선고 86누568 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-11-11_86누568.md` (sha256 `7f6064c15afe9722…`).
문장 대장: `docs/pit96/ledger/86누568.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C86Nu568

namespace I1

/-!
## 쟁점 86누568-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준을 받아들이지 않았다(처분이 그 범위에서 위법하다)
[s18] 원문: "이 사건 토지에 관한 원고의 취득가액과 양도가액을 실지거래가액에 의하여 평가한 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1980.4.8. 위 차용금의 원리금을 금 5,500,000원으로 쳐서 이에 대한 대물변제로 위 토지를 위 조운봉에게 양도한 사실" -/
  f1 : w.transferDate = some 19800408
  /-- [s9] 원문: "1980.4.8. 위 차용금의 원리금을 금 5,500,000원으로 쳐서 이에 대한 대물변제로 위 토지를 위 조운봉에게 양도한 사실" -/
  f2 : w.transferPrice = some 5500000
  /-- [s9] 원문: "원고는 1968.6.3 소외 박경식으로부터 판시 토지를 대금 400,000원에 매수하여" -/
  f3 : w.acqPrice = some 400000
  /-- [s9] 원문: "원고는 1968.6.3 소외 박경식으로부터 판시 토지를 대금 400,000원에 매수하여" -/
  f4 : w.acqDate = some 19680603
  /-- [s9] 원문: "기준시가에 의하여 양도차액을 산출하여 과세처분을 하였으나" -/
  f5 : w.assessed = .standard
  /-- [s9] 원문: "판시 토지" -/
  f6 : w.asset = .realty

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  simp only [Unlawful, hf.f5]
  exact Or.inl ⟨Or.inl (by simp [OldActualEra, LawLacks, Lacks, hf.f1]), ⟨_, hf.f2⟩, ⟨_, hf.f3⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19800408
    transferPrice := some 5500000
    acqPrice := some 400000
    acqDate := some 19680603 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C86Nu568
