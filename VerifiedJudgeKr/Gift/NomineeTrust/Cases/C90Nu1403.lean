import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1990-10-16 선고 90누1403 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-16_90누1403.md` (sha256 `99fc57ae6d08cce0…`).
문장 대장: `docs/gift45/ledger/90누1403.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C90Nu1403

namespace I1

/-!
## 쟁점 90누1403-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s11] 원문: "이와 같은 경우에는 상속세법 제32조의2의 규정에 의한 증여세를 부과할 수는 없다 하겠으니"

**미증명** (no_facts): 판결문에 원고 명의로 등기한 날이 없고 법률 공포번호 표기도 없어, 조세회피 목적이 없으면 적용하지 않는다는 규칙(NoAvoidance)의 조문 버전 조건(Has w 3474 …, Lacks w 4283 …)을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "원고 명의의 소유권이전등기를 마친 사실" -/
  f3 : w.record = .landRegistry

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "소외 1 등이 부외자금으로 이 사건 부동산을 구입하여 위 금고 앞으로 등기를 할 수 없었기 때문에 원고에게 명의신탁을 하였다고 인정하기에 어렵지 아니하므로" -/
  a1 : w.ownerDiffers
  /-- [s11] 원문: "거기에 조세회피의 목적이 있었다고는 볼 수 없음이 명백하고" -/
  a2 : ¬ w.avoidance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Recorded w ∧ w.ownerDiffers ∧ ¬ w.avoidance := by
  exact ⟨by simp [Recorded, hf.f3], ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    record := .landRegistry
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C90Nu1403
