import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1984-07-24 선고 84도1129 (폭력행위등처벌에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_1984-07-24_84도1129.md` (sha256 `e02bec8f865591f4…`).
문장 대장: `docs/jeop326/ledger/84도1129.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C84Do1129

namespace I1

/-!
## 쟁점 84도1129-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s17] 원문: "위 약식명령의 기판력이 미치지 아니하는 것임이 명백함에도 불구하고"

이 판결이 스스로 세운 법리로 증명함: cutoff_order
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1983.8.18대구지방법원에서 벌금 300,000원의 약식명령이 발령되고" -/
  f1 : w.prior = some .summaryOrder
  /-- [s17] 원문: "위 약식명령이 발령된 1983.8.18" -/
  f2 : w.ref = some (.orderIssued 19830818)
  /-- [s9] 원문: "그 약식명령이 정식재판청구기간의 도과로 같은해 9.17 확정된 사실" -/
  f3 : w.priorFinal = some true
  /-- [s17] 원문: "1983.9.7의 이 사건 공소범죄사실" -/
  f4 : w.act = some (.dates 19830907 19830907)

theorem holding (w : World) (hf : Findings w) : ¬ FinalBar w := by
  exact not_finalBar_of_after w (by simp [AfterCutoff, AfterCutoffOf, afterRef, cutoff, hf.f1, hf.f2, hf.f4]) (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .summaryOrder
    priorFinal := some true
    ref := some (.orderIssued 19830818)
    act := some (.dates 19830907 19830907)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C84Do1129
