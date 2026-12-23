import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2015-07-24 선고 2014구단55505 (양도소득세등부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2015-07-24_2014구단55505.md` (sha256 `1bde94da6c294d52…`).
문장 대장: `docs/pit_onehouse/ledger/2014구단55505.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2014GuDan55505

namespace I1

/-!
## 쟁점 2014구단55505-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s27] 원문: "원고와 소외 1은 비록 이혼을 하였으나 1세대로 해석하여야 할 것이다"

**미증명** (rule_conflict): 법원은 양도소득세를 면탈하려는 위장이혼이고 이혼 뒤에도 실제 혼인관계를 지속했다는 이유로 원고와 이혼한 소외 1을 1세대로 보아 과세가 적법하다고 했다. 규칙(InHousehold)은 법률상 배우자만 세대에 넣으므로(2016두35083; 이 사건의 상고심이 같은 판단을 한 항소심을 파기하며 세운 법리) 인정사실에 규칙을 적용하면 소외 1의 주택은 세대의 주택 수에 들어가지 않아 양도일 현재 1주택(Single w)이 되고, ¬ OneHouse w는 나오지 않는다. 거주기간(서울 소재 주택의 2년 거주)에 관한 인정사실도 없어 기간 요건으로도 과세 결론을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s30] 원문: "구 소득세법 시행령(2008. 10. 7. 대통령령 제210682호로 개정되기 전의 것) 제167조의3 제1항" -/
  f1 : w.decreeBefore = some 210682
  /-- [s10] 원문: "원고는 2003. 5. 21. 서울 종로구 (주소 2 생략)□동◇◇◇호(이하 ‘이 사건 부동산’이라 한다)를 취득하였다가" -/
  f2 : w.acquired = some 20030521
  /-- [s10] 원문: "2008. 9. 8. 서울특별시에 협의취득으로 양도하였는데" -/
  f3 : w.transfer = some 20080908
  /-- [s10] 원문: "서울 종로구 (주소 2 생략)□동◇◇◇호" -/
  f4 : w.inResArea = true
  /-- [s9] 원문: "원고는 1997. 9. 25. 소외 1과 혼인하였다가 2008. 1. 11. 협의이혼하였다" -/
  f5 : ∀ o, o ∈ w.others → o.owner ≠ .spouse
  /-- [s27] 원문: "소외 1은 2006. 12. 28. ☆☆☆☆☆☆☆ 아파트에 대한 분양권을 취득하였으므로, 비록 위 아파트에 관한 보존등기는 협의이혼 이후인 2008. 5. 7. 마쳤으나" -/
  f6 : ∃ o, o ∈ w.others ∧ o.owner = .outsider ∧ o.kind = .house

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 210682
    acquired := some 20030521
    transfer := some 20080908
    inResArea := true
    others := [{ owner := .outsider }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2014GuDan55505
