import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2013-12-26 선고 2012도5875 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2013-12-26_2012도5875.md` (sha256 `9c1faee9be4fe490…`).
문장 대장: `docs/wage36/ledger/2012도5875.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2012Do5875

namespace I1

/-!
## 쟁점 2012도5875-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "원심판결에는 상시 근로자 수 산정에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 원심이 상시 근로자 수를 퇴직일 전 1개월 기준으로 산정한 것이 법리오해라고만 하고, 전체 근무기간을 기준으로 다시 심리·판단하도록 파기환송했다(s15, s16). 이 사업장의 상시 근로자 수가 5인 이상인지, 따라서 퇴직금 지급의무와 죄가 성립하는지는 판단하지 않았다. 피고인이 사용자라는 점, 퇴직금 액수, 14일 이내 미지급, 연장 합의 없음은 공소사실 요지(s8)에만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "공소외인이 2010. 8. 15. 위 사업장에서 퇴직한" -/
  f1 : w.endKind = some .retire
  /-- [s9] 원문: "공소외인이 2010. 8. 15. 위 사업장에서 퇴직한" -/
  f2 : w.endDate = some 20100815

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20100815 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2012Do5875
