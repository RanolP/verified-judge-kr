import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2006-12-07 선고 2006다53627 (임금)

원문: precedent-kr `민사/대법원/대법원_2006-12-07_2006다53627.md` (sha256 `e9faeb99190c0794…`).
문장 대장: `docs/minwage6/ledger/2006다53627.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2006Da53627

namespace I1

/-!
## 쟁점 2006다53627-1 — 보정용

법원의 결론: 최저임금액에 미달한다(차액을 지급할 의무가 있다)
[s11] 원문: "근무일수에 따른 최저임금에서 실제 지급받은 임금을 공제한 차액"

**미증명** (other): 순환: 다툰 점이 산업연수생의 근로자성(w.worker) 자체여서 이를 전제로 받지 않았다. 근로자성을 사실(지시·감독, 1일 8시간 근로, 수당 지급)에서 끌어내는 규칙이 없다. 미달 여부도 이 판결문에는 금액·시간이 없고, 원심(2005나12018) 판결문의 기본급은 일급과 매월 중국화 423위안으로 나뉘는데 월 근무일수가 생략된 별표에만 있어 BelowMin도 계산하지 못한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고 회사의 창원공장에서 여타 국내 근로자들과 마찬가지로 피고 회사의 지시·감독하에 근로를 제공하였을" -/
  f1 : w.taxi = some false
  /-- [s12] 원문: "구 최저임금법(2005. 5. 31. 법률 제7563호로 개정되어 2005. 9. 1. 시행되기 전의 것)" -/
  f2 : w.statedEra = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    taxi := some false
    statedEra := some .old }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006다53627-2 — 보정용

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s12] 원문: "‘수습사용중인 자’로 볼 수 없으므로"

**미증명** (rule_gap): 수습 사용 중인 자의 적용 제외·감액(구 제7조 제2호, 현행 제5조 제2항)을 정한 규칙과 어휘가 없다. 판결문도 근로계약과 직무의 내용을 구체적으로 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 최저임금법(2005. 5. 31. 법률 제7563호로 개정되어 2005. 9. 1. 시행되기 전의 것)" -/
  f1 : w.statedEra = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    statedEra := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2006Da53627
