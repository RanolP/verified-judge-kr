import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1997-07-25 선고 96다29892 (해고무효확인)

원문: precedent-kr `민사/대법원/대법원_1997-07-25_96다29892.md` (sha256 `78b56a92d9b3ea9e…`).
문장 대장: `docs/overt56/ledger/96다29892.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C96Da29892

namespace I1

/-!
## 쟁점 96다29892-1 — hold-out(사후 검증)

법원의 결론: 제53조 제1항의 1주 연장근로 한도를 넘지 않았다
[s17] 원문: "피고 회사의 원고들에 대한 판시 토요일 연장근로에 관한 업무지시는 모두 정당한 것으로 인정된다 할 것이므로"

**미증명** (no_facts): 연장근로시간이 1주 12시간을 넘지 않았다는 인정은 여러 해의 성수기를 통틀어 한 것이고, 그 근로를 한 주의 날짜가 없다(1991년까지 지시에 따랐다는 구절(s10)이 있으나 44시간제 시행 전후가 섞여 있고 어느 주인지 특정되지 않는다. 그 밖의 날짜는 연장근로를 거부한 기간이다). 거부한 기간을 그 근로를 한 기간으로 짐작하지 않았다. 1991. 10. 1.부터 2004. 6. 30.까지의 어느 주라면 한도 안이라는 부분만 증명했다. 탄력적 근로시간제가 아니라는 구절도 없어 그 조건을 붙였다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "1주일에 실근로시간이 44시간을 초과하는 경우는 거의 없었고, 위 성수기에도 1주일에 연장근로시간은 12시간을 넘지 않았던 사실" -/
  f1 : ∃ m, w.weekWorkdayMin = some m ∧ m ≤ 3360
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.adopted40 = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.shorterLimit = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.flexHours = some false → ∀ d, 19911001 ≤ d → d < 20040701 → w.workFirst = some d → w.workLast = some d → WithinWeekLimit w := by
  intro hx d h1 h2 hd he
  obtain ⟨m, hm, hle⟩ := hf.f1
  have hs : StdWeek w d 2640 := .h44 h1 (Or.inl ⟨h2, by intro a ha; simp [hf.f2] at ha⟩)
  have hw : WeekMinutes w d m := .before m hm (Or.inl (Nat.lt_trans h2 (by decide)))
  exact ⟨by simp [hf.f3], hx, d, d, m, 2640, ⟨hd, he, Nat.le_refl d, hs, hs⟩, hw, hw, Or.inl hle⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    weekWorkdayMin := some 3360 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C96Da29892
