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

이 판결이 스스로 세운 법리로 증명함: own_event
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "원고 자신이 주최한 자유교양대회의 경비로서 지급된 것" -/
  f1 : w.ownEventCost = true

theorem holding (w : World) (hf : Findings w) : NotGift w := by
  exact hf.f1

#assert_no_extra_axioms holding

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

theorem holding (w : World) (hf : Findings w) : NotDeductible w := by
  exact .purposeCost hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    purposeBusinessCost := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Deduction.Cases.C83Nu4
