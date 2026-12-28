import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 서울가법 1994-07-15 선고 93드89828 (친생부인)

원문: precedent-kr `가사/하급심/서울가법_1994-07-15_93드89828.md` (sha256 `df6dd7c39a6e44aa…`).
문장 대장: `docs/parent847/ledger/93드89828.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C93Deu89828

namespace I1

/-!
## 쟁점 93드89828-1 — hold-out(사후 검증)

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s16] 원문: "원고는 친생부인의 소에 의하지 않고도 친생자관계가 사실과 다르게 기재된 호적부의 정정을 위하여 친생자관계부존재확인을 구할 이익이 있어"

**미증명** (rule_gap): 법원은 남편에게 생식능력이 없고 혈액형이 배치된다는 이유로 친생추정이 배제된다고 했다(s16). 규칙은 동거의 결여만 배제 사유로 담고 있고, 혈연관계가 없다는 것만으로는 추정이 배제되지 않는다는 2016므2510의 법리를 따른다. 포태할 무렵의 별거를 인정한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "친생자관계부존재확인을 구할 이익이 있어 원고의 이 사건 청구는 이유 있다" -/
  f1 : w.suit = some .nonParentage
  /-- [s8] 원문: "소외 1은 1972.10.25. 혼인신고를 한 법률상의 부부이었는데" -/
  f2 : w.plaintiff = some .husband ∧ w.marriedOn = some 19721025
  /-- [s9] 원문: "소외 1은 타인과 관계를 맺어 피고를 포태하였고, 1982.6.20. 서울 수색역 앞에 있는 양생의원에서 피고를 출산하여" -/
  f3 : w.bornByWife = true ∧ w.childBorn = some 19820620
  /-- [s14] 원문: "소외 1의 혼인중에" -/
  f4 : w.marriedAtBirth = true
  /-- [s11] 원문: "친부확인검사결과 원고는 혈액형 및 조직적합성항원 검사상으로 배치되어 피고의 친부가 아니라는 결론을 얻은 사실" -/
  f5 : w.geneticallyUnrelated = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ConceivedInMarriage w := by
  exact Or.inr ⟨hf.f3.1, 19721025, 19820620, hf.f2.2, hf.f3.2, by decide, Or.inl hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    plaintiff := some .husband
    marriedOn := some 19721025
    bornByWife := true
    childBorn := some 19820620
    marriedAtBirth := true
    geneticallyUnrelated := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C93Deu89828
