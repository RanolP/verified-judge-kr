import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2014-10-10 선고 2014마1284 (가압류취소)

원문: precedent-kr `민사/대법원/대법원_2014-10-10_2014마1284.md` (sha256 `9a9f913081e47fac…`).
원심: 수원지방법원 2014-07-10 선고 2014라904, precedent-kr `민사/하급심/수원지방법원_2014-07-10_2014라904.md` (sha256 `18e4798e6fec371d…`).
문장 대장: `docs/prov288/ledger/2014마1284.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2014Ma1284

namespace I1

/-!
## 쟁점 2014마1284-1 — 보정용

법원의 결론: 신청인이 든 취소사유가 없다
[s9] 원문: "승계참가인은 이 사건 제소명령을 준수하였다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: assignee_suit
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [원심 수원지방법원 2014-07-10 선고 2014라904 · a15] 원문: "신청인들은 피신청인이 이 사건 제소명령에 불응하였다는 이유로 이 사건 가압류취소신청을 하였고"
  상급심에서 파기·배척되지 않음: 대법원은 양수인이 대항요건 없이 제소명령 지위를 승계하는지에 관한 법리만 잘못이라고 했고, 이 사실은 다투어지지 않았다. -/
  f1 : w.ground = some .order
  /-- [원심 수원지방법원 2014-07-10 선고 2014라904 · a25] 원문: "피신청인 승계참가인이 신청외 1을 상대로 이 법원 2013가단103304호로 사해행위취소 및 원상회복청구의 소를 제기하여 2014. 4. 29. 위와 같이 배당받은 금원을 제외한 대부분의 청구에 관하여 원고 승소판결이 내려진 사실"
  상급심에서 파기·배척되지 않음: 대법원은 양수인이 대항요건 없이 제소명령 지위를 승계하는지에 관한 법리만 잘못이라고 했고, 이 사실은 다투어지지 않았다. -/
  f2 : w.suitState = some .live
  /-- [원심 수원지방법원 2014-07-10 선고 2014라904 · a12] 원문: "위 제소명령등본이 2013. 11. 11. 피신청인에게 송달되었다"
  상급심에서 파기·배척되지 않음: 대법원은 양수인이 대항요건 없이 제소명령 지위를 승계하는지에 관한 법리만 잘못이라고 했고, 이 사실은 다투어지지 않았다. -/
  f3 : w.orderServed = some 20131111
  /-- [원심 수원지방법원 2014-07-10 선고 2014라904 · a12] 원문: "이 제소명령이 송달된 날부터 20일 안에"
  상급심에서 파기·배척되지 않음: 대법원은 양수인이 대항요건 없이 제소명령 지위를 승계하는지에 관한 법리만 잘못이라고 했고, 이 사실은 다투어지지 않았다. -/
  f4 : w.orderDays = some 20
  /-- [원심 수원지방법원 2014-07-10 선고 2014라904 · a14] 원문: "피신청인 승계참가인은 2013. 11. 27. 피신청인의 신청외 1에 대한 채권을 양수하였다는 이유로 신청외 1을 상대로 이 법원 2013가단103304호로 사해행위취소 청구소송을 제기하고"
  상급심에서 파기·배척되지 않음: 대법원은 양수인이 대항요건 없이 제소명령 지위를 승계하는지에 관한 법리만 잘못이라고 했고, 이 사실은 다투어지지 않았다. -/
  f5 : w.suitOn = some 20131127
  /-- [원심 수원지방법원 2014-07-10 선고 2014라904 · a14] 원문: "2013. 11. 27. 피신청인의 신청외 1에 대한 채권을 양수하였다는 이유로 신청외 1을 상대로 이 법원 2013가단103304호로 사해행위취소 청구소송을 제기하고 같은 날 이 법원에 그 소장접수증명원을 첨부하여 소제기신고서를 제출하였다"
  상급심에서 파기·배척되지 않음: 대법원은 양수인이 대항요건 없이 제소명령 지위를 승계하는지에 관한 법리만 잘못이라고 했고, 이 사실은 다투어지지 않았다. -/
  f6 : w.proofOn = some 20131127
  /-- [s9] 원문: "피신청인으로부터 이 사건 가압류결정의 청구채권을 양수한 승계참가인은" -/
  f7 : w.suer = some .assignee
  /-- [s9] 원문: "승계참가인이 제소명령에서 정한 기간 내에 신청외인을 상대로 본안의 소를 제기하고 그 소장접수증명서를 첨부한 제소신고서를 제출한 이상" -/
  f8 : w.proofInTime = some true
  /-- [m1] 원문: "민사집행법 제287조" -/
  f9 : w.citedAct = some .execution

theorem holding (w : World) (hf : Findings w) : ¬ CancelGround w := by
  simp only [CancelGround, hf.f1]
  rintro (⟨_, _, _, h | h | h⟩ | ⟨h, _⟩)
  · simp [NoLiveSuit, hf.f2] at h
  · simp only [ProofMissed, hf.f8, hf.f5, hf.f6, PastOrder, hf.f3, hf.f4, Option.some.injEq, exists_eq_left'] at h
    revert h; decide
  · simp [WrongSuer, hf.f7] at h
  · simp [OldOrderRegime, hf.f9] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ground := some .order
    suitState := some .live
    orderServed := some 20131111
    orderDays := some 20
    suitOn := some 20131127
    proofOn := some 20131127
    suer := some .assignee
    proofInTime := some true
    citedAct := some .execution }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2014Ma1284
