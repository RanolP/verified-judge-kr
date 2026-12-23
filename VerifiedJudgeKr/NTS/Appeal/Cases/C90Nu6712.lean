import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1990-10-30 선고 90누6712 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-10-30_90누6712.md` (sha256 `a19070b641289eb1…`).
문장 대장: `docs/nts55/ledger/90누6712.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C90Nu6712

namespace I1

/-!
## 쟁점 90누6712-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심으로서는 위 심판결정기간 중 보정기간이 있었는지 등을 살펴 이 사건 소송이 적법한 제소기간 내에 제소되었는지를 따져 보아야 옳았을 터인데도"

**미증명** (court_undetermined): 법원은 보정기간의 유무 등을 심리하지 않은 것을 이유로 파기환송했고 제소기간 도과를 확정하지 않았다. 규칙으로도 DeemedAt은 보정기간((w.claim .tribunal).correction)과 결정기간 말일까지 통지를 받지 못한 사실을 요구하는데, 판결문은 보정기간을 알 수 없다고 하고 결정 통지일을 적지 않았다. 판결문이 든 기산일 1989.12.20.(결정기간 말일)부터 세면 1990.3.16. 제소가 기간 밖이라는 계산만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "국세기본법 제81조, 제65조 제2항, 제5항의 규정에 의하여 국세심판소는" -/
  f1 : w.tax = .national
  /-- [s8] 원문: "원고가 이 사건 부과처분에 대한 심판청구를 적어도 1989.9.21.에 한 사실이 인정되므로" -/
  f2 : (w.claim .tribunal).made = true
  /-- [s8] 원문: "원고가 이 사건 부과처분에 대한 심판청구를 적어도 1989.9.21.에 한 사실이 인정되므로" -/
  f3 : ∃ d, (w.claim .tribunal).filed = some d ∧ toDays d ≤ toDays 19890921
  /-- [s8] 원문: "1990.3.16.에야 이 사건 소송을 제기하였음을 알 수 있다" -/
  f4 : w.suitFiled = some 19900316

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Mandatory w ∧ ∃ f, SuitDateU w f ∧ ¬ SuitWithin w 19891220 f := by
  refine ⟨Or.inl hf.f1, 19900316, .filed _ hf.f4, ?_⟩
  show ¬ onTime 20080321 false w.hol 19891220 (taxDays 19891220 19900316) 19900316 = true
  exact onTime_false_of_gap _ _ _ _ _ _ (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .tribunal => { made := true, filed := some 19890921 }
      | _ => {}
    suitFiled := some 19900316 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨19890921, rfl, Nat.le_refl _⟩, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C90Nu6712
