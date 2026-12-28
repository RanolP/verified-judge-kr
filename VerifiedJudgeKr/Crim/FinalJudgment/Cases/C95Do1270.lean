import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1996-06-28 선고 95도1270 (폭력행위등처벌에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1996-06-28_95도1270.md` (sha256 `8e02d6fb1402dca4…`).
문장 대장: `docs/jeop326/ledger/95도1270.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C95Do1270

namespace I1

/-!
## 쟁점 95도1270-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s28] 원문: "면소의 판결을 선고한 원심판결은 정당하다고 할 것이고"

**미증명** (other): 순환: 두 범죄사실의 기본적 사실관계가 동일한지가 이 판결에서 다툰 바로 그 점이다. 법원의 동일성 판단(s25~s26)을 전제로 받으면 결론을 되풀이하게 되고, 원자 사실에서 동일성을 끌어내는 규칙은 없다. 확정판결의 효력이 있는 처분이 먼저 있었다는 점까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "위 즉결심판이 확정되었는데" -/
  f1 : w.prior = some .quickTrial
  /-- [s11] 원문: "그 무렵 위 즉결심판이 확정되었는데" -/
  f2 : w.priorFinal = some true
  /-- [s10] 원문: "피고인이 1994. 8. 29. 대구지방법원 안동지원 봉화순회심판소에서" -/
  f3 : w.ref = some (.quickRuling 19940829)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .quickTrial
    priorFinal := some true
    ref := some (.quickRuling 19940829)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C95Do1270
