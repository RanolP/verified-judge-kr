import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1970-07-21 선고 70므18 (혼인취소)

원문: precedent-kr `가사/대법원/대법원_1970-07-21_70므18.md` (sha256 `3f14b588c50c4046…`).
문장 대장: `docs/parent847/ledger/70므18.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C70Meu18

namespace I1

/-!
## 쟁점 70므18-1 — hold-out(사후 검증)

법원의 결론: 혼인·입양을 취소한다
[s12] 원문: "그 혼인은 취소를 면치 못할 것이었다고 단정하였음이 뚜렷하고 기록상 그 판시내용에 어떠한 위법이 있었음을 인정할만한 사유는 발견되지 않는바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "민법 제818조" -/
  f1 : w.suit = some .marriageCancel
  /-- [m1] 원문: "민법 제810조" -/
  f2 : w.ground = some .bigamy
  /-- [s11] 원문: "청구인이 검사를 상대로 위 협의이혼의 무효확인을 구하는 소를 제기하여 그 판시와 같은 확정심판을 받았고" -/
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

end VJK.Civil.Parentage.Cases.C70Meu18
