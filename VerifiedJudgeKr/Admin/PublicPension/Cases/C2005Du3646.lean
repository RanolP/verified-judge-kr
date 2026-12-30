import VerifiedJudgeKr.Admin.PublicPension.Rules

/-!
# 대법원 2005-08-19 선고 2005두3646 (퇴직급여지급처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2005-08-19_2005두3646.md` (sha256 `aa6b5041723aa2e3…`).
문장 대장: `docs/opens65/ledger/2005두3646.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.PublicPension.Cases.C2005Du3646

namespace I1

/-!
## 쟁점 2005두3646-1 — 보정용

법원의 결론: 급여 감액사유에 해당하지 않는다
[s19] 원문: "원심의 위와 같은 판단은 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: annulled_removal_period
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "공무원연금법 제64조 제1항 제1호 소정의 '재직중의 사유로 금고 이상의 형을 받은 때'에 해당한다고 볼 수 없다고 판단하였다" -/
  f1 : w.reason = some .sentence
  /-- [s14] 원문: "원고가 해임기간 중의 범죄사실로 금고 이상의 형을 선고받아 확정된 것" -/
  f2 : w.penalty = some .imprisonment ∧ w.final = some true
  /-- [s14] 원문: "해임처분취소의 판결에 의하여 복직이 된 원고가 해임되어 있던 기간 중의 범죄사실로" -/
  f3 : ∃ cs, w.crimes = some cs ∧ ∀ c ∈ cs, c.time = .whileRemoved

theorem holding (w : World) (hf : Findings w) : ¬ Ground w .old := by
  obtain ⟨cs, hc, ht⟩ := hf.f3
  rintro (⟨_, _, _, ⟨cs', hc', c, hm, hs, _⟩, _⟩ | ⟨h, _⟩ | ⟨h, _⟩)
  · rw [hc] at hc'; cases hc'
    simp [InService, ht c hm] at hs
  · rw [hf.f1] at h; cases h
  · rw [hf.f1] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reason := some .sentence
    penalty := some .imprisonment
    final := some true
    crimes := some [⟨.whileRemoved, .intent, false⟩] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.PublicPension.Cases.C2005Du3646
