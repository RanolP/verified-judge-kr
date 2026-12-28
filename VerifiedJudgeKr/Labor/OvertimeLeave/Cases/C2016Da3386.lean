import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2020-06-25 선고 2016다3386 (임금)

원문: precedent-kr `민사/대법원/대법원_2020-06-25_2016다3386.md` (sha256 `9c4d2f6be192d744…`).
문장 대장: `docs/overt56/ledger/2016다3386.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2016Da3386

namespace I1

/-!
## 쟁점 2016다3386-1 — 검증용(사후 검증)

법원의 결론: 휴일근로 가산임금을 지급할 의무가 없다
[s18] 원문: "이 사건 교육은 구 근로기준법 제56조에서 정한 휴일근로에 해당하지 않아 휴일근로수당이 지급되어야 하는 것은 아니다"

**미증명** (other): 순환: 다툼은 격일제의 비번일이 휴일로 정한 날인지다. 휴일이 아니라는 값은 이 법원의 평가(s18, s20, s22)에서만 나온다. 단체협약 등의 문언, 관행, 임금의 명목을 종합해 휴일 여부를 끌어내는 법리가 규칙에 없다. 휴일로도 소정근로일로도 정하지 않은 날이라는 값(dayKind = off)은 이 다툼의 결론 자체라 전제로 받지 않았다. 원심은 단체협약 등으로 정해진 휴일이라고 보았다(s23).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "1일 2시간씩" -/
  f1 : w.dayMin = some 120

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dayMin := some 120 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C2016Da3386
