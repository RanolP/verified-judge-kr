import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2020-10-29 선고 2019다262582 (임금)

원문: precedent-kr `민사/대법원/대법원_2020-10-29_2019다262582.md` (sha256 `de4e547cbac3dc0e…`).
문장 대장: `docs/cba32/ledger/2019다262582.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2019Da262582

namespace I1

/-!
## 쟁점 2019다262582-1 — 검증용(사후 검증)

법원의 결론: 공정대표의무를 위반했다
[s36] 원문: "절차적 공정대표의무를 위반한 것이며"

**미증명** (other): 순환: 다르게 대한 데에 합리적 이유가 있는지(justified)가 바로 다툰 점이고, 법원의 "합리적 이유 없이 차별" 판단을 전제로 받으면 결론을 되풀이하게 된다. 대법원은 중요한 사항인 잠정합의안의 정보제공·의견수렴을 전혀 하지 않은 것이 재량권의 범위를 벗어난 차별이라고 했으나, 규칙에 이 절차적 의무의 기준이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "소수노동조합인 원고 세종호텔노동조합" -/
  f1 : w.participated = some true
  /-- [s31] 원문: "원고 세종호텔노동조합에 잠정합의안 마련사실을 알리거나 이에 대해 설명하고 그로부터 의견을 수렴하지는 않았고" -/
  f2 : w.treatment = some .information
  /-- [s36] 원문: "자신의 대의원들에게만 이를 알리고 대의원회의 결의 절차를 거쳤을 뿐 원고 세종호텔노동조합에 대해서는 잠정합의안 마련사실을 알리거나 이에 대하여 설명하고 그로부터 의견을 수렴하는 절차를 전혀 거치지 않은 것" -/
  f3 : w.differed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.participated = some true ∧ w.differed = some true := by
  exact ⟨hf.f1, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    participated := some true
    treatment := some .information
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019다262582-2 — 검증용(사후 검증)

법원의 결론: 문제 된 일은 공정대표의무 위반이 아니다
[s42] 원문: "차별의 존재를 전제로 하는 절차적 공정대표의무 위반은 인정하기 어렵다"

이 판결이 스스로 세운 법리로 증명함: ratification_vote
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "자신의 임시대의원회에 원고 세종호텔노동조합의 대의원이나 조합원을 참여시키지 않았다" -/
  f1 : w.treatment = some .ratificationVote
  /-- [s31] 원문: "자신의 임시대의원회에 원고 세종호텔노동조합의 대의원이나 조합원을 참여시키지 않았다" -/
  f9 : w.differed = some true

theorem holding (w : World) (hf : Findings w) : RatificationOnly w := by
  exact ⟨hf.f1, hf.f9, fun h => by obtain ⟨_, _, _, k, hk, hn⟩ := h; rw [hf.f1] at hk; cases hk; exact hn rfl⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    treatment := some .ratificationVote
    differed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2019Da262582
