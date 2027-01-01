import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2022-12-29 선고 2018도2720 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2022-12-29_2018도2720.md` (sha256 `59a384157aa96ccd…`).
문장 대장: `docs/wage36/ledger/2018도2720.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2018Do2720

namespace I1

/-!
## 쟁점 2018도2720-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s18] 원문: "원심의 판단에 상고이유 주장과 같이 상위 수급인에 대한 처벌을 희망하지 아니하는 의사표시의 해석 등에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: wish_covers
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2018. 3. 20. 법률 제15513호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [m1] 원문: "구 근로기준법(2018. 3. 20. 법률 제15513호로 개정되기 전의 것) 제36조, 제44조, 제109조" -/
  f2 : w.barInApplied = true
  /-- [s17] 원문: "근로자 공소외 1 등이 상위 수급인 공소외 2에 대하여 처벌을 희망하지 아니하는 의사를 표시한" -/
  f3 : w.wishToUpper = true
  /-- [s17] 원문: "제1심판결 선고 전에 처벌을 희망하지 아니하는 의사표시가 있는 때에 해당한다고 보아" -/
  f4 : w.wishTiming = some .beforeIndictment ∨ w.wishTiming = some .beforeFirstJudgment
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.listed = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "하수급인인 피고인 1, 직상 수급인인 피고인 2에 대한 처벌을 희망하지 아니하는 의사표시도 포함되어 있다고 봄이 타당하다" -/
  a1 : w.wishCovers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  refine exempt_of_barred w ⟨?_, Or.inr ⟨hf.f3, ha.a1⟩, hf.f4, not_listed_of_none w hf.f5⟩
  simp [BarRegime, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    barInApplied := true
    wishToUpper := true
    wishTiming := some .beforeFirstJudgment
    wishCovers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2018Do2720
