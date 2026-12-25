import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2015-08-13 선고 2013다14828 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2015-08-13_2013다14828.md` (sha256 `596ade1d47525e55…`).
문장 대장: `docs/copyright/ledger/2013다14828.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2013Da14828

namespace I1

/-!
## 쟁점 2013다14828-1 — 검증용(사후 검증)

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s19] 원문: "원고의 복제권 등의 효력이 미치는 것은 아니라고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "두 부분의 가락은 현저히 유사하고, 리듬도 유사하다" -/
  f1 : w.partsInEarlierWorks
  /-- [s16] 원문: "두 부분의 가락은 현저히 유사하고, 리듬도 유사하다" -/
  f2 : w.similarityShownForReliance

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "음악저작물에서 일반적으로 사용되는 정도의 것" -/
  a1 : w.restCommonplace
  /-- [s18] 원문: "비교대상1 저작물에 대한 원고의 접근가능성" -/
  a2 : w.accessOpportunity
  /-- [s18] 원문: "새로운 창작성을 더한 정도에는 이르지 아니한 것으로 보인다" -/
  a3 : w.negligibleAddedExpression

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotInfringes w := by
  exact .noWork (.copiedAndCommonplace ha.a2 hf.f2 hf.f1 ha.a3 ha.a1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    partsInEarlierWorks := True
    similarityShownForReliance := True
    accessOpportunity := True
    negligibleAddedExpression := True
    restCommonplace := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2013Da14828
