import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2020-01-30 선고 2016다236407 (임금)

원문: precedent-kr `민사/대법원/대법원_2020-01-30_2016다236407.md` (sha256 `3b9f6c81712433f3…`).
문장 대장: `docs/overt56/ledger/2016다236407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2016Da236407

namespace I1

/-!
## 쟁점 2016다236407-1 — 검증용(사후 검증)

법원의 결론: 휴일근로 가산임금을 지급할 의무가 없다
[s21] 원문: "휴일로 볼 수 없는 ‘연장근무일’에 이루어진 1일 10시간 초과 근로에 대하여 구 근로기준법 제56조에서 정한 휴일근로수당이 지급되어야 하는 것은 아니다"

**미증명** (other): 순환: 다툼은 연장근무일(Shift)이 휴일로 정한 날인지다. 휴일이 아니라는 값은 이 법원의 평가(s21~s23)에서만 나온다. 단체협약의 문언, 관행, 수당의 명목을 종합해 휴일 여부를 끌어내는 법리가 규칙에 없다. 또 dayKind는 소정근로일과 휴일만 두고 있어 격주로 연장근로를 하는 날을 그대로 적을 값이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "‘연장근무일’에 이루어진 1일 10시간 초과 근로" -/
  f1 : ∃ m, w.dayMin = some m ∧ 600 < m

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dayMin := some 660 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2016Da236407
