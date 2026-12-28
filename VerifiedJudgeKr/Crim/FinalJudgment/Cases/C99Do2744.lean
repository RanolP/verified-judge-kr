import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2000-03-10 선고 99도2744 (폭력행위등처벌에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2000-03-10_99도2744.md` (sha256 `0092cb0a29e09b47…`).
문장 대장: `docs/jeop326/ledger/99도2744.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C99Do2744

namespace I1

/-!
## 쟁점 99도2744-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s11] 원문: "원래의 공소사실에 대하여서만 심리·판단하여 면소를 선고한 조치는 수긍이 가고"

**미증명** (no_facts): 확정판결이 상습범으로 기소되어 처단한 것인지(convictedAsHabitual)를 말한 구절이 없다. 판결문은 "폭력행위등처벌에관한법률위반죄로 징역 8월"이라고만 적었다. 2001도3206 전원합의체(2004. 9. 16.) 전의 판결이라 그 요건을 따지지 않고 면소를 수긍했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1998. 8. 11. 인천지방법원에서 폭력행위등처벌에관한법률위반죄로 징역 8월을 선고받았다가" -/
  f1 : w.prior = some .judgment
  /-- [s10] 원문: "그 판결이 같은 해 11월 11일 확정된 바 있는데" -/
  f2 : w.priorFinal = some true
  /-- [s10] 원문: "그 판결이 같은 해 11월 11일 확정된 바 있는데" -/
  f3 : w.ref = some (.finality 19981111)
  /-- [s10] 원문: "그 판결 선고 전에 저질러진 이 사건 공소사실" -/
  f4 : w.act = some (.stated true)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 공소사실과 판결이 확정된 위 범죄사실만이 포괄하여 하나의 상습범을 구성하고" -/
  a1 : w.relation = some .habitual

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : HasFinalForce w ∧ BeforeCutoff w := by
  exact ⟨by simp [HasFinalForce, hf.f1, hf.f2], by simp [BeforeCutoff, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .judgment
    priorFinal := some true
    ref := some (.finality 19981111)
    act := some (.stated true)
    relation := some .habitual
    coherent := by simp }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C99Do2744
