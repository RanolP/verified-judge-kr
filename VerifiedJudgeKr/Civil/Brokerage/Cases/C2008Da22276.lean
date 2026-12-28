import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2008-06-12 선고 2008다22276 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2008-06-12_2008다22276.md` (sha256 `9902c59b294384bd…`).
문장 대장: `docs/broker33/ledger/2008다22276.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2008Da22276

namespace I1

/-!
## 쟁점 2008다22276-1 — 보정용

법원의 결론: 과실상계를 한다
[s26] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 따른 것으로서 정당하고"

**미증명** (no_facts): 피고가 협회라는 것이 당사자 표시에만 있어 인정사실로 받을 수 없다. 그 점을 조건으로 남기면 결론이 나온다. 과실의 존부는 상고이유 제2점에서 따로 다투어졌고, 이 쟁점은 과실상계가 허용되는지다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "소외 2가 아니라 그를 중개보조원으로 고용한" -/
  f1 : w.memberIsCulprit = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "원고 1에게도 그 판시와 같은 과실이 있고 그 과실이 손해발생의 한 원인이 되었다" -/
  a1 : w.victimCareless

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.defendant = some .association → Offset w := by
  exact fun d => offset_of_innocent_member w ha.a1 d hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    memberIsCulprit := some false
    victimCareless := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2008다22276-2 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임)이 없다. 민법상 책임은 따로 본다
[s43] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: principal_not_broker
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "직접 거래의 당사자로서" -/
  f1 : w.dealRole = some .principal
  /-- [s37] 원문: "원고 2에게 매도하였고, 비록 매매계약서" -/
  f2 : w.auctionAid = some false

theorem holding (w : World) (hf : Findings w) : ¬ PoolLiable w := by
  apply not_poolLiable_of_act
  rintro (h | h)
  · exact not_brokerageAct_of_principal w hf.f1 h
  · rw [hf.f2] at h; cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .principal
    auctionAid := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2008Da22276
