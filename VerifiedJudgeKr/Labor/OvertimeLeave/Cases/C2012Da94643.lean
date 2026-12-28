import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2013-12-18 선고 2012다94643 (임금)

원문: precedent-kr `민사/대법원/대법원_2013-12-18_2012다94643.md` (sha256 `046f0aa0490e9b2b…`).
문장 대장: `docs/overt56/ledger/2012다94643.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2012Da94643

namespace I1

/-!
## 쟁점 2012다94643-1 — 보정용

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s25] 원문: "이 사건 김장보너스는 고정적인 임금이라고 할 수 없어 통상임금에 해당한다고 볼 수 없다"

**미증명** (vocab_gap): 법원이 고정성을 부정한 사실은 "지급금액은 노사협의하여 지급한다"는 조항과 지급 직전 협의로 금액이 정해졌다는 것(s23)인데, 지급액을 사후 협의로 정한다는 사실을 담는 필드가 없고 BreaksFixity에도 그 경우가 없다. 고정성은 이 사건에서 다툰 점이므로 "사전에 확정되어 있다고 볼 수 없다"(s24)를 fixedInAdvance의 부정으로 받으면 순환이다. 이 임금에 관한 부분이 파기환송되어 병행사건이 아니었는지 알 수 없으므로 종래 법리가 적용된다고 하지 않고, 근로가 2024. 12. 18.까지 제공되었다는 것과 정기성만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "회사는 김장철에 김장보너스를 지급하며" -/
  f1 : w.schedule = some .periodic
  /-- [s4] 원문: "대전고법 2012. 9. 21. 선고" -/
  f2 : w.lowerRuling = some 20120921

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : WorkedBefore w ∧ Regular w := by
  exact ⟨Or.inr ⟨_, hf.f2, by decide⟩, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    lowerRuling := some 20120921 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다94643-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s39] 원문: "원심은 위와 같은 사정에 대한 심리 없이 그 판시와 같은 이유만으로 이들 임금이 통상임금에 해당한다고 판단하였는바"

**미증명** (court_undetermined): 대법원은 지급일에 재직 중일 것을 요건으로 하는 노사합의나 관행이 "확립된 것으로 볼 여지가 있다"고만 하고 심리미진으로 파기환송했다(s34, s38, s39). 지급일 전 퇴직자에게 주지 않은 실태는 인정했으나 재직조건을 정했는지는 정하지 않았으므로 employedCond·proRata는 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "상여금 지급시기는 2월, 4월, 6월, 8월, 10월, 12월 및 설날, 추석으로 하며" -/
  f1 : w.schedule = some .periodic
  /-- [s29] 원문: "재직 중인 근로자 전원에게 이 사건 설·추석상여금을 일률적으로 지급하는" -/
  f2 : w.recipients = some .all

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w ∧ Uniform w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    recipients := some .all }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C2012Da94643
