import VerifiedJudgeKr.Civil.CoOwnership.Rules

/-!
# 대법원 2002-05-14 선고 2002다9738 (건물등철거등)

원문: precedent-kr `민사/대법원/대법원_2002-05-14_2002다9738.md` (sha256 `e908569984060b71…`).
문장 대장: `docs/coown265/ledger/2002다9738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CoOwnership.Cases.C2002Da9738

namespace I1

/-!
## 쟁점 2002다9738-1 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s12] 원문: "피고 1, 피고 2에 대하여 위 건물의 철거 내지 건물에서의 퇴거를 구할 수 없다고 판단하였는바"

이 판결이 스스로 세운 법리로 증명함: majority_manages
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "과반수 지분의 공유자인 소외 1로부터 1999. 7. 2. 위 대지의 사용·수익을 허락받았고" -/
  f1 : w.party = some .licensee
  /-- [s12] 원문: "과반수 지분의 공유자인 소외 1로부터 1999. 7. 2. 위 대지의 사용·수익을 허락받았고" -/
  f2 : w.backingShare = some .overHalf

theorem holding (w : World) (hf : Findings w) : ¬ w.useExceedsManagement → ¬ Exclusion w := by
  exact not_exclusion_of_backed w (Or.inr hf.f1) ⟨_, hf.f2, trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    party := some .licensee
    backingShare := some .overHalf }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2002다9738-2 — 보정용

법원의 결론: 공유자(청구인)가 구하는 권리·행위의 효력이 인정되지 않는다
[s20] 원문: "피고 1에게 부당이득의 반환 의무가 없다고 판단한 것은 위 법리에 비추어 정당하고"

이 판결이 스스로 세운 법리로 증명함: licensee_no_gain
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "과반수 지분권자인 소외 1의 사용·수익을 허락받은" -/
  f1 : w.party = some .licensee
  /-- [s20] 원문: "과반수 지분권자인 소외 1의 사용·수익을 허락받은" -/
  f2 : w.backingShare = some .overHalf

theorem holding (w : World) (hf : Findings w) : ¬ UnjustGain w := by
  rintro ⟨-, -, -, h | h | h⟩
  · simp [hf.f1] at h
  · exact backed_excl w ⟨_, hf.f2, trivial⟩ h.2.1
  · simp [hf.f1] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    party := some .licensee
    backingShare := some .overHalf }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.CoOwnership.Cases.C2002Da9738
