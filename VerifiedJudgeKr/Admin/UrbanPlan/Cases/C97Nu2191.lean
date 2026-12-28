import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1997-12-26 선고 97누2191 (토지수용이의재결처분취소등)

원문: precedent-kr `일반행정/대법원/대법원_1997-12-26_97누2191.md` (sha256 `aec4c7e0d84bc484…`).
문장 대장: `docs/plan48/ledger/97누2191.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C97Nu2191

namespace I1

/-!
## 쟁점 97누2191-1 — 검증용(사후 검증)

법원의 결론: 수용할 수 있다(다툰 요건을 갖췄다)
[s10] 원문: "28.1㎡를 수용하지 않았더라도 위법하지 않다고 한 결론은 옳으므로"

**미증명** (rule_gap): 인가·고시된 토지 가운데 일부만 수용해도 되는지, 시행기간 안에 재결을 신청하지 않은 토지에 한해 인가가 실효하는지(s9)는 규칙에 없다. 필요성 판단과 시행자가 행정청인지 지정받은 자인지를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제25조" -/
  f1 : w.law = some .old
  /-- [s10] 원문: "이 사건 토지라 한다)만을 수용하고" -/
  f2 : w.target = some .land
  /-- [s10] 원문: "당초 실시계획인가·고시에 포함된" -/
  f3 : w.planApproved = some true
  /-- [s10] 원문: "당초 실시계획인가·고시에 포함된" -/
  f4 : w.planNoticed = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PlanInPlace w ∧ ∃ x, w.target = some x := by
  exact ⟨⟨Or.inl hf.f3, hf.f4⟩, _, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    target := some .land
    planApproved := some true
    planNoticed := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C97Nu2191
