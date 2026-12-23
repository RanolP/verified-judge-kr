import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 1997-05-07 선고 96누525 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-05-07_96누525.md` (sha256 `6d919508081a571a…`).
문장 대장: `docs/pit98/ledger/96누525.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C96Nu525

namespace I1

/-!
## 쟁점 96누525-1 — hold-out(사후 검증)

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s9] 원문: "이 사건 부과처분을 적법하다고 본 것은 양도소득세에 있어서의 자산의 취득시기에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: prescription
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제53조" -/
  f2 : w.decreeBefore = some 14467
  /-- [s9] 원문: "이 사건 토지의 취득시기를" -/
  f3 : w.acquisition = true
  /-- [s7] 원문: "취득시효완성을 원인으로 한 소유권이전등기절차이행청구의 소를 제기하여 1989. 11. 23. 원고 승소판결을 선고받았고" -/
  f4 : w.kind = .adversePossession
  /-- [s7] 원문: "원고가 1966. 12. 24.부터 이 사건 토지를 점유하기 시작하여" -/
  f5 : w.possessionStart = some 19661224
  /-- [s7] 원문: "원고가 1966. 12. 24.부터 이 사건 토지를 점유하기 시작하여 20년이 경과하자" -/
  f6 : ∃ d, w.prescriptionDone = some d ∧ d / 10000 = 1986
  /-- [s7] 원문: "1990. 12. 3. 원고는 위 판결에 기하여 이 사건 토지에 관하여 소유권이전등기를 경료" -/
  f7 : w.reg = some 19901203
  /-- [s9] 원문: "이 사건 토지의 취득시기를 원고가 점유를 개시한 때인 1966. 12. 24.로 보아 양도차익을 계산한 이 사건 부과처분" -/
  f8 : w.premise = some (.on 19661224)

theorem holding (w : World) (hf : Findings w) : Unlawful w := by
  obtain ⟨d, hd, hy⟩ := hf.f6
  have h1 : 1986 * 10000 ≤ d := hy ▸ Nat.div_mul_le_self d 10000
  have hge : 19830101 ≤ d := Nat.le_trans (by decide) h1
  refine (Timing.prescription d hf.f3 (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) hge) (Or.inl (by simp [decreeLacks, hf.f2])) hf.f4 hd).unlawful hf.f8 ?_
  intro h
  simp only [Premise.Fits] at h
  subst h
  exact absurd hy (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    acquisition := true
    kind := .adversePossession
    possessionStart := some 19661224
    prescriptionDone := some 19861224
    reg := some 19901203
    premise := some (.on 19661224) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C96Nu525
