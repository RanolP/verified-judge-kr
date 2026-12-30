import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1983-04-26 선고 82도2829 (특정범죄가중처벌등에관한법률위반,보호감호)

원문: precedent-kr `형사/대법원/대법원_1983-04-26_82도2829.md` (sha256 `bd3458754e3b0e32…`).
문장 대장: `docs/jeop326/ledger/82도2829.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C82Do2829

namespace I1

/-!
## 쟁점 82도2829-1 — 보정용

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s38] 원문: "별건판결의 기판력이 이 사건 공소사실에도 미친다고 하여 피고인에게 면소의 판결을 선고함과 동시에 검사의 보호감호청구를 기각한 조처는 정당하여"

**미증명** (rule_conflict): 확정판결이 단순절도로 처단한 것인데 법원은 상습절도의 포괄일죄인 이 사건에 효력이 미친다고 했다. 규칙은 상습범으로 기소되어 처단된 확정판결을 요구한다(2001도3206 전원합의체가 2004. 9. 16. 바꾼 법리). 그래서 규칙은 반대로 면소가 아니라고 한다. 다툰 기준시(항소심 선고 전의 범행)는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "부산지방법원 마산지원에서 1981.12.15 벌금 200,000원을 선고받고 항소하여" -/
  f1 : w.prior = some .judgment
  /-- [s7] 원문: "그 판결이 동년 4.30 확정된 사실이 인정된다" -/
  f2 : w.priorFinal = some true
  /-- [s7] 원문: "위 항소된 별건은 1982.4.22 부산지방법원에서 항소가 기각되어" -/
  f3 : w.ref = some (.factRuling 19820422)
  /-- [s7] 원문: "항소심 계속중인 1982.2.9 2차례에 걸쳐 이 사건 범행에 이르렀던 바" -/
  f4 : w.act = some (.dates 19820209 19820209)
  /-- [s38] 원문: "위 단순절도로 벌금을 선고받아 확정된 피고인에 대한 별건판결" -/
  f5 : w.convictedAsHabitual = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "실체법상 포괄일죄의 관계에 있는 상습절도죄의 일부가 별개로 기소된 것" -/
  a1 : w.relation = some .habitual

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : HasFinalForce w ∧ BeforeCutoff w := by
  refine ⟨by simp [HasFinalForce, hf.f1, hf.f2], ?_⟩
  simp [BeforeCutoff, afterRef, cutoff, hf.f1, hf.f3, hf.f4]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .judgment
    priorFinal := some true
    ref := some (.factRuling 19820422)
    act := some (.dates 19820209 19820209)
    convictedAsHabitual := some false
    relation := some .habitual
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C82Do2829
