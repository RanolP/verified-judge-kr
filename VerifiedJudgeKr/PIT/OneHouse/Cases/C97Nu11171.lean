import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-10-10 선고 97누11171 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-10-10_97누11171.md` (sha256 `4659609f9d5eb7a5…`).
문장 대장: `docs/pit_onehouse/ledger/97누11171.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu11171

namespace I1

/-!
## 쟁점 97누11171-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "이 사건 대지 중 신주택의 전체 면적에서 원고나 그 가족의 거주 면적을 제외한 나머지 부분의 면적이 차지하는 비율에 상응하는 부분은 위 시행령 규정 등이 정하는 바에 따라 양도소득세 과세대상에 해당한다고 할 것인바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 14467
  /-- [s10] 원문: "원고는 1978. 11. 9. 서울 구로구 (주소 1 생략) 대 165㎡와 그 지상 주택 90.45㎡를 취득하여 거주하여 오다가 1991. 8. 13. 위 주택을 헐고 같은 해 11. 29. 위 대지 위에 다가구용 단독주택 1동" -/
  f3 : w.rebuilt = true
  /-- [s10] 원문: "원고는 1978. 11. 9. 서울 구로구 (주소 1 생략) 대 165㎡와 그 지상 주택 90.45㎡를 취득하여" -/
  f4 : w.priorAcquired = some 19781109
  /-- [s10] 원문: "다가구용 단독주택 1동 268.62㎡(1층 2가구 89.54㎡, 2층 1가구 89.54㎡, 지하실 3가구 60.5㎡ 및 주차장 29.04㎡)를 신축하여 2층에서 거주하면서 지하실과 1층의 5가구는 소외인들에게 임대하고" -/
  f5 : w.selfBuilt = true
  /-- [s19] 원문: "이 사건 다가구주택의 양도일자는 1994. 5. 30.임에도" -/
  f6 : w.transfer = some 19940530

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "위 신주택은 시행령 제15조 제3항 소정의 겸용주택에 해당하는 것으로 볼 수 있고" -/
  a1 : w.otherPurpose
  /-- [s10] 원문: "다가구용 단독주택 1동 268.62㎡(1층 2가구 89.54㎡, 2층 1가구 89.54㎡, 지하실 3가구 60.5㎡ 및 주차장 29.04㎡)를 신축하여 2층에서 거주하면서 지하실과 1층의 5가구는 소외인들에게 임대하고 있다가 1994. 3. 16. 위 다가구주택 및 그 대지 전체를 소외 1에게 매도하고, 같은 해 5. 31. 소유권이전등기를 경료하였다는 것인바, 사정이 이와 같다면 위 신주택은 시행령 제15조 제3항 소정의 겸용주택에 해당하는 것으로 볼 수 있고, 또한 신주택 중에서 원고나 그 가족이 거주에 사용한 2층 부분의 면적이 나머지 건물 부분의 면적보다 작은 이상" -/
  a2 : w.dwellingArea = some 8954
  /-- [s10] 원문: "다가구용 단독주택 1동 268.62㎡(1층 2가구 89.54㎡, 2층 1가구 89.54㎡, 지하실 3가구 60.5㎡ 및 주차장 29.04㎡)를 신축하여 2층에서 거주하면서 지하실과 1층의 5가구는 소외인들에게 임대하고 있다가 1994. 3. 16. 위 다가구주택 및 그 대지 전체를 소외 1에게 매도하고, 같은 해 5. 31. 소유권이전등기를 경료하였다는 것인바, 사정이 이와 같다면 위 신주택은 시행령 제15조 제3항 소정의 겸용주택에 해당하는 것으로 볼 수 있고, 또한 신주택 중에서 원고나 그 가족이 거주에 사용한 2층 부분의 면적이 나머지 건물 부분의 면적보다 작은 이상" -/
  a3 : w.otherArea = some 17908

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : MixedExcluded w := by
  exact ⟨ha.a1, 8954, 17908, ha.a2, ha.a3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    rebuilt := true
    priorAcquired := some 19781109
    selfBuilt := true
    dwellingArea := some 8954
    otherArea := some 17908
    transfer := some 19940530
    otherPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu11171
