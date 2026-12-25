import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1983-04-26 선고 83누4 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-04-26_83누4.md` (sha256 `a9354a1afe24d05a…`).
문장 대장: `docs/cit19/ledger/83누4.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C83Nu4

namespace I1

/-!
## 쟁점 83누4-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s12] 원문: "각 시, 도교육청이나 학교에 위 금원을 무상으로 증여한 것이라고는 볼 수 없으니"

**미증명** (other): '원고 자신의 경비이고 지급 사무만 위임했다'는 말은 이 사건에 적용한 판단이며 일반 법리가 아니다. 목표(기부금이 아니다)는 그 말을 그대로 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "경비로서 소론 7,736,250원을 해당지구 교육청이나 학교측에 맡겨 지급케 하였다" -/
  f1 : w.ownEventCost = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.ownEventCost = true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownEventCost := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 83누4-2 — hold-out(사후 검증)

법원의 결론: 손금에 산입하지 않는다
[s17] 원문: "원심이 이를 원고의 수익사업인 고전과 양서의 출판·판매를 위하여 도서의 구매충동을 유발시키고자 사용된 광고선전비 내지 영업비용에 해당하지 않는다고 판단한 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "원고가 고유목적사업의 일환인 자유교양대회, 자유교양세미나 및 자유교양 지방예선대회를 주최하는데에 따른 경시출제, 감독 및 채점비와 대회장사용료 등 경비로 지급한 금원인 사실" -/
  f1 : w.purposeBusinessCost = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "광고선전비 내지 영업비용에 해당하지 않는다고 판단한 조치는 정당하고" -/
  a1 : ¬ w.revenueBusinessCost

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotDeductible w := by
  exact .purposeCost hf.f1 ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    purposeBusinessCost := true
    revenueBusinessCost := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C83Nu4
