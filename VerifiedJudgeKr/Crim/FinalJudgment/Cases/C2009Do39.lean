import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2009-02-26 선고 2009도39 (정보통신망이용촉진및정보보호등에관한법률위반(음란물유포))

원문: precedent-kr `형사/대법원/대법원_2009-02-26_2009도39.md` (sha256 `be07d3d01dfadad4…`).
문장 대장: `docs/jeop326/ledger/2009도39.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2009Do39

namespace I1

/-!
## 쟁점 2009도39-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유(제326조 제1호·제2호·제4호)가 있다(면소)
[s27] 원문: "피고인에게는 면소를 선고하기로 한다"

**미증명** (other): 순환: 다툰 점이 이 사건 공소사실과 확정판결의 범죄사실이 포괄일죄인지다. 원심은 경합범이라고 했고 이 법원이 그것을 뒤집었다. 그 결론(s19)을 relation = continuing으로 받지 않았다. 단일하고 계속된 범의와 피해법익의 동일에서 포괄일죄를 끌어내는 규칙은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "징역 1년, 집행유예 3년 및 보호관찰의 판결을 선고받아" -/
  f1 : w.prior = some .judgment
  /-- [s17] 원문: "그 판결이 2008. 3. 27.에 확정되었다" -/
  f2 : w.priorFinal = some true
  /-- [s17] 원문: "2008. 3. 19. 서울중앙지방법원에서" -/
  f3 : w.ref = some (.factRuling 20080319)
  /-- [s22] 원문: "위 확정판결의 판결선고시 이전에 이루어진 범행인 이 사건 공소사실" -/
  f4 : w.act = some (.stated true)

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : HasFinalForce w ∧ BeforeCutoff w := by
  exact ⟨by simp [HasFinalForce, hf.f1, hf.f2], by simp [BeforeCutoff, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .judgment
    priorFinal := some true
    ref := some (.factRuling 20080319)
    act := some (.stated true)
    coherent := by simp [World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2009Do39
