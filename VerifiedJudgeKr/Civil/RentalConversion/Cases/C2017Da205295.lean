import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2020-11-12 선고 2017다205295 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2020-11-12_2017다205295.md` (sha256 `21fd9ef52cdfb5aa…`).
문장 대장: `docs/rent21/ledger/2017다205295.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2017Da205295

namespace I1

/-!
## 쟁점 2017다205295-1 — 검증용(사후 검증)

법원의 결론: 산정기준을 넘는 범위에서 분양계약이 무효다(초과분 반환)
[s14] 원문: "그 초과하는 범위 내에서 이 사건 각 분양계약은 무효이고"

**미증명** (no_facts): 공공건설임대주택이라는 사실, 전용면적 85제곱미터 이하라는 사실, 초과했다는 판단이나 계약가격·정당한 가격의 금액이 이 아파트에 관해 적혀 있지 않다. 법원의 말도 '초과한다면'이라는 조건문이어서 exceedsJudged로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "우선분양전환권자인 원고들로부터 지급받은 분양대금" -/
  f1 : w.priorityBuyer = some true
  /-- [s14] 원문: "민간 임대사업자인 피고" -/
  f2 : w.publicOperator = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorityBuyer := some true
    publicOperator := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017다205295-2 — 검증용(사후 검증)

법원의 결론: 건축비 산정이 기준에 맞는다
[s31] 원문: "원심이 이 사건 감정 결과의 증명력을 배척하고 이 사건 취득세 과세표준 신고액을 기초로 실제 건축비를 산정한 것은 정당하고"

**미증명** (no_facts): 산정에 쓴 건축비, 표준건축비, 실제 투입 건축비의 금액이 없다. 적힌 금액(감정 결과의 순공사원가 추정치)은 법원이 증명력을 배척한 값이다. 취득세 과세표준 신고액이 실제 건축비인지는 바로 다툰 점이어서 전제로 받으면 순환이다. 어떤 자료로 실제 건축비를 인정하는지는 규칙이 다루지 않는다.
-/

end I2

end VJK.Civil.RentalConversion.Cases.C2017Da205295
