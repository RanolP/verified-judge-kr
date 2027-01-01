import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 1992-12-22 선고 92누13189 (부당해고구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-12-22_92누13189.md` (sha256 `d240769b48409030…`).
문장 대장: `docs/cba32/ledger/92누13189.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C92Nu13189

namespace I1

/-!
## 쟁점 92누13189-1 — 보정용

법원의 결론: 단체협약이 그 근로자에게 적용되지 않는다(조합원 범위에서 빠졌거나 일반적 구속력이 미치지 않는다)
[s15] 원문: "참가인회사의 단체협약은 노동조합법 제37조 소정의 일반적 구속력을 가지지 아니하고 조합원에게만 적용되며"

**미증명** (vocab_gap): 다툰 점이 바로 반수를 셀 때의 분모, 곧 촉탁사원이 상시 사용되는 동종의 근로자에 드는지다. World에는 결과값인 sameKindTotal만 있고, 그것을 끌어낼 사실(촉탁사원 약 500명, 1년 이하의 고용기간, 만료와 동시에 갱신, 통상 업무 수행)을 옮길 필드와 반복갱신 법리의 규칙이 없다. 법원이 인정한 사실은 가입자격 있는 사원이 1703명이라는 것이고, 그들이 상시 사용되는 동종의 근로자라는 것은 다툼에 대한 법원의 판단이어서 sameKindTotal = some 1703을 전제로 받으면 순환이다(받으면 2 × 758 = 1516 < 1703으로 HalfFail이 선다). 반수 미달이라는 구절도 같은 판단이어서 halfFound로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "실제로 노동조합에 가입한 사원수는 758명" -/
  f1 : w.covered = some 758

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    covered := some 758 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C92Nu13189
