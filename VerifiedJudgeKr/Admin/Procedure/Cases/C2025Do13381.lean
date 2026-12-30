import VerifiedJudgeKr.Admin.Procedure.Rules

/-!
# 대법원 2026-04-02 선고 2025도13381 (가축분뇨의관리및이용에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2026-04-02_2025도13381.md` (sha256 `e17569947521dad9…`).
문장 대장: `docs/admproc21/ledger/2025도13381.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.Procedure.Cases.C2025Do13381

namespace I1

/-!
## 쟁점 2025도13381-1 — hold-out(사후 검증)

법원의 결론: 이 쟁점의 결론을 내지 않았다(심리 미진 파기환송, 판단하지 않음)
[s41] 원문: "이 사건 각 조치명령 전에 사전통지 또는 의견청취 절차를 거쳤는지 등에 관하여 심리하지 아니한 채"

**미증명** (court_undetermined): 법원은 제21조 제4항 제3호의 예외에 해당하지 않는다고만 판단하고, 제1차 조치명령 전에 사전통지나 의견청취 절차를 거쳤는지는 심리하라며 파기환송했다(s41-s42).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "‘이 사건 가축분뇨 등을 적법한 시설로 이동하고, 관내 농경지 등에 살포하지 말 것’을 명하면서" -/
  f1 : w.act = .command
  /-- [s31] 원문: "위 조치명령은 2023. 4. 7. 피고인에게 송달되었다" -/
  f2 : w.person = .addressee
  /-- [s31] 원문: "이 사건 가축분뇨 등을 적법한 시설로 이동하고, 관내 농경지 등에 살포하지 말 것" -/
  f3 : w.subject = .general
  /-- [s31] 원문: "서산시장은 2023. 4. 5. 피고인에게" -/
  f4 : w.dispDate = 20230405
  /-- [s17] 원문: "행정절차법 제21조 제4항 제3호에서 정한 ‘해당 처분의 성질상 의견청취가 명백히 불필요하다고 인정될 만한 상당한 이유가 있는 경우’에 해당하여" -/
  f5 : .nature ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.nature]
    dispDate := 20230405 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025도13381-2 — hold-out(사후 검증)

법원의 결론: 이 쟁점의 결론을 내지 않았다(심리 미진 파기환송, 판단하지 않음)
[s41] 원문: "이 사건 각 조치명령 전에 사전통지 또는 의견청취 절차를 거쳤는지 등에 관하여 심리하지 아니한 채"

**미증명** (court_undetermined): 법원은 제21조 제4항 제3호의 예외에 해당하지 않는다고만 판단하고, 제2차부터 제5차까지의 조치명령 전에 사전통지나 의견청취 절차를 거쳤는지는 심리하라며 파기환송했다(s41-s42).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "이 사건 가축분뇨 등을 적법한 시설로 이동하고, 관내 농경지 등에 살포하지 말 것’을 명하는 이 사건 제2차 조치명령을 하였으며" -/
  f1 : w.act = .command
  /-- [s33] 원문: "위 조치명령은 그 무렵 피고인에게 송달되었다" -/
  f2 : w.person = .addressee
  /-- [s33] 원문: "이 사건 가축분뇨 등을 적법한 시설로 이동하고, 관내 농경지 등에 살포하지 말 것" -/
  f3 : w.subject = .general
  /-- [s33] 원문: "2023. 5. 16. 피고인에게" -/
  f4 : 20230516 ≤ w.dispDate
  /-- [s17] 원문: "행정절차법 제21조 제4항 제3호에서 정한 ‘해당 처분의 성질상 의견청취가 명백히 불필요하다고 인정될 만한 상당한 이유가 있는 경우’에 해당하여" -/
  f5 : .nature ∈ w.grounds

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Adverse w ∧ Party w := by
  exact ⟨by simp [Adverse, hf.f1], Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    grounds := [.nature]
    dispDate := 20230516 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.Procedure.Cases.C2025Do13381
