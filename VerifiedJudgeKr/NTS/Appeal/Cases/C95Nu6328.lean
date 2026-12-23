import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1996-07-30 선고 95누6328 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-07-30_95누6328.md` (sha256 `4f9db84936bab0f9…`).
문장 대장: `docs/nts55/ledger/95누6328.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C95Nu6328

namespace I1

/-!
## 쟁점 95누6328-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s17] 원문: "마땅히 그 결정을 송달받은 때로부터 적법한 제소기간 내에 행정소송을 제기하였어야 할 것이다"

**미증명** (rule_gap): 심판결정은 경정기준(상속개시 당시 현황에 의한 평가)을 제시하여 과세관청이 세액을 다시 정하게 한 결정인데, 이 판결은 그 결정을 송달받은 날부터 제소기간을 세었다. 규칙의 SuitStartU.decision은 그 결정이 재조사결정이 아님(reinvest = false)을 요구하고, 판결문은 결정의 종류를 재조사결정인지 아닌지로 적지 않았다. 재조사 취지의 결정 통지일부터 세는 법리는 2007두12514 전원합의체로 바뀌어 규칙에 없다(rules_notes.md). 후속 감액경정결정(1993. 9. 2.)을 원고가 통지받은 날과 그에 대한 재차 불복은 인정사실에 날짜가 없거나 옮길 어휘가 없어 followup 쪽으로도 증명하지 않았다. 결정 통지일(늦어도 1993. 3. 31.)부터 세면 1994. 11. 16. 제소가 기간을 넘겼다는 계산만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "상속세 금 13,292,150원과 방위세 금 2,215,350원의 부과처분을 하였다가" -/
  f1 : w.tax = .national
  /-- [s10] 원문: "1992. 8. 4. 원고에 대하여 기납부세액을 공제하고 상속세를 금 192,139,680원으로, 방위세를 금 32,023,280원으로 각 증액하는 경정처분을 한 사실" -/
  f2 : w.dispDate = some 19920804
  /-- [s10] 원문: "원고는 위 증액경정처분에 대하여 이의신청, 심사청구 및 심판청구를 제기하여" -/
  f3 : (w.claim .objection).made = true
  /-- [s10] 원문: "원고는 위 증액경정처분에 대하여 이의신청, 심사청구 및 심판청구를 제기하여" -/
  f4 : (w.claim .review).made = true
  /-- [s10] 원문: "원고는 위 증액경정처분에 대하여 이의신청, 심사청구 및 심판청구를 제기하여" -/
  f5 : (w.claim .tribunal).made = true
  /-- [s10] 원문: "1993. 3. 23. 국세심판소로부터" -/
  f6 : ∃ d, (w.claim .tribunal).decided = some d ∧ toDays d ≤ toDays 19930323
  /-- [s10] 원문: "심판결정을 1993. 3.하순경 송달받고서도" -/
  f7 : ∃ d, (w.claim .tribunal).notice = some d ∧ toDays 19930321 ≤ toDays d ∧ toDays d ≤ toDays 19930331
  /-- [s10] 원문: "1994. 11. 16. 이 사건 소를 제기한 사실" -/
  f8 : w.suitFiled = some 19941116

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Mandatory w ∧ Final w .tribunal ∧ ∃ b, DecisionNoticed w .tribunal b ∧ ¬ SuitWithin w b 19941116 := by
  obtain ⟨d, hd, _, hle⟩ := hf.f7
  refine ⟨Or.inl hf.f1, Or.inl ⟨rfl, hf.f5⟩, d, noticed_self w hd, ?_⟩
  apply not_suitWithin_of_gap
  have h : toDays 19930331 + 96 < toDays 19941116 := by decide
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19920804
    claim := fun s => match s with
      | .objection => { made := true }
      | .review => { made := true }
      | .tribunal => { made := true, decided := some 19930323, notice := some 19930325 }
    suitFiled := some 19941116 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, ⟨_, rfl, by decide⟩, ⟨_, rfl, by decide, by decide⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C95Nu6328
