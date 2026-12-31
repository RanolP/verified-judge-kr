import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1993-07-16 선고 93누852 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-16_93누852.md` (sha256 `90199ba2765f1415…`).
문장 대장: `docs/pit96/ledger/93누852.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C93Nu852

namespace I1

/-!
## 쟁점 93누852-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s12] 원문: "원심판결에는 위 관계법령의 해석에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다고 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: std_despite_spec
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1989.8.25. 소외 4, 소외 5 등에게 대금 279,900,000원에 매도하였다가" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19890825 ≤ d ∧ d ≤ 19891231
  /-- [s9] 원문: "이 사건 계쟁토지" -/
  f2 : w.asset = .realty
  /-- [s9] 원문: "그 취득및 양도가액을 국세청장이 정하는 배율에 의하여 환산한 금액으로 양도차익을 산정하여 이사건 부과처분을 한 사실" -/
  f3 : w.assessed = .standard
  /-- [s9] 원문: "1990.6.18. 원고에 대하여" -/
  f4 : w.assessDate = some 19900618
  /-- [s9] 원문: "위 인정의 실지양도가액에 의하여 이를 산정하여 합산하면 판시와 같이 양도차손이 발생하게 되므로" -/
  f5 : w.actualGainBelowStd = true

theorem holding (w : World) (hf : Findings w) : StdDespiteSpec w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f2⟩
  exact ⟨⟨hS, by simp [Dec1996Off, hf.f4]⟩, by simp only [DecHas, Has, hd]; omega, hf.f3, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19891216
    assessDate := some 19900618
    actualGainBelowStd := true }

theorem consistent : Findings model := by
  refine ⟨⟨19891216, by simp [model, World.base], by decide, by decide⟩, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C93Nu852
