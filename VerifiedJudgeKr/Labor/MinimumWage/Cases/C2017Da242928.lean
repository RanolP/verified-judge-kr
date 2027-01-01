import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2022-09-29 선고 2017다242928 (미지급임금청구[택시회사가 운송수입금 전액관리제와 정액급여제를 시행하되 단체협약에 따라 소속 택시기사들의 실제 운송수입금 납부액이 기준 운송수입금액에 미치지 못하면 월 정액급여에서 그 미달액을 공제한 것의 효력 등이 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2022-09-29_2017다242928.md` (sha256 `480ab3bcd72dcb6a…`).
문장 대장: `docs/minwage6/ledger/2017다242928.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2017Da242928

namespace I1

/-!
## 쟁점 2017다242928-1 — 검증용(사후 검증)

법원의 결론: 공제한 뒤의 급여로 비교대상 임금을 계산한다
[s42] 원문: "이 사건 공제가 이루어진 이후의 급여를 기준으로 비교대상 임금을 계산한 후 이를 최저임금액과 비교하는 방식으로 판단하여야 한다"

이 판결이 스스로 세운 법리로 증명함: deduction_after
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "기준 운송수입금’이라 한다)에 미치지 못하는 운송수입금을 입금하였을 때는 그 차액만큼 ‘가불금’이라는 명목으로 급여에서 공제" -/
  f1 : w.deduction = some .quotaShortfall

theorem holding (w : World) (hf : Findings w) : ¬ w.special → CompareAfterDeduction w := by
  intro hs
  refine ⟨hs, ?_⟩
  intro gross cut unpaid
  simp [comparedPay, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deduction := some .quotaShortfall }

theorem consistent : Findings model := by
  exact ⟨rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.MinimumWage.Cases.C2017Da242928
