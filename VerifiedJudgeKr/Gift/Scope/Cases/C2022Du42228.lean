import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2025-04-24 선고 2022두42228 (증여세부과처분취소[구 「상속세 및 증여세법」(2016. 12. 20. 법률 제14388호로 개정되기 전의 것, 이하 ‘구 상증세법’) 제39조 제1항 제1호 (다)목 및 같은 법 제4조 제4항 전단의 적용이 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2025-04-24_2022두42228.md` (sha256 `a6d36d1597df353f…`).
문장 대장: `docs/gift2/ledger/2022두42228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2022Du42228

namespace I1

/-!
## 쟁점 2022두42228-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s30] 원문: "이 사건 비과세조항의 요건을 충족하지 못한 이상, 이 사건 처분이 적법하다는"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s29] 원문: "기존 주주가 아닌 소외 4, 소외 5에게 인수가액의 1/10에 해당하는 가액으로 양도한 사실이 인정되므로" -/
  f1 : ¬ w.returnedToDonor

theorem holding (w : World) (hf : Findings w) : ¬ ReturnReliefPossible w := by
  exact fun h => hf.f1 h.2.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    returnedToDonor := False }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2022Du42228
