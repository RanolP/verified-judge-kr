import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2026-04-30 선고 2025두35812 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-30_2025두35812.md` (sha256 `6a38a06d9ee104cf…`).
문장 대장: `docs/gift2/ledger/2025두35812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2025Du35812

namespace I1

/-!
## 쟁점 2025두35812-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s20] 원문: "법리를 오해하거나 판단을 누락한 잘못이 없다"

**미증명** (no_facts): 신주의 발행가액과 시가가 판결문에 없어 저가 발행 요건을 말할 수 없다. 다툰 특수관계(사용인) 요건은 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "100분의 30 이상을 출자하고 있는 상태" -/
  f1 : 30 ≤ w.forfeiterHeldPct
  /-- [s18] 원문: "원고는 당시 소외 2 회사의 이사였으므로" -/
  f2 : w.employeeOfThatCorp

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : 30 ≤ w.forfeiterHeldPct ∧ w.employeeOfThatCorp := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    forfeiterHeldPct := 30, employeeOfThatCorp := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2025Du35812
