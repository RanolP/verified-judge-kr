import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2011-07-14 선고 2008두4275 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-14_2008두4275.md` (sha256 `ac9d312bb47a53dc…`).
문장 대장: `docs/inh13/ledger/2008두4275.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2008Du4275

namespace I1

/-!
## 쟁점 2008두4275-1 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s10] 원문: "같은 취지의 원심의 판단은 정당하고"

**미증명** (no_facts): ¬ Deductible w에는 피상속인이 비거주자라는 사실(resident = some false), 그 채무가 가압류로 보전되었을 뿐이라는 사실(security = some .attachment), 국내 사업장 장부로 확인되는 채무가 아니라는 사실(inBusinessBooks = false)이 필요하다. 판결문 제1점 부분(s8~s10)은 조문과 일반 법리를 말한 뒤 '같은 취지의 원심의 판단은 정당하다'고만 하고, 이 사건 피상속인이 비거주자이고 문제된 채무가 가압류로 보전되었다는 인정사실 문장을 적지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2002. 12. 18. 법률 제6780호로 개정되기 전의 것) 제1조 제1항 제2호, 제14조 제2항" -/
  f1 : w.lawBefore = some 6780
  /-- [s14] 원문: "원고들의 피상속인인 소외인이 2002. 9. 14. 사망함에 따라" -/
  f2 : w.death = some 20020914

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6780
    death := some 20020914 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C2008Du4275
