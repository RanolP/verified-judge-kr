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

이 판결이 스스로 세운 법리로 증명함: other_purpose_rent, reduction_not_new
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것)" -/
  f2 : w.decreeBefore = some 14467
  /-- [s10] 원문: "다가구용 단독주택 1동 268.62㎡(1층 2가구 89.54㎡, 2층 1가구 89.54㎡, 지하실 3가구 60.5㎡ 및 주차장 29.04㎡)를 신축하여 2층에서 거주하면서 지하실과 1층의 5가구는 소외인들에게 임대하고" -/
  f5 : ∃ u, w.units = [{ area := 8954, use := .home }, { area := 8954, use := .letHome }, { area := 6050, use := .letHome }, { area := 2904, use := u }]
  /-- [s19] 원문: "이 사건 다가구주택의 양도일자는 1994. 5. 30.임에도" -/
  f6 : w.transfer = some 19940530
  /-- [s10] 원문: "지하실과 1층의 5가구는 소외인들에게 임대하고" -/
  f7 : w.partUse = some .letHome
  /-- [s10] 원문: "위 대지 위에 다가구용 단독주택 1동 268.62㎡" -/
  f8 : w.multiHousehold = true
  /-- [s19] 원문: "이 사건 부과처분이 1995. 12. 30. 개정된 위 시행령의 시행을 2주일 앞둔 시점에서 이루어진 것은 원고의 주장과 같지만" -/
  f9 : ∃ d, w.taxDecided = some d ∧ d < 19960101
  /-- [s10] 원문: "원고나 그 가족이 거주에 사용한 2층 부분" -/
  f10 : ∀ u, u ∈ w.units → u.area = 2904 → u.use ≠ .home

theorem holding (w : World) (hf : Findings w) : MixedByUnits w := by
  obtain ⟨u, hu⟩ := hf.f5
  have hn := hf.f10
  simp [hu] at hn
  refine ⟨by simp [Off, hf.f2, hf.f6], fun _ => hf.f9, Or.inl hf.f7, by simp [hu], ?_⟩
  cases u <;> simp [hu] at hn ⊢

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    transfer := some 19940530
    units := [{ area := 8954, use := .home }, { area := 8954, use := .letHome }, { area := 6050, use := .letHome }, { area := 2904, use := .common }]
    partUse := some .letHome
    multiHousehold := true
    taxDecided := some 19951215 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ⟨.common, ?_⟩, ?_, ?_, ?_, ⟨19951215, ?_, ?_⟩, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C97Nu11171
