import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-08-26 선고 97누4746 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-08-26_97누4746.md` (sha256 `9f7fb7272baa20db…`).
문장 대장: `docs/pit_onehouse/ledger/97누4746.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu4746

namespace I1

/-!
## 쟁점 97누4746-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "이 사건 대지 중 신 주택의 전체 면적에서 원고나 그 가족의 거주 면적을 제외한 나머지 부분의 면적이 차지하는 비율에 상응하는 부분은 위 시행령 규정 등이 정하는 바에 따라 양도소득세 과세대상에 해당한다고 할 것이므로"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항, 제3항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s7] 원문: "1994. 7. 2. 이 사건 대지와 신 주택 전부를 일괄하여 소외인에게 양도한 사실" -/
  f3 : w.transfer = some 19940702
  /-- [s7] 원문: "1991. 6.경 구 주택을 철거하고 1992. 2. 6. 같은 지상에 다가구 주택 1동(지층 54.93㎡, 1층 56.84㎡, 2층 54.94㎡ 합계 166.71㎡, 이하 신 주택이라 한다)을 신축·준공한 후" -/
  f4 : w.rebuilt = true
  /-- [s7] 원문: "원고가 1986. 12. 22. 서울 성북구 (주소 생략) 대지 96㎡ 및 그 지상 주택 1동 56.1㎡(이하 이 사건 대지 및 구 주택이라 한다)의 소유권을 취득하여" -/
  f5 : w.priorAcquired = some 19861222

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "신 주택은 영 제15조 제3항에서 정한 겸용주택에 해당하는 것으로 볼 수 있고" -/
  a1 : w.otherPurpose
  /-- [s7] 원문: "1층 56.84㎡" -/
  a2 : w.dwellingArea = some 5684
  /-- [s7] 원문: "지층 54.93㎡, 1층 56.84㎡, 2층 54.94㎡ 합계 166.71㎡" -/
  a3 : w.otherArea = some 10987

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : MixedExcluded w := by
  exact ⟨ha.a1, 5684, 10987, ha.a2, ha.a3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    transfer := some 19940702
    rebuilt := true
    priorAcquired := some 19861222
    dwellingArea := some 5684
    otherArea := some 10987
    otherPurpose := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu4746
