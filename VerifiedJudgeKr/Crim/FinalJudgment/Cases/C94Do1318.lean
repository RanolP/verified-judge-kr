import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1994-08-09 선고 94도1318 (폭력행위등처벌에관한법률위반,폐기물관리법위반)

원문: precedent-kr `형사/대법원/대법원_1994-08-09_94도1318.md` (sha256 `060d9cdf88f7d6e0…`).
문장 대장: `docs/jeop326/ledger/94도1318.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C94Do1318

namespace I1

/-!
## 쟁점 94도1318-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s20] 원문: "유죄로 처단한 제1심을 유지한 원심은 정당하다고 할 것이고 거기에 확정판결의 기판력에 관한 법리오해의 위법이 있다고 할 수 없다"

**미증명** (no_facts): 약식명령의 발령일을 법원이 인정하지 않았다. '소론과 같이 … 발령일이 1991.11.1.이라면'이라고 피고인의 주장을 가정했을 뿐이어서 발령일을 인정사실로 받지 않았다. 법원의 논리 그대로 발령일이 1991. 11. 1.이면 효력이 미치지 않는다는 조건부 명제만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "이 사건에 있어 확정된 약식명령" -/
  f1 : w.prior = some .summaryOrder
  /-- [s20] 원문: "이 사건에 있어 확정된 약식명령" -/
  f2 : w.priorFinal = some true
  /-- [s20] 원문: "1991.11.2.부터 1993.6.15.까지의 범행을 유죄로 처단한 제1심" -/
  f3 : w.act = some (.dates 19911102 19930615)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.ref = some (.orderIssued 19911101) → ¬ FinalBar w := by
  intro h
  exact not_finalBar_of_after w (by simp [AfterCutoff, AfterCutoffOf, afterRef, cutoff, hf.f1, hf.f3, h]) (by simp [hf.f1])

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .summaryOrder
    priorFinal := some true
    act := some (.dates 19911102 19930615)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C94Do1318
