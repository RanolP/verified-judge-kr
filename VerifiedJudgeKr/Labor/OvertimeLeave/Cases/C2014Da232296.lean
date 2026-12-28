import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2017-05-17 선고 2014다232296 (임금)

원문: precedent-kr `민사/대법원/대법원_2017-05-17_2014다232296_232302.md` (sha256 `715f70bf5861aca9…`).
문장 대장: `docs/overt56/ledger/2014다232296.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2014Da232296

namespace I1

/-!
## 쟁점 2014다232296-1 — 검증용(사후 검증)

법원의 결론: 그 기간은 출근한 것으로 본다
[s22] 원문: "원고가 업무상 재해로 휴업한 기간이 1년 전체일지라도 이 사건 조항을 적용하여 출근율을 계산하여야 하는데"

이 판결이 스스로 세운 법리로 증명함: injury_any_length
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "원고가 2000. 12.경부터 2012. 7.경까지 업무상 재해로 전혀 출근하지 못한 사실" -/
  f1 : w.absence = some .occupationalInjury

theorem holding (w : World) (hf : Findings w) : Counted w .attended := by
  exact .injury hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    absence := some .occupationalInjury }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다232296-2 — 검증용(사후 검증)

법원의 결론: 1년 근로에 따른 연차휴가권(또는 그 수당 청구권)이 생겼다
[s22] 원문: "원고가 전혀 출근하지 않았다고 하여 연차휴가수당을 청구할 수 없게 되는 것도 아니므로"

**미증명** (no_facts): 휴가를 쓰지 않았다는 말은 원고의 주장(s19)에만 있고, 2009년부터 2011년까지 휴가를 쓸 수 있었고(s22) 2012. 7.경까지 출근하지 못했다는 인정(s18)은 있으나, 휴가를 쓰지 않은 채 1년이 지나 소멸했다고 직접 인정한 구절은 없다. 출근율은 몇 %인지 적지 않고 충족함이 명백하다고만 했다(s22). 휴가를 쓸 해당 연도에 출근하지 않으면 수당을 주지 않는다는 단체협약·취업규칙이 무효라는 법리(s17)도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제60조 제1항, 제6항 제1호" -/
  f1 : w.leaveLaw = some .act6974
  /-- [s18] 원문: "원고가 2000. 12.경부터 2012. 7.경까지 업무상 재해로 전혀 출근하지 못한 사실" -/
  f9 : w.absence = some .occupationalInjury

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    leaveLaw := some .act6974
    absence := some .occupationalInjury }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.OvertimeLeave.Cases.C2014Da232296
