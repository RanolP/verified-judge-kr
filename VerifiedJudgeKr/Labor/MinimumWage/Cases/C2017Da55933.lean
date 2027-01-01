import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2022-10-14 선고 2017다55933 (임금등)

원문: precedent-kr `민사/대법원/대법원_2022-10-14_2017다55933.md` (sha256 `6605f7ae5fd6c108…`).
문장 대장: `docs/minwage6/ledger/2017다55933.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2017Da55933

namespace I1

/-!
## 쟁점 2017다55933-1 — 검증용(사후 검증)

법원의 결론: 공제한 뒤의 급여로 비교대상 임금을 계산한다
[s20] 원문: "이 사건 공제가 이루어진 이후의 급여를 기준으로 비교대상 임금을 계산한 후 이를 최저임금액과 비교하는 방식으로 판단하여야 한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "기준 운송수입금’이라 한다)에 미치지 못하는 운송수입금을 입금하였을 때에는 그 차액만큼 가불금 등 명목으로 급여에서 공제" -/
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

end VJK.Labor.MinimumWage.Cases.C2017Da55933
