import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1986-07-08 선고 85누848 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-07-08_85누848.md` (sha256 `ec43dc604a001a3c…`).
문장 대장: `docs/nts55/ledger/85누848.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C85Nu848

namespace I1

/-!
## 쟁점 85누848-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s13] 원문: "이는 제소기간 도과후에 제기된 부적법한 소임을 면할 수 없다 할 것이다"

**미증명** (no_facts): 기각 간주일(결정기간 말일)부터 세는 DeemedAt는 보정기간(correction)을 알아야 하는데, 대법원 스스로 보정요구를 한 사실이 있는지 등을 조사하지 않았다고 하여 원심판결을 파기환송했다(s14). 보정기간이 인정되지 않았으므로 기각 간주일 1984. 9. 26.을 기산일로 확정할 수 없다. 실제 결정 통지일 1984. 9. 28.부터 세면 1984. 11. 27. 제소는 60일째 날이라 기간 안이다. 부분 증명은 '보정기간이 0일이라면'이라는 조건을 목표에 드러낸 조건부 명제이고, 그 조건은 인정사실이 아니다. 법원의 결론도 기록상의 판단이고 최종 결론은 환송 후 심리에 맡겨졌다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 국세심판소의 심판절차" -/
  f1 : w.tax = .national
  /-- [s13] 원문: "원고는 1984.6.28 심판청구를 하고" -/
  f2 : (w.claim .tribunal).made = true
  /-- [s13] 원문: "원고는 1984.6.28 심판청구를 하고" -/
  f3 : (w.claim .tribunal).filed = some 19840628
  /-- [s13] 원문: "같은해 9.28에야 심판청구기각 결정통지를 받았다" -/
  f4 : (w.claim .tribunal).notice = some 19840928
  /-- [s13] 원문: "같은해 11.27에 이 사건 소를 제기하였음이 분명하니" -/
  f5 : w.suitFiled = some 19841127
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.holidays = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (w.claim .tribunal).correction = some 0 → Unlawful w := by
  intro hc
  have hb : deemedEnd w .tribunal 19840628 0 = 19840926 := by
    simp only [deemedEnd, World.hol, hf.f6]
    decide
  refine unlawful_of_suitLate w (Or.inl ⟨Or.inl hf.f1, 19840926, 19841127, .filed _ hf.f5,
    .deemed .tribunal _ (Or.inl ⟨rfl, hf.f2⟩)
      ⟨by decide, 19840628, 0, hf.f3, hc, hb.symm, Or.inr ⟨19840928, hf.f4, by decide⟩⟩, ?_⟩)
  simp only [SuitWithin, World.hol, hf.f6]
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .tribunal => { made := true, filed := some 19840628, notice := some 19840928 }
      | _ => {}
    suitFiled := some 19841127 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C85Nu848
