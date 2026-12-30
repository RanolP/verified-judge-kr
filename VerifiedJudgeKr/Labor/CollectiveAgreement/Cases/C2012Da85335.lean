import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2016-05-24 선고 2012다85335 (임금)

원문: precedent-kr `민사/대법원/대법원_2016-05-24_2012다85335.md` (sha256 `9f3230fc6744aa3e…`).
문장 대장: `docs/cba32/ledger/2012다85335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2012Da85335

namespace I1

/-!
## 쟁점 2012다85335-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하다
[s12] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (other): 순환: 직장폐쇄 개시가 방어수단으로 상당한지(defensive)가 상고이유 제1점에서 다툰 점 자체다. 쟁의행위 개시 뒤의 직장폐쇄라는 것(StrikeFirst)만 날짜로 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2010. 2. 5. 조합원 총회에서 쟁의행위를 하기로 결정하고 당일 연장근로를 거부한 이후" -/
  f1 : w.actionStart = some 20100205
  /-- [s11] 원문: "피고는 2010. 2. 16. 06:30부터 피고의 승용공장, 상용공장 전체에 대하여 발레오만도 지회 조합원의 출입을 전면 금지한다는 내용의 부분적인 직장폐쇄를 한 사실" -/
  f2 : w.lockoutOn = some 20100216

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StrikeFirst w := by
  exact Or.inr ⟨_, _, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actionStart := some 20100205
    lockoutOn := some 20100216 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다85335-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나(심리 미진 파기환송 등) 이 영역의 다른 결론이다
[s24] 원문: "원심의 이와 같은 판단에는 직장폐쇄의 정당성에 관한 법리를 오해하여 필요한 심리를 제대로 하지 아니함으로써 판결에 영향을 미친 위법이 있고"

**미증명** (court_undetermined): 대법원은 2010. 3.경 이후의 어느 시점부터 공격적 직장폐쇄로 정당성을 상실한 것으로 "볼 여지가 크다"고 하고, 진정한 복귀 의사의 시기와 유지 목적을 더 심리하라고 파기환송했다. 정당성 상실 여부와 시점의 결론을 내지 않았다. 쟁의행위 중단도 "사실상 종료되었다고 볼 여지"에 그쳐 strikeStopped로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "2010. 2. 22. 피고에게 2010. 2. 23.까지 전체 조합원이 업무에 복귀하겠다는 의사를 표시하면서" -/
  f1 : w.returnDeclared = some true
  /-- [s21] 원문: "이 사건 직장폐쇄는 2010. 2. 16.부터 2010. 5. 24.까지 98일이나 되는 장기간 동안 지속되었는데" -/
  f2 : w.lockoutKept = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    returnDeclared := some true
    lockoutKept := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.CollectiveAgreement.Cases.C2012Da85335
