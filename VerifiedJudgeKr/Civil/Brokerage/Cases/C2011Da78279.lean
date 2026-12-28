import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-02-09 선고 2011다78279 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2012-02-09_2011다78279.md` (sha256 `115097c6bee0d9fa…`).
문장 대장: `docs/broker33/ledger/2011다78279.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Da78279

namespace I1

/-!
## 쟁점 2011다78279-1 — 보정용

법원의 결론: 손해배상책임(공제금 지급책임)이 있다
[s11] 원문: "피고와 위 원심공동피고 2는 이러한 잘못으로 말미암아 원고가 입은 재산상 손해를 배상할 책임이 있다고 판단하였다"

**미증명** (vocab_gap): 순환: 상고이유가 책임의 발생에 관한 사실인정과 중개행위를 다투므로 과실이 있다는 평가(negligent)를 전제로 받지 않았다. 처분권한이 있는지 제대로 확인하지 않은 채 중개했다는 사실은 있으나, 규칙의 explained는 설명하지 않은 것을, verified는 전달한 정보의 확인을 뜻해 그대로 옮길 값 필드가 없다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "부동산중개업자인 원심공동피고 2가 운영하던 부동산중개사무소의 중개보조원인 피고가" -/
  f1 : w.defendant = some .employee
  /-- [s11] 원문: "피고와 위 원심공동피고 2는 적극적으로 위 분양계약의 중개업무를 수행하였고" -/
  f2 : w.actor = some .employee

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이러한 잘못으로 말미암아 원고가 입은 재산상 손해를" -/
  a1 : w.damage
  /-- [s11] 원문: "이러한 잘못으로 말미암아 원고가 입은 재산상 손해를" -/
  a2 : w.causation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.negligent → EmployeeLiable w := by
  exact fun n => ⟨hf.f1, hf.f2, Or.inr (Or.inr n), ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .employee
    actor := some .employee
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다78279-2 — 보정용

법원의 결론: 과실상계를 한다
[s15] 원문: "원심의 과실상계 사유에 관한 사실인정이나 그 비율판단이 수긍할 수 있는 범위 내로서 형평의 원칙에 비추어 현저히 불합리하다고 볼 수 없으므로"

**미증명** (no_facts): 과실상계의 사유가 된 원고의 부주의가 무엇인지, 피고가 고의로 가담했는지를 말하는 구절이 없다. 비율이 현저히 불합리한지를 보는 규칙도 없다
-/

end I2

end VJK.Civil.Brokerage.Cases.C2011Da78279
