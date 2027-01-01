import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-08-26 선고 97누3712 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-08-26_97누3712.md` (sha256 `064fd67029c80ce0…`).
문장 대장: `docs/pit_onehouse/ledger/97누3712.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C97Nu3712

namespace I1

/-!
## 쟁점 97누3712-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "겸용주택의 비과세범위에 관한 법리에 따라 '2층 부분'을 양도소득세 과세대상으로 보고, 국민주택규모 이하인 주택의 양도시에 적용하는 세율이 아닌 일반세율을 적용한 이 사건 양도소득세 과세처분이 적법하다고 판단하였는바, 기록과 관계 법령에 대조하여 보면, 원심의 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: other_purpose_rent
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 5. 27. 대통령령 제13896호로 개정되기 전의 것) 제15조 제3항" -/
  f2 : w.decreeBefore = some 13896
  /-- [s9] 원문: "1993. 3. 11. 소외 2에게 이 사건 대지 및 신 건물을 양도한 사실" -/
  f3 : w.transfer = some 19930311
  /-- [s9] 원문: "1993. 3. 11. 소외 2에게 이 사건 대지 및 신 건물을 양도한 사실" -/
  f4 : w.subject = .house
  /-- [s9] 원문: "1층 철근콘크리트조 소매점 106.56㎡, 2층 철근콘크리트조 사무실(실제 현황은 주택임) 104.94㎡, 3층 벽돌조 주택 91.62㎡, 지층 철근콘크리트조 다방 159.87㎡, 이하 신 건물이라 한다}을 건축한 후 그 곳 3층에서 거주하다가" -/
  f5 : ∃ u, w.units = [{ area := 9162, use := .home }, { area := 10494, use := u }, { area := 10656, use := .business }, { area := 15987, use := .business }]
  /-- [s9] 원문: "신 건물의 2층 부분이 공부상으로는 사무실로 등재되어 있으나 실제로는 방 3개, 화장실 1개, 주방 및 거실 각 1개로 구성되어 있고, 원고가 신 건물을 양도할 당시 2층 부분을 소외인에게 임대해오고 있었던 사실" -/
  f6 : (∀ u, u ∈ w.units → u.area = 10494 → u.use = .letHome) ∧ w.partUse = some .letHome
  /-- [s9] 원문: "벽돌조 슬래브지붕 근린생활시설 및 주택" -/
  f7 : w.multiHousehold = false

theorem holding (w : World) (hf : Findings w) : MixedByUnits w := by
  obtain ⟨u, hu⟩ := hf.f5
  have h6 := hf.f6.1
  simp [hu] at h6
  subst h6
  exact ⟨by simp [Off, hf.f2, hf.f3], by simp [hf.f7], Or.inl hf.f6.2, by simp [hu], by simp [hu]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    decreeBefore := some 13896
    transfer := some 19930311
    units := [{ area := 9162, use := .home }, { area := 10494, use := .letHome }, { area := 10656, use := .business }, { area := 15987, use := .business }]
    partUse := some .letHome }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ⟨.letHome, ?_⟩, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu3712
