import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1993-05-14 선고 92도2585 (폭력행위등처벌에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1993-05-14_92도2585.md` (sha256 `c0528a03f0270370…`).
문장 대장: `docs/jeop326/ledger/92도2585.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C92Do2585

namespace I1

/-!
## 쟁점 92도2585-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s11] 원문: "이 사건 공소사실에 대하여는 면소의 판결을 하여야 할 것이다"

**미증명** (other): 순환: 상고이유가 다툰 점이 두 범행이 폭력 습벽에서 나온 상습범의 포괄일죄인가이고, 면소에는 그 관계가 필요하다. 그 밖에도 이 사건 범행을 '확정약식명령 이전'이라고만 해 발령 전인지 알 수 없고, 약식명령이 상습범으로 처벌한 것인지도 적혀 있지 않다(2001도3206 전원합의체 전의 판결이다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고인이 1992.3.5. 벌금 10만 원의 약식명령을 고지받고" -/
  f1 : w.prior = some .summaryOrder
  /-- [s10] 원문: "그 약식명령이 확정된 바 있는" -/
  f2 : w.priorFinal = some true
  /-- [s10] 원문: "피고인이 1992.3.5. 벌금 10만 원의 약식명령을 고지받고" -/
  f3 : w.ref = some (.orderServed 19920305)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w := by
  simp [HasFinalForce, hf.f1, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .summaryOrder
    priorFinal := some true
    ref := some (.orderServed 19920305)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C92Do2585
