import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1993-08-24 선고 92므907 (혼인취소)

원문: precedent-kr `가사/대법원/대법원_1993-08-24_92므907.md` (sha256 `b250311cf6ff5a2a…`).
문장 대장: `docs/parent847/ledger/92므907.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C92Meu907

namespace I1

/-!
## 쟁점 92므907-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s27] 원문: "원고의 이 사건 혼인취소청구는 권리 본래의 사회적 목적을 벗어난 것으로서 권리의 남용에 해당한다고 아니할 수 없다"

**미증명** (rule_gap): 법원은 중혼이고 취소권이 소멸하지 않았다고 보면서도 혼인취소청구가 권리남용이라 이유 없다고 했다. 규칙은 권리남용을 다루지 않는다고 밝히고 있어 이 결론을 끌어낼 수 없다. 규칙만 적용하면 취소사유와 기간에서 Cancellable까지 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "원고의 이 사건 혼인취소청구" -/
  f1 : w.suit = some .marriageCancel
  /-- [m3] 원문: "제810조" -/
  f2 : w.ground = some .bigamy
  /-- [s15] 원문: "E는 C와 사실상 이혼상태에 들어간 후 1987. 3. 29. 사망할 때까지" -/
  f3 : w.priorMarriageSubsisting = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : GroundMet w ∧ NoPeriod w := by
  exact ⟨Or.inl ⟨hf.f2, Or.inl hf.f3⟩, Or.inr ⟨hf.f1, hf.f2⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .marriageCancel
    ground := some .bigamy
    priorMarriageSubsisting := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C92Meu907
