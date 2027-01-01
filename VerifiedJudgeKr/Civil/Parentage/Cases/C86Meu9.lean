import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1986-06-24 선고 86므9 (혼인무효확인등)

원문: precedent-kr `가사/대법원/대법원_1986-06-24_86므9.md` (sha256 `6cc917c061a31cbf…`).
문장 대장: `docs/parent847/ledger/86므9.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C86Meu9

namespace I1

/-!
## 쟁점 86므9-1 — 보정용

법원의 결론: 혼인·입양을 취소한다
[s17] 원문: "전혼의 배우자인 청구인이 생존하는 중혼당사자의 일방인 피청구인을 상대로 하여 혼인취소를 구할 수 있음은"

이 판결이 스스로 세운 법리로 증명함: bigamist_dead
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "소론과 같은 중혼 및 혼인취소에 관한 법리오해" -/
  f1 : w.suit = some .marriageCancel
  /-- [s20] 원문: "소론과 같은 중혼 및 혼인취소에 관한 법리오해" -/
  f2 : w.ground = some .bigamy
  /-- [s10] 원문: "청구외인은 청구인과 1956.6.30 혼인신고를 마친후 그 무렵 사실상 동거생활을 하고 있던 피청구인과 혼인을 하기 위하여 청구인을 상대로 이혼심판청구를 하였으나 이에 패소하자" -/
  f3 : w.priorMarriageSubsisting = some true
  /-- [s10] 원문: "청구외인은 청구인과 1956.6.30 혼인신고를 마친후" -/
  f4 : w.plaintiff = some .priorSpouse
  /-- [s17] 원문: "생존하는 중혼당사자의 일방인 피청구인" -/
  f5 : w.defendant = some .livingParty
  /-- [s11] 원문: "1983.12.24 사망하였다" -/
  f6 : w.bigamistDied = some 19831224

theorem holding (w : World) (hf : Findings w) : CancellableAfterDeath w := by
  exact ⟨⟨Or.inl hf.f1, Or.inl ⟨hf.f2, Or.inl hf.f3⟩, Or.inl (Or.inr ⟨hf.f1, hf.f2⟩)⟩, hf.f1, hf.f2, hf.f4, hf.f5, _, hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .marriageCancel
    ground := some .bigamy
    priorMarriageSubsisting := some true
    plaintiff := some .priorSpouse
    defendant := some .livingParty
    bigamistDied := some 19831224 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C86Meu9
