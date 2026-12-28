import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1985-09-10 선고 85므35 (혼인취소)

원문: precedent-kr `가사/대법원/대법원_1985-09-10_85므35.md` (sha256 `dc24240a2ac5cac4…`).
문장 대장: `docs/parent847/ledger/85므35.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C85Meu35

namespace I1

/-!
## 쟁점 85므35-1 — hold-out(사후 검증)

법원의 결론: 혼인·입양을 취소한다
[s21] 원문: "원심이 이 사건 혼인의 취소청구를 인용한 제1심 심판을 유지한 조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: bigamy_revived
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "이 사건 혼인의 취소청구를 인용한 제1심 심판" -/
  f1 : w.suit = some .marriageCancel
  /-- [m1] 원문: "민법 제810조" -/
  f2 : w.ground = some .bigamy
  /-- [s16] 원문: "82드198 사건의 심판을 취소하고" -/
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

end VJK.Civil.Parentage.Cases.C85Meu35
