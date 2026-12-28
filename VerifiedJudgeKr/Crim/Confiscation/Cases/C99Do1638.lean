import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1999-10-08 선고 99도1638 (특정범죄가중처벌등에관한법률위반(뇌물))

원문: precedent-kr `형사/대법원/대법원_1999-10-08_99도1638.md` (sha256 `39d53a046c8f1e43…`).
문장 대장: `docs/confisc48/ledger/99도1638.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C99Do1638

namespace I1

/-!
## 쟁점 99도1638-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s13] 원문: "원심이 피고인으로부터 이 사건 토지를 몰수한 것은 정당하고"

**미증명** (no_facts): 받은 뇌물이 토지 자체인지 비용을 뺀 이익인지가 다툼이어서 "받은 뇌물은 이 사건 부동산이라고 보아야"(s13)에서 토지에 관한 link = bribeTaken을 받으면 순환이다. 토지가 지금 누구의 소유이고 현존하는지(owner, state)를 말하는 사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "제134조" -/
  f1 : w.basis = .bribe134
  /-- [s13] 원문: "피고인이 이 사건 토지를 취득함에 있어서" -/
  f2 : w.asset = some .tangible
  /-- [s9] 원문: "이 사건 범죄사실을 유죄로 인정한 제1심의 조치를 그대로 유지한 것은 수긍이 가고" -/
  f3 : w.crimeFact = some .convicted
  /-- [s13] 원문: "피고인이 공소외 회사로부터 받은 뇌물" -/
  f4 : w.side = some .taker
  /-- [s13] 원문: "상대방인 공소외 회사에게 약간의 금원을 비용으로 지출하거나 경제적 이익을 일부 제공한 사실은 있으나" -/
  f5 : w.flow = some .cost

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NexusOk w ∧ Attributed w := by
  refine ⟨Or.inl hf.f3, ?_⟩
  simp [Attributed, TakerKeeps, hf.f1, hf.f4, hf.f5]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    asset := some .tangible
    crimeFact := some .convicted
    side := some .taker
    flow := some .cost }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C99Do1638
