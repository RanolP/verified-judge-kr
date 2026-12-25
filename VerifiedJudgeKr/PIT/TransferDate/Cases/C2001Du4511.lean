import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2003-07-11 선고 2001두4511 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-07-11_2001두4511.md` (sha256 `ae2e6a95e672c392…`).
문장 대장: `docs/pit98/ledger/2001두4511.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2001Du4511

namespace I3

/-!
## 쟁점 2001두4511-3 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s19] 원문: "이 사건 토지의 양도시기는 양도계약에 따른 대금청산이 이루어진 때라고 보아야 하는 것"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제53조 제1항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s19] 원문: "이 사건 토지는 1994년도 중에 이미 분양대금이 청산되었고" -/
  f3 : ∃ d, w.paid = some d ∧ d / 10000 = 1994
  /-- [s18] 원문: "이 사건 토지에 대한 1994년 귀속분 특별부가세 및 이에 대한 농어촌특별세 부과처분" -/
  f4 : w.premise = some (.inYear 1994)
  /-- [s19] 원문: "이 사건 토지의 양도시기는" -/
  f5 : w.acquisition = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "대금청산 당시 이를 미완성의 자산이라 할 수는 없고, 또한 그 지상에 원고가 도로 등의 도시기반시설공사를 진행 중이라 하여 당해 토지를 양도대상이 확정되지 아니한 자산이라고 할 수도 없는 것" -/
  a1 : ¬ w.unfinished

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Lawful w ∧ ¬ w.unfinished := by
  refine ⟨?_, ?_⟩
  · obtain ⟨d, hd, hy⟩ := hf.f3
    have hy' : Nat.div d 10000 = 1994 := hy
    have h83 : 19830101 ≤ d := by
      have := Nat.div_mul_le_self d 10000
      have h2 : d / 10000 = 1994 := hy
      rw [h2] at this
      exact Nat.le_trans (by decide) this
    exact (Timing.payment d (newAct_of_date (by simp [hf.f1]) (by simp [decreeAllows, hf.f2]) h83) hd).lawful hf.f4 (by simp [Premise.Fits, hy])
  · exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14467
    paid := some 19941231
    premise := some (.inYear 1994) }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.TransferDate.Cases.C2001Du4511
