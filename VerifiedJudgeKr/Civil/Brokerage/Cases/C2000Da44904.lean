import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2002-08-27 선고 2000다44904 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2002-08-27_2000다44904.md` (sha256 `25de4a225cc5b9c7…`).
문장 대장: `docs/broker33/ledger/2000다44904.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2000Da44904

namespace I1

/-!
## 쟁점 2000다44904-1 — 보정용

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s9] 원문: "원심의 위와 같은 판단에 중개인의 의무에 관한 법리오해의 위법이 있다고 할 수도 없다"

**미증명** (rule_gap): 다투어진 점은 계약 체결 뒤 잔금 지급일에 권리관계를 다시 확인할 의무가 있는지다. 법원은 의뢰인의 확인 요청에 따라 계약서를 다시 작성한 사정에서 의무를 끌어냈는데, 규칙은 시점을 묻지 않아 그 다툼이 드러나지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "계약체결 후에 근저당권이 새로이 설정된 사실" -/
  f1 : w.item = some .rights
  /-- [s8] 원문: "원고가 부동산중개업자인 피고의 중개로 소외인으로부터 이 사건 아파트를 보증금 5,200만 원에 임차하기로 하는" -/
  f2 : w.clientSide = some .acquirer
  /-- [s8] 원문: "이러한 조치를 취하지 않은 채 소외인의 말만 듣고 계약체결 후에 근저당권이 새로이 설정된 사실을 알지 못하고 원고로 하여금 그대로 잔금을 지급하게 하여" -/
  f3 : w.investigated = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .rights
    clientSide := some .acquirer
    investigated := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000다44904-2 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s8] 원문: "손해를 입게 한 과실이 있다고 판단하여 원고의 이 사건 손해배상청구를 일부 인용하였다"

**미증명** (no_facts): 계약 체결 뒤의 행위인데, 이행의 주선이 예정되어 있었다거나 계약서 재작성이 사회통념상 중개행위라는 판단을 직접 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "계약체결 후에 근저당권이 새로이 설정된 사실" -/
  f1 : w.item = some .rights
  /-- [s8] 원문: "원고가 부동산중개업자인 피고의 중개로 소외인으로부터 이 사건 아파트를 보증금 5,200만 원에 임차하기로 하는" -/
  f2 : w.clientSide = some .acquirer
  /-- [s8] 원문: "이러한 조치를 취하지 않은 채 소외인의 말만 듣고 계약체결 후에 근저당권이 새로이 설정된 사실을 알지 못하고 원고로 하여금 그대로 잔금을 지급하게 하여" -/
  f3 : w.investigated = some false
  /-- [s8] 원문: "부동산중개업자인 피고" -/
  f4 : w.defendant = some .broker
  /-- [s8] 원문: "중개인인 피고로서는 잔금지급일에 계약서를 재작성함에 있어" -/
  f5 : w.actor = some .broker
  /-- [s8] 원문: "원고가 부동산중개업자인 피고의 중개로 소외인으로부터 이 사건 아파트를 보증금 5,200만 원에 임차하기로 하는" -/
  f6 : w.victim = some .party
  /-- [s8] 원문: "잔금지급일에 원고가 계약서 분실을 이유로 피고에게 계약서 재작성을 요구하여 피고가 계약서를 재작성함에 있어" -/
  f7 : w.stage = some .performance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "임차보증금을 회수하지 못하는 손해를 입게 된" -/
  a1 : w.damage
  /-- [s8] 원문: "원고로 하여금 그대로 잔금을 지급하게 하여 손해를 입게 한" -/
  a2 : w.causation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.defendant = some .broker ∧ Attributed w ∧ Fault w ∧ w.victim = some .party ∧ w.damage ∧ w.causation := by
  exact ⟨hf.f4, Or.inl hf.f5, Or.inr (Or.inl (Or.inl ⟨by simp only [DutyItem, hf.f1], hf.f2, Or.inr (Or.inl hf.f3)⟩)), hf.f6, ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some .rights
    clientSide := some .acquirer
    investigated := some false
    defendant := some .broker
    actor := some .broker
    victim := some .party
    stage := some .performance
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2000Da44904
