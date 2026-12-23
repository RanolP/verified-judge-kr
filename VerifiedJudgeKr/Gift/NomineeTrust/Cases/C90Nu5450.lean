import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-11-13 선고 90누5450 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-11-13_90누5450.md` (sha256 `418ecd5f5d532ca5…`).
문장 대장: `docs/gift45/ledger/90누5450.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu5450

namespace I1

/-!
## 쟁점 90누5450-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s8] 원문: "증여로 볼 수 없다고 판단하고 있는바, 기록에 의하여 살펴보면, 원심의 위와 같은 사실인정과 판단은 정당하고"

**미증명** (no_facts): 법원의 결론은 증여세 회피 목적이 없어 증여로 볼 수 없다는 것이다(Excepted w, 1990. 12. 31. 개정 전 법리). 규칙의 NoAvoidance는 적용 법률이 제3474호 이후·제4283호 전이라는 것(Has w 3474, Lacks w 4283)을 요구하는데, 판결문에는 상속세법의 공포번호 표기도 원고들 앞으로 소유권이전등기를 한 날도 없다. 선고일로 미루어 짐작할 수 없으므로 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "농지인 위 각 부동산" -/
  f3 : w.asset = .land
  /-- [s8] 원문: "원고들 앞으로 각 소유권이전등기를 경료하는 한편" -/
  f4 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고들 개인에게 명의신탁하여 원고들 앞으로 각 소유권이전등기를 경료" -/
  a1 : w.ownerDiffers
  /-- [s8] 원문: "증여세를 회피할 목적으로 한 것이라고 할 수 없으므로" -/
  a2 : ¬ w.giftTaxAvoidance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers ∧ (¬ w.giftTaxAvoidance ∨ ¬ w.avoidance) := by
  refine ⟨?_, ha.a1, Or.inl ha.a2⟩
  simp [Recorded, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    asset := .land
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu5450
