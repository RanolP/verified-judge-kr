import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2002-09-24 선고 2002도2243 (폭력행위등처벌에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2002-09-24_2002도2243.md` (sha256 `eb0276572fc52dc1…`).
문장 대장: `docs/cba32/ledger/2002도2243.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2002Do2243

namespace I1

/-!
## 쟁점 2002도2243-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않아 점거·출입이 죄가 되지 않는다
[s8] 원문: "출입한 행위가 주거침입죄에 해당하지 아니한다고 판단한 것은 옳고"

**미증명** (other): 순환: 직장폐쇄가 방어수단으로 상당한지(w.defensive)가 검사의 상고이유로 다툰 점이고, 법원은 제반 사정을 종합해 정당성이 없다고 평가했다. 이 평가를 전제로 받으면 결론을 받는 것과 같다. 참여 조합원이 소수이고 업무에 특별한 지장이 없었다는 사정에서 ¬ w.defensive를 끌어내는 규칙도 없다. 정당성이 없다고 할 때 출입이 죄가 되지 않는다는 효과만 조건부로 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "특별히 일반 교직원들의 출입이 통제되지 아니한 주차장과 식당 또는 노동조합 사무실 등지에 출입한" -/
  f1 : w.entryLawful = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    entryLawful := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2002Do2243
