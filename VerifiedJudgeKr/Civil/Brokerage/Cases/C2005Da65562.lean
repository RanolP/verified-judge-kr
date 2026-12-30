import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2006-03-10 선고 2005다65562 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2006-03-10_2005다65562.md` (sha256 `1b59222b119a2318…`).
문장 대장: `docs/broker33/ledger/2005다65562.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2005Da65562

namespace I1

/-!
## 쟁점 2005다65562-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s10] 원문: "피고는 부동산중개업법 제19조 제2항에 따라 원고에게 그 손해를 배상할 책임이 있다"

**미증명** (no_facts): 중개를 한 날이 판결문에 없어, 사무소 제공 책임 조항이 생긴 뒤의 행위라는 요건(actDate)을 채울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고 명의로 영업등록이 되어 있던 스피드공인중개사무소" -/
  f1 : w.defendant = some .broker
  /-- [s10] 원문: "피고가 소외인에게 위 사무소를 중개행위의 장소로 제공함" -/
  f2 : w.placeProvided = some true
  /-- [s10] 원문: "소외인에게 위 사무소를 중개행위의 장소로 제공함" -/
  f3 : w.actor = some .outsider
  /-- [s10] 원문: "이 사건 현대아파트 분양권 매수" -/
  f4 : w.object = some .designatedUnit
  /-- [s10] 원문: "이 사건 현대아파트 분양권 매수의 중개" -/
  f5 : w.dealRole = some .intermediary
  /-- [s10] 원문: "이 사건 현대아파트 분양권 매수의 중개" -/
  f6 : w.stage = some .forming
  /-- [s10] 원문: "거래당사자인 원고" -/
  f7 : w.victim = some .party

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고에게 재산상 손해가 발생한" -/
  a1 : w.damage
  /-- [s10] 원문: "위 사무소를 중개행위의 장소로 제공함으로 인하여" -/
  a2 : w.causation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.defendant = some .broker ∧ w.placeProvided = some true ∧ w.actor = some .outsider ∧ LiabilityAct w ∧ w.victim = some .party ∧ w.damage ∧ w.causation := by
  exact ⟨hf.f1, hf.f2, hf.f3, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f4 (by simp [Obj.Covered])) hf.f5 hf.f6), hf.f7, ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    placeProvided := some true
    actor := some .outsider
    object := some .designatedUnit
    dealRole := some .intermediary
    stage := some .forming
    victim := some .party
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2005Da65562
