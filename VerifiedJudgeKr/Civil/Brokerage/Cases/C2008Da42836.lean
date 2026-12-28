import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2008-09-25 선고 2008다42836 (손해배상(기)등)

원문: precedent-kr `민사/대법원/대법원_2008-09-25_2008다42836.md` (sha256 `d2ccb252640ea79d…`).
문장 대장: `docs/broker33/ledger/2008다42836.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2008Da42836

namespace I1

/-!
## 쟁점 2008다42836-1 — 보정용

법원의 결론: 중개업자의 확인·설명의무 등 주의의무 위반이 있다
[s11] 원문: "거기에 주장하는 바와 같은 부동산중개업자의 의무 및 인과관계에 관한 법리오해, 채증법칙 위반 등의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: misinformation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "부동산중개업자인" -/
  f1 : w.defendant = some .broker
  /-- [s11] 원문: "피고 1이 이 사건 임대차계약을 중개함에 있어" -/
  f2 : w.actor = some .broker
  /-- [s11] 원문: "원고에게 그릇된 정보를 제공하여" -/
  f3 : w.wrongInfo = some true
  /-- [s11] 원문: "제대로 확인하지 않은 채" -/
  f4 : w.verified = some false
  /-- [s11] 원문: "이를 믿은 원고로 하여금 임대차계약을 체결하도록 함으로써" -/
  f5 : w.reliedOn = some true

theorem holding (w : World) (hf : Findings w) : MisinformationBreach w := by
  exact ⟨hf.f3, hf.f4, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    actor := some .broker
    wrongInfo := some true
    verified := some false
    reliedOn := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008다42836-2 — 보정용

법원의 결론: 손해배상책임(공제금 지급책임)이 있다
[s11] 원문: "피고들은 원고에게 그 판시와 같은 손해금을 지급할 의무가 있다고 판단하였는바, 원심의 이러한 판단은 앞서 본 법리와 기록에 비추어 정당하고"

**미증명** (no_facts): 순환: 피고들이 상고심에서 인과관계를 다투었는데, 인과관계는 법원의 결론으로만 나온다. 인과관계를 뺀 나머지 요건은 모두 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "부동산중개업자인" -/
  f1 : w.defendant = some .broker
  /-- [s11] 원문: "피고 1이 이 사건 임대차계약을 중개함에 있어" -/
  f2 : w.actor = some .broker
  /-- [s11] 원문: "원고에게 그릇된 정보를 제공하여" -/
  f3 : w.wrongInfo = some true
  /-- [s11] 원문: "제대로 확인하지 않은 채" -/
  f4 : w.verified = some false
  /-- [s11] 원문: "이를 믿은 원고로 하여금 임대차계약을 체결하도록 함으로써" -/
  f5 : w.reliedOn = some true
  /-- [s11] 원문: "원고로 하여금 임대차계약을 체결하도록 함으로써" -/
  f6 : w.victim = some .party
  /-- [s11] 원문: "이 사건 임대차계약을 중개함에 있어 목적부동산에 관한" -/
  f7 : w.object = some .realEstate
  /-- [s11] 원문: "피고 1이 이 사건 임대차계약을 중개함에 있어" -/
  f8 : w.dealRole = some .intermediary
  /-- [s11] 원문: "원고로 하여금 임대차계약을 체결하도록 함으로써" -/
  f9 : w.stage = some .forming

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "그 계약금과 중도금을 출연하는 손해를 입게 하였으므로" -/
  a1 : w.damage

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.defendant = some .broker ∧ Attributed w ∧ LiabilityAct w ∧ Fault w ∧ w.victim = some .party ∧ w.damage := by
  exact ⟨hf.f1, Or.inl hf.f2, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f7 (by simp [Obj.Covered])) hf.f8 hf.f9), Or.inr (Or.inl (Or.inr (Or.inl ⟨hf.f3, hf.f4, hf.f5⟩))), hf.f6, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    actor := some .broker
    wrongInfo := some true
    verified := some false
    reliedOn := some true
    victim := some .party
    damage := True
    object := some .realEstate
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2008Da42836
