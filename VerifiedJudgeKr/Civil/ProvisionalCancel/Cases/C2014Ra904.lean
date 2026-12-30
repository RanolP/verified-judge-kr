import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 수원지방법원 2014-07-10 선고 2014라904 (가압류취소)

원문: precedent-kr `민사/하급심/수원지방법원_2014-07-10_2014라904.md` (sha256 `18e4798e6fec371d…`).
문장 대장: `docs/prov288/ledger/2014라904.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2014Ra904

namespace I1

/-!
## 쟁점 2014라904-1 — 검증용(사후 검증)

법원의 결론: 신청인이 든 취소사유가 있다
[s32] 원문: "이 사건 가압류결정은 민사집행법 제287조 제3항에 의하여 취소되어야 한다"

**미증명** (rule_conflict): 규칙은 피보전채권 양수인이 대항요건 없이 낸 소도 제소명령에 따른 소로 보고(assignee_suit), 인정된 날짜로는 소제기와 증명서류 제출이 모두 20일 안이라 취소사유가 없다는 쪽이다. 이 결정은 대항력이 없는 제소신고는 적법하지 않다고 보아 반대로 취소했고, 그 부분은 대법원 2014마1284 결정으로 파기되었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "신청인들은 피신청인이 이 사건 제소명령에 불응하였다는 이유로 이 사건 가압류취소신청을 하였고" -/
  f1 : w.ground = some .order
  /-- [s25] 원문: "피신청인 승계참가인이 신청외 1을 상대로 이 법원 2013가단103304호로 사해행위취소 및 원상회복청구의 소를 제기하여 2014. 4. 29. 위와 같이 배당받은 금원을 제외한 대부분의 청구에 관하여 원고 승소판결이 내려진 사실" -/
  f2 : w.suitState = some .live
  /-- [s12] 원문: "위 제소명령등본이 2013. 11. 11. 피신청인에게 송달되었다" -/
  f3 : w.orderServed = some 20131111
  /-- [s12] 원문: "이 제소명령이 송달된 날부터 20일 안에" -/
  f4 : w.orderDays = some 20
  /-- [s14] 원문: "피신청인 승계참가인은 2013. 11. 27. 피신청인의 신청외 1에 대한 채권을 양수하였다는 이유로 신청외 1을 상대로 이 법원 2013가단103304호로 사해행위취소 청구소송을 제기하고" -/
  f5 : w.suitOn = some 20131127
  /-- [s14] 원문: "2013. 11. 27. 피신청인의 신청외 1에 대한 채권을 양수하였다는 이유로 신청외 1을 상대로 이 법원 2013가단103304호로 사해행위취소 청구소송을 제기하고 같은 날 이 법원에 그 소장접수증명원을 첨부하여 소제기신고서를 제출하였다" -/
  f6 : w.proofOn = some 20131127
  /-- [s31] 원문: "피신청인 승계참가인과 사이에 이 사건 가압류결정의 청구채권 50,000,000원을 양도하는 계약을 체결하고" -/
  f7 : w.suer = some .assignee

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ NoLiveSuit w ∧ ¬ WrongSuer w ∧ ¬ PastOrder w 20131127 := by
  refine ⟨by simp [NoLiveSuit, hf.f2], by simp [WrongSuer, hf.f7], ?_⟩
  simp only [PastOrder, hf.f3, hf.f4]; decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    suitState := some .live
    orderServed := some 20131111
    orderDays := some 20
    suitOn := some 20131127
    proofOn := some 20131127
    suer := some .assignee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014라904-2 — 검증용(사후 검증)

법원의 결론: 신청할 자격이 없다
[s18] 원문: "위 신청인의 가압류취소 신청은 부적법하다"

**미증명** (rule_gap): 신청인 1이 스스로 제소명령을 신청하지 않았다는 이유로 각하했다. 규칙의 신청인 적격은 제소명령을 신청한 사람인지를 보지 않으며, 대위 신청이라는 사실만 넣으면 오히려 자격이 있다고 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "신청인들은 피신청인이 이 사건 제소명령에 불응하였다는 이유로 이 사건 가압류취소신청을 하였고" -/
  f1 : w.ground = some .order
  /-- [s15] 원문: "이 사건 가압류취소신청을 하였고" -/
  f2 : w.remedy = some .cancel
  /-- [s15] 원문: "신청인들이 신청외 1을 대위하여 가압류취소신청을 구할" -/
  f3 : w.applicant = some .subrogee

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    remedy := some .cancel
    applicant := some .subrogee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2014라904-3 — 검증용(사후 검증)

법원의 결론: 취소를 구할 이익이 있다
[s24] 원문: "신청인 2로서는 여전히 이 사건 가압류결정의 취소를 구할 이익이 있다고 할 것이다"

**미증명** (no_facts): 규칙은 이 단계의 취소신청에 다른 특별한 사정(otherMoot)이 없으면 이익이 있다고 보는데, 그런 사정이 없다고 인정한 구절이 판결문에 없다. 침묵에서 끌어내지 않고 미증명으로 두었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "강제경매절차가 개시되었고, 그 절차에 따라 제3자에게 매각이 이루어져 이 사건 가압류결정에 따른 가압류등기가 말소되기는 하였으나, 그 강제집행의 배당절차에서 피신청인 승계참가인이 피신청인의 채권양수인으로서 이 사건 가압류결정에 기하여 7,427,096원을 배당받는 내용으로 배당표가 작성된 사실" -/
  f1 : w.stage = some .erasedBySale

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.otherMoot → ¬ NoInterest w := by
  intro h
  simpa [NoInterest, hf.f1] using h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    stage := some .erasedBySale }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2014라904-4 — 검증용(사후 검증)

법원의 결론: 신청할 자격이 있다
[s25] 원문: "신청인 2는 신청외 1을 대위하여 이 사건 가압류취소신청을 할 보전의 필요성이 있다"

**미증명** (rule_gap): 다툰 것은 채무자의 무자력(채권자대위의 보전의 필요성)인데 규칙에 그 요건이 없다. 규칙으로는 대위 신청이라는 사실만으로 자격이 나오지만 다툰 점을 증명한 것이 아니어서 증명으로 세지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "신청인들은 피신청인이 이 사건 제소명령에 불응하였다는 이유로 이 사건 가압류취소신청을 하였고" -/
  f1 : w.ground = some .order
  /-- [s15] 원문: "이 사건 가압류취소신청을 하였고" -/
  f2 : w.remedy = some .cancel
  /-- [s15] 원문: "신청인들이 신청외 1을 대위하여 가압류취소신청을 구할" -/
  f3 : w.applicant = some .subrogee

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    remedy := some .cancel
    applicant := some .subrogee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.ProvisionalCancel.Cases.C2014Ra904
