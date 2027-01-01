import VerifiedJudgeKr.Admin.DevCharge.Rules

/-!
# 대법원 1999-12-28 선고 98두17449 (개발부담금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1999-12-28_98두17449.md` (sha256 `c0b761f6f702ee8b…`).
문장 대장: `docs/devcharge5/ledger/98두17449.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.DevCharge.Cases.C98Du17449

namespace I1

/-!
## 쟁점 98두17449-1 — 검증용(사후 검증)

법원의 결론: 그 쟁점의 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심으로서는 이 점에 관하여도 심리하여 보아야 할 것임을 지적하여 둔다"

**미증명** (court_undetermined): 대법원은 물리적 형질변경이 없었다는 이유만으로 대상이 아니라고 본 원심을 파기하면서, 건축 전에 신청만으로 지목변경이 가능했던 경우라면 건축으로 인한 지목변경이 아니므로 이 점을 심리하라고 했다. 건축으로 지목이 바뀌었는지(categoryChanged)가 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "제5조 제1항 제10호, 법시행령(1996. 12. 31. 대통령령 제15238호로 개정되기 전의 것, 이하 시행령이라고 한다) 제4조 제1항 [별표 1] 제10호" -/
  f1 : w.kind = some .landCategory
  /-- [s7] 원문: "1996. 2. 13. 피고로부터" -/
  f2 : w.permitDate = some 19960213
  /-- [s7] 원문: "같은 건물을 신축하여 같은 해 11. 2. 준공검사를 마친 다음" -/
  f3 : w.built = some true
  /-- [s7] 원문: "답 1,345㎡(이하 '이 사건 토지'라 한다)" -/
  f4 : w.changedArea = some 134500
  /-- [s7] 원문: "별도의 절토·성토·정지 등의 행위를 할 필요가 없이 위 건물을 건축하였을 뿐이므로" -/
  f5 : w.landWork = some false
  /-- [s7] 원문: "주유소 및 근린생활시설" -/
  f6 : w.buildingUse = some .neighborhood ∨ w.buildingUse = some .gasStation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.categoryChanged = some true → KindMet w := by
  intro hc
  rcases hf.f6 with h | h <;> simp [KindMet, ListedBuilding, hf.f1, hf.f2, hf.f3, hc, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .landCategory
    permitDate := some 19960213
    built := some true
    changedArea := some 134500
    landWork := some false
    buildingUse := some .neighborhood }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.DevCharge.Cases.C98Du17449
