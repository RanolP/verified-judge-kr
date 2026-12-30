import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1999-05-14 선고 98다30667 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1999-05-14_98다30667.md` (sha256 `991f9723147639c5…`).
문장 대장: `docs/broker33/ledger/98다30667.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C98Da30667

namespace I1

/-!
## 쟁점 98다30667-1 — hold-out(사후 검증)

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s9] 원문: "피고가 저지른 위와 같은 과실에 기인한 것이라고 판단하여 원고의 이 사건 청구 일부를 인용한 조치는 수긍이 가고"

**미증명** (no_facts): 전달한 피담보채무액(1,200만 원 정도)이 실제와 달랐다고 인정한 구절이 없다. 그릇된 정보라는 말은 일반 법리 문장에만 있어 그릇된 정보의 전달이라는 요건을 사실로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 원고와 소외인 사이의 원심 판시 임대차계약을 중개함에 있어" -/
  f1 : w.dealRole = some .intermediary
  /-- [s9] 원문: "임대차계약을 중개함에 있어" -/
  f2 : w.stage = some .forming
  /-- [s9] 원문: "이를 제대로 확인하지 아니한 채 원고에게 그와 같이 설명하면서" -/
  f3 : w.verified = some false
  /-- [s9] 원문: "원고가 이를 믿고 소외인과 원심 판시 임대차계약을 체결하여" -/
  f4 : w.reliedOn = some true
  /-- [s9] 원문: "소외인과 원심 판시 임대차계약을 체결하여 그 판시와 같은 손해를 입은 사실" -/
  f5 : w.victim = some .party
  /-- [s9] 원문: "이 사건 임대차계약을 중개함에 있어서 피고가 저지른" -/
  f6 : w.actor = some .broker
  /-- [s9] 원문: "중개대상물인 이 사건 부동산에" -/
  f7 : w.object = some .realEstate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "그 판시와 같은 손해를 입은 사실을 인정" -/
  a1 : w.damage

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Attributed w ∧ LiabilityAct w ∧ w.verified = some false ∧ w.reliedOn = some true ∧ w.victim = some .party ∧ w.damage := by
  exact ⟨Or.inl hf.f6, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f7 (by simp [Obj.Covered])) hf.f1 hf.f2), hf.f3, hf.f4, hf.f5, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dealRole := some .intermediary
    stage := some .forming
    verified := some false
    reliedOn := some true
    victim := some .party
    actor := some .broker
    damage := True
    object := some .realEstate }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C98Da30667
