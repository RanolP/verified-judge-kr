import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1994-05-24 선고 93누24230 (토지수용재결처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_1994-05-24_93누24230.md` (sha256 `9934af99fe4a3d77…`).
문장 대장: `docs/plan48/ledger/93누24230.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C93Nu24230

namespace I1

/-!
## 쟁점 93누24230-1 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 당연무효는 아니다
[s15] 원문: "도시계획사업 실시계획변경인가를 무효로 할만한 사유라고는 보여지지 아니하므로"

**미증명** (rule_gap): 순환: 변경인가가 당연무효인지를 다투었고 법원은 무효로 할 사유가 아니라고만 했다. ¬ planGrave나 ¬ planClear를 받으면 순환이다. 흠이 중대하지 않은지 명백하지 않은지를 가르는 사실도, 시설결정이 당연무효가 아니라는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "도시계획법(1991.12.14. 법률 제4427호로 개정되기 전의 것, 이하 같다)" -/
  f1 : w.law = some .old
  /-- [s10] 원문: "군수에 의하여 시행되는 도시계획사업" -/
  f2 : w.selfExecuting = some true
  /-- [s20] 원문: "그 후의 실시계획변경인가가" -/
  f3 : w.planApproved = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    selfExecuting := some true
    planApproved := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 93누24230-2 — 검증용(사후 검증)

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s20] 원문: "이 변경인가된 사업시행기간 내에 신청하여 한 이 사건 수용재결은 유효하다고 판단한 원심의 설시이유를 수긍할 수 있고"

**미증명** (rule_gap): 순환: 기간이 끝난 뒤의 변경인가가 새 인가의 요건을 갖췄는지가 다툰 점이라 reapprovalMeets를 전제로 받지 않았다. 재결신청일과 변경된 기간의 날짜도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "도시계획법(1991.12.14. 법률 제4427호로 개정되기 전의 것, 이하 같다)" -/
  f1 : w.law = some .old
  /-- [s10] 원문: "군수에 의하여 시행되는 도시계획사업" -/
  f2 : w.selfExecuting = some true
  /-- [s20] 원문: "그 후의 실시계획변경인가가" -/
  f3 : w.planApproved = some true
  /-- [s20] 원문: "그 인가고시에서" -/
  f4 : w.planNoticed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Implementer w ∧ PlanInPlace w := by
  exact ⟨Or.inl hf.f2, Or.inl hf.f3, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    selfExecuting := some true
    planApproved := some true
    planNoticed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 93누24230-3 — 검증용(사후 검증)

법원의 결론: 시행기간 안에 재결신청이 없어 당초 실시계획 인가가 실효했다
[s20] 원문: "그 실시계획인가는 실효되었다고 할 것이나"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "당초의 도시계획사업 실시계획인가상의 사업시행기간 내에 수용신청을 하지 아니하였으므로" -/
  f1 : w.appliedInPeriod = some false

theorem holding (w : World) (hf : Findings w) : PlanExpired w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    appliedInPeriod := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Admin.UrbanPlan.Cases.C93Nu24230
