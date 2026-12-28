import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1984-03-27 선고 84므9 (혼인취소)

원문: precedent-kr `가사/대법원/대법원_1984-03-27_84므9.md` (sha256 `2ace7814c5e40163…`).
문장 대장: `docs/parent847/ledger/84므9.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C84Meu9

namespace I1

/-!
## 쟁점 84므9-1 — hold-out(사후 검증)

법원의 결론: 혼인·입양을 취소한다
[s16] 원문: "중혼의 금지규정에 위반한 것이 되어 혼인의 취소사유에 해당된다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: bigamy_revived
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "제816조" -/
  f1 : w.suit = some .marriageCancel
  /-- [m1] 원문: "민법 제810조" -/
  f2 : w.ground = some .bigamy
  /-- [s12] 원문: "이혼취소 심판청구를 하여 1982.4.8 청구인 승소의 심판을 받고 대구고등법원과 대법원을 거쳐 1982.12.14 확정되었는데" -/
  f3 : w.priorMarriageSubsisting = some true

theorem holding (w : World) (hf : Findings w) : Cancellable w := by
  exact ⟨Or.inl hf.f1, Or.inl ⟨hf.f2, hf.f3⟩, Or.inl (Or.inr ⟨hf.f1, hf.f2⟩)⟩

#assert_no_extra_axioms holding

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

end VJK.Civil.Parentage.Cases.C84Meu9
