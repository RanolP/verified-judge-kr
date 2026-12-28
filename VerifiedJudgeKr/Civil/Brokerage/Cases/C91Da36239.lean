import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1992-02-11 선고 91다36239 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_1992-02-11_91다36239.md` (sha256 `a8d36f1d886a4bbc…`).
문장 대장: `docs/broker33/ledger/91다36239.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C91Da36239

namespace I1

/-!
## 쟁점 91다36239-1 — hold-out(사후 검증)

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s9] 원문: "피고는 위 중개행위를 함에 있어서 위와 같은 과실로 인하여 원고에게 발생한 손해를 배상할 책임이 있고"

**미증명** (no_facts): 순환: 다투어진 점이 피고의 과실이라 과실 판단을 전제로 받을 수 없다. 인정된 사실은 사칭자가 제시한 주민등록표등본을 보고 소유자로 믿고 알선했다는 것이고, 진정한 권리자인지를 조사·확인하지 않았다거나 설명하지 않았다는 사실 구절은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "과수원 1,620평" -/
  f1 : w.object = some .land
  /-- [s9] 원문: "소외 2의 의뢰에 의하여 원고에게 매매를 알선함에 있어서" -/
  f2 : w.dealRole = some .intermediary
  /-- [s9] 원문: "피고의 위 알선에 따라" -/
  f3 : w.stage = some .forming
  /-- [s9] 원문: "소외 2가 위 과수원의 진정한 권리자인지의 여부" -/
  f4 : w.item = some .rights
  /-- [s9] 원문: "위 과수원을 매수하려고 하는 원고" -/
  f5 : w.clientSide = some .acquirer
  /-- [s9] 원문: "매수하기로 하는 매매계약을 체결한 사실, 원고는" -/
  f6 : w.victim = some .party

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고에게 발생한 손해" -/
  a1 : w.damage

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LiabilityAct w ∧ DutyItem w ∧ w.clientSide = some .acquirer := by
  refine ⟨Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3), ?_, hf.f5⟩
  simp only [DutyItem, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .land
    dealRole := some .intermediary
    stage := some .forming
    item := some .rights
    clientSide := some .acquirer
    victim := some .party
    damage := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C91Da36239
