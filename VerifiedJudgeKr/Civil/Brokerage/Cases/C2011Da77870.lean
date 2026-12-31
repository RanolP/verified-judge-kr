import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2012-02-23 선고 2011다77870 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2012-02-23_2011다77870.md` (sha256 `332937a2c330124e…`).
원심: 서울고등법원 2011-08-25 선고 2010나123181, precedent-kr `민사/하급심/서울고등법원_2011-08-25_2010나123181.md` (sha256 `511014ccf2330d0f…`).
문장 대장: `docs/broker33/ledger/2011다77870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2011Da77870

namespace I1

/-!
## 쟁점 2011다77870-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s12] 원문: "피고 1의 공동불법행위책임에 관한 판단을 그르치는 등의 위법이 없다"

**미증명** (no_facts): 순환: 주의의무 위반이 상고이유로 다투어졌는데, 판결문은 확인·설명의무를 제대로 이행하지 않았다는 결론만 적고 무엇을 설명하지 않았는지의 사실을 적지 않는다. 과실만 있으면 중개보조원 자신이 책임을 진다는 점은 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "중개보조원인 피고 1은" -/
  f1 : w.defendant = some .employee
  /-- [s11] 원문: "중개보조원인 피고 1은 실질적으로 이 사건 2005. 7. 7.자 분양계약의 중개행위를 하였다고 봄이 상당하므로" -/
  f2 : w.actor = some .employee
  /-- [s11] 원문: "권리관계에 대한 확인·설명의무" -/
  f3 : w.item = some .rights

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고 1이 입은 손해" -/
  a1 : w.damage
  /-- [s11] 원문: "주의의무 위반으로 인하여 원고 1이 입은 손해" -/
  a2 : w.causation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Fault w → EmployeeLiable w := by
  intro h
  exact ⟨hf.f1, hf.f2, h, ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .employee
    actor := some .employee
    item := some .rights
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2011다77870-2 — 보정용

법원의 결론: 중개행위에 해당한다(책임의 다른 요건은 따로 본다)
[s16] 원문: "같은 취지의 원심판단은 정당하고, 거기에 상고이유에서 주장하는 바와 같은 중개대상물에 관한 법리오해의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: future_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 2005. 7. 7.자 분양계약의 중개행위를 하였다" -/
  f1 : w.dealRole = some .intermediary
  /-- [s11] 원문: "분양계약의 중개행위를 하였다" -/
  f2 : w.stage = some .forming
  /-- [s11] 원문: "2005. 7. 7.자 분양계약" -/
  f3 : w.actDate = some 20050707
  /-- [원심 서울고등법원 2011-08-25 선고 2010나123181 · a110] 원문: "이미 동, 호수가 특정되어 분양계약이 체결된 것"
  상급심이 수긍함: [s16] "같은 취지의 원심판단은 정당하고" -/
  f4 : w.object = some .designatedUnit

theorem holding (w : World) (hf : Findings w) : BrokerageAct w := by
  exact brokerageAct_of_forming w (objectOk_of w hf.f4 (by simp [Obj.Covered])) hf.f1 hf.f2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .intermediary
    stage := some .forming
    actDate := some 20050707
    object := some .designatedUnit }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2011다77870-3 — 보정용

법원의 결론: 협회의 지급 거절 사유(무효·취소·시효)가 받아들여지지 않는다
[s21] 원문: "공제금청구권의 소멸시효 기산점에 관한 법리를 오해하는 등의 위법이 없다"

**미증명** (no_facts): 기산점을 소유권이전등기소송의 패소판결이 확정된 때로 보았으나 그 날짜, 사고 발생일, 공제금을 청구한 날이 판결문에 없어 시효 기간을 계산할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "공제사업자인 피고 협회를 상대로 공제금의 지급을 구하는 이 사건" -/
  f1 : w.defendant = some .association

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Brokerage.Cases.C2011Da77870
