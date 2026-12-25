import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1990-03-13 선고 88누3123 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-03-13_88누3123.md` (sha256 `b46309efad077b1a…`).
문장 대장: `docs/cit40/ledger/88누3123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C88Nu3123

namespace I1

/-!
## 쟁점 88누3123-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 적법하다

**미증명** (no_facts): 1985 사업년도의 개시일·종료일이 판결문에 없다. 기준일(소멸일)까지만 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 채권에 관한 대손금의 합계 금 6,884,341원(106,800원 + 6,777,541원)은 1985.사업년도의 손금에 산입될 수 없다" -/
  f1 : w.disp = false
  /-- [s8] 원문: "법적으로 소멸되어 당연히 회수할 수 없게 된" -/
  f2 : w.item = Item.lossExtinct
  /-- [s8] 원문: "1984.12.1. 그 시효기간이 경과되어" -/
  f3 : w.extinct = some 19841201

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Ref w 19841201 := by
  exact Ref.lossExtinct _ hf.f2 hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := false
    item := Item.lossExtinct
    extinct := some 19841201 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 88누3123-2 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 1985 사업년도의 개시일·종료일이 판결문에 없다. 외상매출금의 회수불능일도 날짜가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "약속어음은 1985.3.11. 및 1985.10.8. 각 그 시효기간이 경과되어" -/
  f1 : ∃ d, w.extinct = some d ∧ 19850311 ≤ d ∧ d ≤ 19851008
  /-- [s11] 원문: "피고가 위 채권을 대손금으로 보지 아니하여 이를 손금에 산입하지 아니한" -/
  f2 : w.disp = false
  /-- [s11] 원문: "위 각 약속어음은" -/
  f3 : w.item = Item.lossExtinct

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ d, Ref w d ∧ 19850311 ≤ d ∧ d ≤ 19851008 := by
  obtain ⟨d, hd, h1, h2⟩ := hf.f1
  exact ⟨d, Ref.lossExtinct d hf.f3 hd, h1, h2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    disp := false
    item := Item.lossExtinct
    extinct := some 19850311 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT.Timing.Cases.C88Nu3123
