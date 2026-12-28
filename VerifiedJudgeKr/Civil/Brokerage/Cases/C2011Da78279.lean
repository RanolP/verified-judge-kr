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

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s11] 원문: "피고와 위 원심공동피고 2는 이러한 잘못으로 말미암아 원고가 입은 재산상 손해를 배상할 책임이 있다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "부동산중개업자인 원심공동피고 2가 운영하던 부동산중개사무소의 중개보조원인 피고가" -/
  f1 : w.defendant = some .employee
  /-- [s11] 원문: "피고와 위 원심공동피고 2는 적극적으로 위 분양계약의 중개업무를 수행하였고" -/
  f2 : w.actor = some .employee
  /-- [s11] 원문: "소외 1 회사가 이 사건 아파트에 대한 처분권한을 가지고 있는지 여부" -/
  f3 : w.item = some .rights
  /-- [s11] 원문: "원고가 이 사건 아파트에 관한 분양계약서를 작성하고 분양대금을 지급하는 자리에 동석하였으며" -/
  f4 : w.clientSide = some .acquirer
  /-- [s11] 원문: "처분권한을 가지고 있는지 여부를 제대로 확인하지 아니한 채 위 분양계약을 중개한" -/
  f5 : w.investigated = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이러한 잘못으로 말미암아 원고가 입은 재산상 손해를" -/
  a1 : w.damage
  /-- [s11] 원문: "이러한 잘못으로 말미암아 원고가 입은 재산상 손해를" -/
  a2 : w.causation

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : EmployeeLiable w := by
  exact ⟨hf.f1, hf.f2, Or.inr (Or.inl (Or.inl ⟨by simp [DutyItem, hf.f3], hf.f4, Or.inr (Or.inl hf.f5)⟩)), ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .employee
    actor := some .employee
    damage := True
    causation := True
    item := some .rights
    clientSide := some .acquirer
    investigated := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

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
