import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1987-02-24 선고 86므125 (혼인취소)

원문: precedent-kr `가사/대법원/대법원_1987-02-24_86므125.md` (sha256 `c6d056d1110ca9c4…`).
문장 대장: `docs/parent847/ledger/86므125.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C86Meu125

namespace I1

/-!
## 쟁점 86므125-1 — hold-out(사후 검증)

법원의 결론: 혼인·입양을 취소한다
[s22] 원문: "원심의 위 사실인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: bigamy_revived
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "중혼의 성립 및 그 취소에 관한 법리를 오해한" -/
  f1 : w.suit = some .marriageCancel
  /-- [s22] 원문: "중혼의 성립 및 그 취소에 관한 법리를 오해한" -/
  f2 : w.ground = some .bigamy
  /-- [s17] 원문: "위 83드1592호 이혼심판청구사건에 관하여 1983.10.18 선고한 심판을 취소하고" -/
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

end VJK.Civil.Parentage.Cases.C86Meu125
