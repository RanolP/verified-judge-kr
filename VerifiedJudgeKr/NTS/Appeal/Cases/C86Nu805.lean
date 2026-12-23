import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1987-03-10 선고 86누805 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-10_86누805.md` (sha256 `9791aeb63d01ed96…`).
문장 대장: `docs/nts55/ledger/86누805.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C86Nu805

namespace I1

/-!
## 쟁점 86누805-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s14] 원문: "원심으로서는 이 사건 심판청구절차에 있어서 보정요구가 있었는지 여부 등을 가려 제소기간의 준수여부에 관한 심리판단이 있었어야 함에도"

**미증명** (court_undetermined): 법원은 '특단의 사유가 없는 한' 제소기간을 넘긴 부적법한 소라고 하면서도, 심판청구절차에서 보정요구가 있었는지(보정기간은 결정기간에 들어가지 않는다) 등을 심리하지 않았다는 이유로 파기환송했다(s13, s14). 소가 부적법하다는 결론을 확정하지 않았다. 옛 추출값(unlawful)과 다르다. 보정기간 (w.claim .tribunal).correction에 관한 인정사실이 없어 DeemedAt도 성립시킬 수 없다. 보정요구가 없었다면(correction = some 0) 부적법하다는 조건부 명제만 부분 증명했다(법원의 계산 1985. 6. 7. 기각 간주, 8. 6. 말일, 8. 7. 제소와 같다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고는 1985.3.8 심판청구를 하고" -/
  f1 : w.tax = .national
  /-- [s13] 원문: "원고는 1985.3.8 심판청구를 하고" -/
  f2 : (w.claim .tribunal).made = true
  /-- [s13] 원문: "원고는 1985.3.8 심판청구를 하고" -/
  f3 : (w.claim .tribunal).filed = some 19850308
  /-- [s13] 원문: "같은해 6.10에야 위 심판청구기각 결정을 받았다" -/
  f4 : (w.claim .tribunal).notice = some 19850610
  /-- [s13] 원문: "같은해 8.7에야 이 사건 소를 제기하였음이 분명하니" -/
  f5 : w.suitFiled = some 19850807
  /-- [s13] 원문: "같은해 6.6(공휴일)" -/
  f6 : w.holidays = some [19850606]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (w.claim .tribunal).correction = some 0 → Unlawful w := by
  intro hc
  have hb : (19850607 : Date) = deemedEnd w .tribunal 19850308 0 := by
    simp only [deemedEnd, World.hol, hf.f6]
    decide
  have hl : ¬ SuitWithin w 19850607 19850807 := by
    simp only [SuitWithin, World.hol, hf.f6]
    decide
  exact unlawful_of_suitLate w (Or.inl ⟨Or.inl hf.f1, 19850607, 19850807, .filed _ hf.f5,
    .deemed .tribunal _ (Or.inl ⟨rfl, hf.f2⟩)
      ⟨by decide, 19850308, 0, hf.f3, hc, hb, Or.inr ⟨19850610, hf.f4, by decide⟩⟩, hl⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .tribunal => { made := true, filed := some 19850308, notice := some 19850610 }
      | _ => {}
    suitFiled := some 19850807
    holidays := some [19850606] }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C86Nu805
