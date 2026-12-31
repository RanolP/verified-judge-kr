import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1994-01-28 선고 93누15090 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-01-28_93누15090.md` (sha256 `8405a0a0f630992e…`).
문장 대장: `docs/pit96/ledger/93누15090.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C93Nu15090

namespace I1

/-!
## 쟁점 93누15090-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "피고가 실지거래가액에 의하지 아니하고 기준시가에 의하여 이 사건 부과처분을 한 것은 결국 위 거래를 실지거래가액의 적용대상에서 제외시킨다는 취지에서 한 것으로 볼 수 있어 위법하다고 할 수 없으며"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 잔금지급일을 1989.8.4.로 정하였다는 것이고, 원심이 확정한 사실에 의하면 그 소유권이전등기도 같은 날 마쳐졌다는 것이어서(따라서 잔금도 그 무렵 청산된 것으로 보인다)" -/
  f1 : ∃ d, w.transferDate = some d ∧ 19890801 ≤ d ∧ d ≤ 19891231
  /-- [s10] 원문: "피고가 실지거래가액에 의하지 아니하고 기준시가에 의하여 이 사건 부과처분을 한 것" -/
  f2 : w.assessed = .standard
  /-- [s10] 원문: "이 사건 부동산을 매매함에 있어서" -/
  f3 : w.asset = .realty
  /-- [s10] 원문: "실지거래가액에 따른 양도차익이 기준시가에 의한 양도차익에 미치지 못한다고 주장하고 있는 터이므로" -/
  f4 : w.actualGainBelowStd = true
  /-- [m1] 원문: "같은법시행령 (1989.12.30. 대통령령 제12877호로 개정되기 전의 것) 제170조 제4항 제2호, 제3호" -/
  f5 : w.decreeBefore = some 12877
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.assessDate = none

theorem holding (w : World) (hf : Findings w) : StdDespiteSpec w := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  have hS : StdEra w := ⟨by simp only [LawHas, Has, hd]; omega, by simp only [LawLacks, Lacks, hd]; omega, Or.inl hf.f3⟩
  exact ⟨⟨hS, by simp [Dec1996Off, Lacks, hf.f6, hf.f5]⟩, by simp only [DecHas, Has, hd]; omega, hf.f2, hf.f4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferDate := some 19890804
    decreeBefore := some 12877
    actualGainBelowStd := true }

theorem consistent : Findings model := by
  refine ⟨⟨19890804, by simp [model, World.base], by decide, by decide⟩, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C93Nu15090
