import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2007-06-29 선고 2004다48836 (임금)

원문: precedent-kr `민사/대법원/대법원_2007-06-29_2004다48836.md` (sha256 `3403e879e100cd6c…`).
문장 대장: `docs/minwage6/ledger/2004다48836.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2004Da48836

namespace I1

/-!
## 쟁점 2004다48836-1 — 보정용

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s20] 원문: "원고들에 대해서는 위 규정에 의해 정해진 최저임금액을 그대로 적용할 수는 없는 것이고"

이 판결이 스스로 세운 법리로 증명함: piecework_rate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "기본급 없이 상품판매액수에 소정의 성과급율을 곱하여 산출한 성과급을 지급받는" -/
  f1 : w.commissionOnly = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "정확한 실근로시간을 산출하는 것이 어려우며" -/
  a1 : w.hoursUnclear

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NoticeRateOff w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    commissionOnly := some true
    hoursUnclear := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004다48836-2 — 보정용

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s48] 원문: "최저임금 미달 여부는 매월 지급된 임금을 기준으로 판단하여야 한다고 한 것은 옳고"

이 판결이 스스로 세운 법리로 증명함: compare_term
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s48] 원문: "월급제인 이 사건의 경우" -/
  f1 : w.payTermMonths = some 1

theorem holding (w : World) (hf : Findings w) : ComparedMonthly w := by
  exact ⟨1, hf.f1, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payTermMonths := some 1 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2004Da48836
