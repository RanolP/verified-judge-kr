import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1992-11-24 선고 92누9766 (부당노동행위구제재심판정취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-11-24_92누9766.md` (sha256 `8293a8548c64662b…`).
문장 대장: `docs/overt56/ledger/92누9766.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C92Nu9766

namespace I1

/-!
## 쟁점 92누9766-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s17] 원문: "원심이 이와 반대의 입장에서 위 법조문의 근로시간에는 실근로시간이 아닌 유급휴일의 근로시간도 포함된다고 판단한 것은 잘못이라고 할 것이다"

**미증명** (court_undetermined): 대법원은 근로시간이 실근로시간이라는 법리만 밝히고 심리미진 또는 법리오해로 파기환송했다. 그 주의 8시간 근무지시가 적법한지(원고의 근로의무)는 결론짓지 않았다. 지시대로 근로해도 그 주의 근로시간이 기준근로시간 46시간을 넘지 않는다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "평일은 8시간씩, 토요일은 6시간 근로하되 평일 중에 유급휴일이 있어 1주일에 5일 이하로 근로하게 될 때에는 토요일의 근로시간도 8시간으로 한다" -/
  f1 : ∃ m, w.weekWorkdayMin = some m ∧ m ≤ 2400
  /-- [s10] 원문: "개천절인 동년 10.3.이 끼어 있는 주의 토요일인 동년 10.7." -/
  f2 : w.workFirst = some 19891007

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ m, w.workFirst = some 19891007 ∧ WeekMinutes w 19891007 m ∧ StdWeek w 19891007 2760 ∧ m ≤ 2760 := by
  obtain ⟨m, hm, hle⟩ := hf.f1
  exact ⟨m, hf.f2, .before m hm (Or.inl (by decide)), .h46 (by decide) (by decide), Nat.le_trans hle (by decide)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    weekWorkdayMin := some 2400
    workFirst := some 19891007 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92누9766-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "별도로 그에 상응한 임금이 지급되어야 할 것이며 그렇지 아니하면 유급으로 휴일을 가지는 권리를 침해하는 결과가 될 것이므로 원심으로서는 이 점에 관하여도 살펴보아야 할 것이다"

**미증명** (court_undetermined): 별도의 임금을 주었는지, 그것이 근무지시의 효력에 어떤 영향을 주는지는 원심이 심리하도록 파기환송했다. 규칙에도 소정근로시간을 넘지만 법정 기준근로시간 안인 근로의 임금을 정하는 것이 없다.
-/

end I2

end VJK.Labor.OvertimeLeave.Cases.C92Nu9766
