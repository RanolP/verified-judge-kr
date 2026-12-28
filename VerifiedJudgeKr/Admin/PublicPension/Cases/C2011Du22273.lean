import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2013-10-31 선고 2011두22273 (퇴직연금등감액지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-10-31_2011두22273.md` (sha256 `70c33b74476d94dc…`).
문장 대장: `docs/opens65/ledger/2011두22273.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2011Du22273

namespace I1

/-!
## 쟁점 2011두22273-1 — 보정용

법원의 결론: 문제된 급여분을 감액할 수 없다
[s15] 원문: "위헌결정으로 효력을 상실하게 된 이 사건 부칙규정을 적용하여 그 판시와 같이 원고의 청구 중 위와 같은 퇴직연금 환수처분의 취소를 구하는 부분까지 기각한 제1심판결을 유지하였으므로, 이러한 원심의 조치는 위법함을 면할 수 없다"

이 판결이 스스로 세운 법리로 증명함: struck_reaches_pending
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "피고는 이 사건 부칙규정 및 이 사건 감액규정 등에 터잡아" -/
  f1 : w.scheme = some .civil
  /-- [s14] 원문: "2009년에 지급받은 퇴직연금의 1/2 상당액을 환수하는 처분" -/
  f2 : w.part = some .whole
  /-- [s14] 원문: "이 사건 감액규정 등에 터잡아 원고에 대하여" -/
  f3 : w.reason = some .sentence
  /-- [s14] 원문: "2009년에 지급받은 퇴직연금의 1/2 상당액을 환수" -/
  f4 : ∃ a b, w.dueFrom = some a ∧ w.dueTo = some (.until_ b) ∧ 200901 ≤ a ∧ a ≤ b ∧ b ≤ 200912
  /-- [s14] 원문: "위헌결정 이전에 이 사건 부칙규정이 재판의 전제가 되어 법원에 계속되어 있었음을 알 수 있으므로" -/
  f5 : w.suitStage = some .pending

theorem holding (w : World) (hf : Findings w) : NowhereReduced w := by
  obtain ⟨a, b, ha, hb, h1, h2, h3⟩ := hf.f4
  exact nowhereReduced_2009 w hf.f5 hf.f3 (by simp [Governs, hf.f1, hf.f2]) ha hb h1 h2 h3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    scheme := some .civil
    part := some .whole
    reason := some .sentence
    dueFrom := some 200901
    dueTo := some (.until_ 200912)
    suitStage := some .pending }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011두22273-2 — 보정용

법원의 결론: 급여 감액사유에 해당한다
[s10] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 범행 시기와 형이 확정된 사실을 말하는 인정사실이 없다. "재직 중의 사유"에 포함된다는 구절(s9)은 다툰 결론 자체여서 범행 시기의 전제로 쓰면 순환이다. 과실범 제외에 들지 않는다는 점만 부분증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 금고 이상의 형을 선고받은" -/
  f1 : w.penalty = some .imprisonment
  /-- [s9] 원문: "범죄사실이 고의에 의한 범죄로서" -/
  f2 : ∃ cs, w.crimes = some cs ∧ ∀ c ∈ cs, c.fault = .intent
  /-- [s14] 원문: "이 사건 감액규정 등에 터잡아" -/
  f3 : w.reason = some .sentence

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ cs, w.crimes = some cs ∧ ∀ c ∈ cs, ¬ ExemptNegligence w c := by
  obtain ⟨cs, hc, h⟩ := hf.f2
  exact ⟨cs, hc, fun c hm he => by simp [ExemptNegligence, h c hm] at he⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .sentence
    penalty := some .imprisonment
    crimes := some [⟨.inService, .intent, false⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.PublicPension.Cases.C2011Du22273
