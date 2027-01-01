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

이 판결이 스스로 세운 법리로 증명함: other_purpose_rent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항, 제3항" -/
  f2 : w.decreeBefore = some 14467
  /-- [s7] 원문: "1994. 7. 2. 이 사건 대지와 신 주택 전부를 일괄하여 소외인에게 양도한 사실" -/
  f3 : w.transfer = some 19940702
  /-- [s7] 원문: "다가구 주택 1동(지층 54.93㎡, 1층 56.84㎡, 2층 54.94㎡ 합계 166.71㎡, 이하 신 주택이라 한다)을 신축·준공한 후 그 1층에서 거주하여 오다가" -/
  f6 : ∃ u v, w.units = [{ area := 5684, use := .home }, { area := 5493, use := u }, { area := 5494, use := v }]
  /-- [s7] 원문: "같은 지상에 다가구 주택 1동" -/
  f7 : w.multiHousehold = true
  /-- [s7] 원문: "피고는 1995. 8. 16. 이 사건 대지 및 신 주택 전부가 양도소득세 과세대상에 해당하는 것으로 보고" -/
  f8 : w.taxDecided = some 19950816

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "나머지 2층과 지층은 임대하여 사용하여 왔다는 것인바" -/
  a1 : (∀ u, u ∈ w.units → u.area ≠ 5684 → u.use = .letHome) ∧ w.partUse = some .letHome

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : MixedByUnits w := by
  obtain ⟨u, v, hu⟩ := hf.f6
  have h1 := ha.a1.1
  simp [hu] at h1
  obtain ⟨rfl, rfl⟩ := h1
  exact ⟨by simp [Off, hf.f2, hf.f3], fun _ => ⟨19950816, hf.f8, by decide⟩, Or.inl ha.a1.2, by simp [hu], by simp [hu]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    transfer := some 19940702
    units := [{ area := 5684, use := .home }, { area := 5493, use := .letHome }, { area := 5494, use := .letHome }]
    partUse := some .letHome
    multiHousehold := true
    taxDecided := some 19950816 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ⟨.letHome, .letHome, ?_⟩, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu4746
