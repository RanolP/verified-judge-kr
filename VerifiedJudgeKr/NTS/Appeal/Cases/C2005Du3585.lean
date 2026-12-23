import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2007-10-26 선고 2005두3585 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-10-26_2005두3585.md` (sha256 `6515cbcde7efd948…`).
문장 대장: `docs/nts55/ledger/2005두3585.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2005Du3585

namespace I1

/-!
## 쟁점 2005두3585-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s12] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (rule_gap): 법원은 일부 인용·일부 재조사·나머지 기각의 심판결정에 대하여 심판결정서를 송달받은 날부터 제소기간을 세었다(98두3211 등의 옛 법리). 규칙의 SuitStartU.decision은 결정이 재조사결정이 아닐 것((w.claim s).reinvest = false)을 요구하고, 재조사결정이면 후속 처분 통지일부터 세는 2007두12514 전원합의체의 법리만 담고 있어 이 판결의 기산점으로는 제소기간 도과를 끌어낼 수 없다. 판결문은 재조사를 명한 부분이 있다고 적었으므로 reinvest = false를 전제로 둘 수 없고, 후속 처분 통지일·제소일도 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "국세심판원에 심판청구를 하였는데" -/
  f1 : w.tax = .national
  /-- [s11] 원문: "국세심판원에 심판청구를 하였는데" -/
  f2 : (w.claim .tribunal).made = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고는 위 심판결정서를 송달받은 때로부터 90일이 이미 경과한 이후에야 이 사건 각 처분에 대한 취소를 구하는 이 사건 소송을 제기하였으므로" -/
  a1 : ∃ b f, (w.claim .tribunal).notice = some b ∧ w.suitFiled = some f ∧ ¬ SuitWithin w b f

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Mandatory w ∧ (w.claim .tribunal).made = true ∧ ∃ b f, SuitDateU w f ∧ DecisionNoticed w .tribunal b ∧ ¬ SuitWithin w b f := by
  obtain ⟨b, f, hn, hs, hl⟩ := ha.a1
  exact ⟨Or.inl hf.f1, hf.f2, b, f, .filed _ hs, noticed_self w hn, hl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .tribunal => { made := true, notice := some 20030101 }
      | _ => {}
    suitFiled := some 20040101 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl⟩, ⟨⟨20030101, 20040101, rfl, rfl, not_suitWithin_of_gap _ _ _ (by decide)⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2005Du3585
