import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1993-05-11 선고 92다55350 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1993-05-11_92다55350.md` (sha256 `e66f7da3a3d7455f…`).
문장 대장: `docs/broker33/ledger/92다55350.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C92Da55350

namespace I1

/-!
## 쟁점 92다55350-1 — hold-out(사후 검증)

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s40] 원문: "확인의무를 태만하였다는 원심의 설시이유는 수긍이 간다"

**미증명** (vocab_gap): 위반의 내용이 진정한 권리자인지 조사·확인하지 않은 것인데, 규칙은 설명하지 않은 것(explained)이나 그릇된 정보를 전달한 것(wrongInfo)만 담고 있다. 판결문에는 설명 여부나 정보 전달을 말하는 구절이 없다. negligent와 otherBreach는 결론 자체라서 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "매도할 권한을 가진 진정한 권리자로서 그 등기권리증을 소지하고 있는지의 여부 등에 대한 확인을 제대로 하지 아니함으로써" -/
  f1 : w.item = some .rights
  /-- [s38] 원문: "매수의뢰인인 원고들" -/
  f2 : w.clientSide = some .acquirer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DutyItem w ∧ w.clientSide = some .acquirer := by
  exact ⟨by simp [DutyItem, hf.f1], hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .rights
    clientSide := some .acquirer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92다55350-2 — hold-out(사후 검증)

법원의 결론: 과실상계를 한다
[s44] 원문: "원고의 과실비율에 대한 원심의 사실인정이나 판단도 수긍이 된다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "행세하는 것을 모르고" -/
  f1 : w.defendantIsCulprit = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s44] 원문: "원고의 과실비율에 대한 원심의 사실인정이나 판단도 수긍이 된다" -/
  a1 : w.victimCareless

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Offset w := by
  exact ⟨ha.a1, hf.f1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendantIsCulprit := some false
    victimCareless := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 92다55350-3 — hold-out(사후 검증)

법원의 결론: 과실상계를 하지 않는다
[s48] 원문: "원고가 채권확보를 스스로 포기한 것이라거나 이로 인하여 손해가 확대된 것이라고 할 수 없고"

**미증명** (rule_gap): 편취한 쪽의 일부 변제 제의를 거절한 것이 손해를 확대한 과실이나 면책 사유가 되는지를 정하는 규칙이 없다. victimCareless를 부정하는 전제를 받으면 순환이다.
-/

end I3

end VJK.Civil.Brokerage.Cases.C92Da55350
