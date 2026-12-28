import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2021-12-16 선고 2016다7975 (임금)

원문: precedent-kr `민사/대법원/대법원_2021-12-16_2016다7975.md` (sha256 `36c26db794eefff4…`).
문장 대장: `docs/overt56/ledger/2016다7975.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2016Da7975

namespace I1

/-!
## 쟁점 2016다7975-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s28] 원문: "명절상여를 소정근로 여부와 상관없이 특정 시점에 재직 중인 근로자에게만 지급하는 임금이라고 볼 수 없다"

**미증명** (other): 순환: 다툼은 급여세칙의 일할 지급 규정에도 불구하고 명절상여를 퇴직자에게 주지 않는 묵시적 합의나 관행이 있었는지다(s20, s21). 퇴직해도 근무일수에 비례해 지급하는 임금이라는 값(proRata)을 받으면 그 답(s30~s33)을 전제로 두는 것이 된다. 관행이 규정을 바꾸는지는 규칙이 다루지 않는다. 지급률의 기준이 되는 급여와 지급 대상이 전원이라는 구절도 없어 basePayShare·recipients는 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "설날과 추석에 각각 50%의 명절상여를" -/
  f1 : w.schedule = some .periodic

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2016Da7975
