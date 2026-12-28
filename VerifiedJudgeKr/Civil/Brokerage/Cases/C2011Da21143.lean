import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2011-07-14 선고 2011다21143 (손해배상및공제금)

원문: precedent-kr `민사/대법원/대법원_2011-07-14_2011다21143.md` (sha256 `1716644701350a52…`).
문장 대장: `docs/broker33/ledger/2011다21143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Da21143

namespace I1

/-!
## 쟁점 2011다21143-1 — 보정용

법원의 결론: 손해배상책임(공제금 지급책임)이 있다
[s7] 원문: "소외 1과 연대하여 원고들에게 위 손해를 배상할 의무가 있다"

**미증명** (no_facts): 이 법원이 원심의 판단을 수긍했으나, 판결문에는 임대차의 목적물이 무엇인지, 사고가 공제기간 안에 있었는지, 원고들이 중개된 거래의 당사자로서 손해를 입은 경위를 말하는 구절이 없다. 원심의 사실인정은 "판시와 같은 사실"로만 인용되었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고 한국공인중개사협회(이하 ‘피고 협회’라 한다)는 소외 1의 중개행위로 인한 손해배상책임에 대한 공제사업자로서" -/
  f1 : w.defendant = some .association
  /-- [s7] 원문: "자신의 중개업무를 보조하던 소외 2의 사용자로서" -/
  f2 : w.actor = some .employee
  /-- [s10] 원문: "소외 2가 수년에 걸쳐 횡령행위를 하면서" -/
  f3 : w.misappropriated = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.defendant = some .association ∧ w.actor = some .employee ∧ Fault w := by
  exact ⟨hf.f1, hf.f2, Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    actor := some .employee
    misappropriated := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다21143-2 — 보정용

법원의 결론: 과실상계를 한다
[s10] 원문: "원심으로서는 원고들의 위와 같은 잘못이 인정되는 이상 이를 직권으로 참작하였어야 한다"

이 판결이 스스로 세운 법리로 증명함: offset_employer
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "소외 1이나 피고 협회가 원고들의 부주의를 이용하여 고의로 불법행위를 저지른 것으로는 보이지 아니하므로" -/
  f1 : w.defendantIsCulprit = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "원고들의 위와 같은 잘못이 인정되는 이상" -/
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

end VJK.Civil.Brokerage.Cases.C2011Da21143
