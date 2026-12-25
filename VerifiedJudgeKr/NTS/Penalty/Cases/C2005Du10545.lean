import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2007-04-26 선고 2005두10545 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-04-26_2005두10545.md` (sha256 `ffad9853d2a4e0fb…`).
문장 대장: `docs/nts48/ledger/2005두10545.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2005Du10545

namespace I2

/-!
## 쟁점 2005두10545-2 — 보정용

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s16] 원문: "원심의 위 판단은 정당하고"

**미증명** (rule_gap): 다툼: 특별부가세 신고 누락이 단순한 부지·착오에 불과한가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 원심의 "단순한 조세법령의 부지 또는 착오"(s15)는 성격 판단 자체가 결론이다. 이 쟁점의 penalty는 정당한 사유에 관한 것이다. 부당과소신고가산세 세율 부분은 파기되었으므로(s26, s27) 처분 전체의 적법이 아니다. 자기 해석 규칙(NotExcusing .ownInterpretation)은 면제된다고 보아 신고하지 않았다는 사실(s22·s23)은 말할 수 있으나, 견해의 대립이 없었다는 판단 문장이 없다. "부지·오해에 불과"는 결론이라 그 문장으로 삼지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "특별부가세의 과세표준 신고를 누락한 것" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C2005Du10545
