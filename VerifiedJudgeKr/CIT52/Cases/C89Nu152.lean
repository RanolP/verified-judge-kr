import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1990-02-13 선고 89누152 (갑종근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-02-13_89누152.md` (sha256 `a264c6f2f9f0bf63…`).
문장 대장: `docs/cit52/ledger/89누152.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C89Nu152

namespace I2__3_

/-!
## 쟁점 89누152-2-(3) — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s15] 원문: "그 행위계산이 경제적인 합리성이 없이 조세의 부담을 부당히 감소시키는 경우에 해당한다고 볼 수는 없는 것으로서"

**미증명** (no_facts): 인정된 행위는 대여금 채권을 같은 금액의 차용금채무 변제 방편으로 양도한 것(자산 양도)이라 유형은 저가 양도(Below)로 가려지는데, 양도한 채권의 시가를 정할 사실(비교가격·감정 등)이 없어 저가가 아님을 끌어낼 수 없다. 법원의 판단 구절은 '이익을 분여한 것이 아니다'와 결론 자체('경제적 합리성 없이 조세부담을 부당히 감소시키는 경우가 아니다')뿐이고, 뒤의 것은 결론과 한 덩어리라 경제적 합리성 판단만 따로 떼어 전제로 받지 않았다. 특수관계는 '있다 하더라도'라는 가정 구절이라 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s15] 원문: "대여금 채권을 위 소외 1에게 양도하기로 위 소외 1, 소외 4 등과 사이에 3면계약을 체결하고" -/
  f3 : w.form = .transfer
  /-- [s15] 원문: "소외 1에 대한 차용금채무 207,872,949원을 변제하는 방편으로" -/
  f4 : w.price = 207872949

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "소외 회사의 위와 같은 행위가 위 소외 4 등 에게 이익을 분여한 것으로 된다거나 기타 그 행위계산이 경제적인 합리성이 없이 조세의 부담을 부당히 감소시키는 경우에 해당한다고 볼 수는 없는 것" -/
  a1 : ¬ w.benefitConferred

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .transfer
    price := 207872949 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2__3_

end VJK.CIT52.Cases.C89Nu152
