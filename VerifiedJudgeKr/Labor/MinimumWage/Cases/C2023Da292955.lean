import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2024-02-29 선고 2023다292955 (임금)

원문: precedent-kr `민사/대법원/대법원_2024-02-29_2023다292955.md` (sha256 `f01f72ec0a25d968…`).
문장 대장: `docs/minwage6/ledger/2023다292955.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2023Da292955

namespace I1

/-!
## 쟁점 2023다292955-1 — 검증용(사후 검증)

법원의 결론: 소정근로시간 합의(조항)가 유효하다
[s21] 원문: "2013년 단체협약에서 소정근로시간을 40분 단축한 것이 강행법규인 특례조항의 적용을 잠탈하기 위한 탈법행위에 해당한다고 보기 어렵다"

**미증명** (other): 순환: ¬ ClauseVoid를 증명하려면 회피 목적이 없다(¬ evadePurpose)거나 불일치·형식성이 없다는 평가를 받아야 하는데, 그것이 이 쟁점에서 다툰 결론이다. 단축의 정도와 최저임금과의 차이에서 회피 목적을 부정하는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2007년 단체협약은 소정근로시간을 6시간 40분으로 정하였는데, 특례조항이 시행된 후 체결된 2009년 및 2011년 단체협약은 소정근로시간을 그대로 유지하였고" -/
  f1 : w.priorDayMin = some 400
  /-- [s18] 원문: "2013년 단체협약에서 소정근로시간을 6시간으로 정함으로써 종전에 비해 40분을 단축하였을 뿐" -/
  f2 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDayMin := some 400
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2023다292955-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s22] 원문: "2017년 및 그 이후에 체결된 단체협약에 따른 소정근로시간 단축합의가 탈법행위에 해당하는지 여부를 단체협약별로"

**미증명** (court_undetermined): 2017년 이후의 합의에 대해서는 결론을 내지 않고 판단 기준만 제시하고 환송했다(s22, s23).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "2015년 단체협약에서도 소정근로시간은 6시간으로 변동이 없었다" -/
  f1 : w.priorDayMin = some 360
  /-- [s22] 원문: "2017년 및 그 이후에 체결된 단체협약에 따른 소정근로시간 단축합의" -/
  f2 : w.shortened = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDayMin := some 360
    shortened := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2023다292955-3 — 검증용(사후 검증)

법원의 결론: 그 밖의 결론(규칙에 목표가 없다)
[s17] 원문: "소정근로시간의 단축합의가 최저임금법상 특례조항 등의 적용을 잠탈하기 위한 탈법행위로서 무효인지 여부를 판단할 경우에는 특별한 사정이 없는 한 주휴시간은 제외하여야 한다"

**미증명** (rule_gap): 규칙의 구법 환산(divisor .old)은 미달 여부에만 쓰이고, 탈법행위 판단에서 어떤 시간으로 비교할지는 규칙에 없다. 비교대상 임금 합계 949,110원은 있으나(s20) 나눌 월 소정근로시간 수가 판결문에 없어 종전 시간으로 최저임금 이상이었다는 점도 계산하지 못한다.
-/

end I3

end VJK.Labor.MinimumWage.Cases.C2023Da292955
