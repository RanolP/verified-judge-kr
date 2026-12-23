import VerifiedJudgeKr.Gift.LowHigh.Rules

/-!
# 대법원 1990-03-13 선고 88누2861 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-13_88누2861.md` (sha256 `424fa23ec7bdd7df…`).
문장 대장: `docs/gift35/ledger/88누2861.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.LowHigh.Cases.C88Nu2861

namespace I2

/-!
## 쟁점 88누2861-2 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다(처분이 위법하다)
[s9] 원문: "기록에 비추어 볼 때 원심의 위 인정과 판단은 이를 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: close_friend_burden
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "상속세법 제34조의2" -/
  f1 : w.article = .ita34_2
  /-- [s8] 원문: "② 1985.9.11. 위 회사 상무이사인 소외 2로부터 같은 보통주식 3,000주를 주당 1,000원씩 양수하고도" -/
  f2 : w.dealDate = some 19850911 ∧ w.direction = .lowPurchase ∧ w.price = 1000 ∧ w.qty = 3000
  /-- [s8] 원문: "같은 법 제34조의2 제1항, 같은법시행령 제41조 제1항, 제2항 제6호, 같은법시행규칙 제11조에 의하여 위 소외 2가 특수관계에 있는 원고에게 위 주식을 현저히 저렴한 가액으로 양도한 경우에 해당한다 하여" -/
  f3 : w.grounds = [.direct .acquaintance]
  /-- [s8] 원문: "두사람이 동일직장관계에 있는 사실은 이를 인정할 수 있으나" -/
  f4 : Tie.acquaintance ∈ w.ties
  /-- [s8] 원문: "1985.6.26. 위 회사의 상무로 있던 소외 5가 그 소유하던 위 회사주식 6,437주를 위 소외 4에게 역시 주당 금 1,000원씩 양도한 사실" -/
  f5 : (1000 : Int) ∈ w.comparables

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "친한 사실이 객관적으로 명백하다는데 대하여는 그 이상의 입증이 없다는 이유로" -/
  a1 : ¬ w.closeFriend
  /-- [s8] 원문: "보충적 평가방법에 의할 수밖에 없었다는 점에 관한 입증책임은 과세관청인 피고에게 있다 할 것인데(당원 1987.9.8. 선고 87누439 판결 참조) 이 점에 관하여 아무런 입증이 없는" -/
  a2 : ¬ w.hardToValue

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : GroundsFail w := by
  refine ⟨by simp [hf.f3], ?_⟩
  intro g hg
  simp [hf.f3] at hg
  subst hg
  exact ⟨Or.inr rfl, fun h => ha.a1 h.2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    article := .ita34_2
    dealDate := some 19850911
    price := 1000
    qty := 3000
    grounds := [.direct .acquaintance]
    ties := [.acquaintance]
    comparables := [1000] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.LowHigh.Cases.C88Nu2861
