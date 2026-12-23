import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2001-09-28 선고 2000두10465 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-09-28_2000두10465.md` (sha256 `f35456342a43b52e…`).
문장 대장: `docs/pit_onehouse/ledger/2000두10465.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2000Du10465

namespace I1

/-!
## 쟁점 2000두10465-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s15] 원문: "이 사건 부동산이 그 양도시기에 고급주택에 해당되는 이상 취득시기에 고급주택에 해당되지 아니하였는지 여부를 막론하고 고급주택으로 보아 양도소득세를 부과한 피고의 부과처분이 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 부동산의 양도일, 양도가액, 면적, 과세시가표준액, 단독주택·아파트 여부를 인정한 문장이 없다. '양도시기에 고급주택에 해당되는 이상'이라는 구절은 결론(Luxury) 자체여서 전제로 받을 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1998. 12. 28. 법률 제5580호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 5580
  /-- [m1] 원문: "구 소득세법시행령(1996. 12. 31. 대통령령 제15191호로 개정되기 전의 것) 제156조" -/
  f2 : w.decreeBefore = some 15191
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LawOff w 6781 20030101 := by
  simp [LawOff, hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5580
    decreeBefore := some 15191 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000두10465-2 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s18] 원문: "이 사건 부동산이 그 양도 당시의 법령에 의하여 고급주택에 해당되는 이상 원고가 주장하는 바와 같이 구 소득세법시행령 제156조의 개정으로 인하여 고급주택 해당규모를 초과하게 되는 면적 부분에 한하여 분리하여 양도소득세의 부과대상이 되는 것으로 보아야 할 아무런 근거가 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 이 사건 부동산의 양도일, 양도가액, 면적, 과세시가표준액, 단독주택·아파트 여부를 인정한 문장이 없다. '양도 당시의 법령에 의하여 고급주택에 해당되는 이상'이라는 구절은 결론(Luxury) 자체여서 전제로 받을 수 없다. 기준 초과 면적만 떼어 과세할 수 없다는 판단은 Luxury가 주택 전체에 관한 술어라는 점으로만 반영된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1998. 12. 28. 법률 제5580호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 5580
  /-- [m1] 원문: "구 소득세법시행령(1996. 12. 31. 대통령령 제15191호로 개정되기 전의 것) 제156조" -/
  f2 : w.decreeBefore = some 15191
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LawOff w 6781 20030101 := by
  simp [LawOff, hf.f1, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5580
    decreeBefore := some 15191 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C2000Du10465
