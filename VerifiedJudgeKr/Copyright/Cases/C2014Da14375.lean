import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2014-06-12 선고 2014다14375 (손해배상(지))

원문: precedent-kr `민사/대법원/대법원_2014-06-12_2014다14375.md` (sha256 `dc0e2777eac7e81a…`).
문장 대장: `docs/copyright/ledger/2014다14375.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2014Da14375

namespace I1

/-!
## 쟁점 2014다14375-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s11] 원문: "원심의 위와 같은 판단은 정당하고"
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "그에 관계되는 단어나 구성에 공통되는 부분이 생기는 것은 부득이한 점" -/
  a1 : w.sharedPartsCommonplace
  /-- [s10] 원문: "주어와 술어의 선택, 문장의 완결성 및 구체적인 내용이 서로 달라" -/
  a2 : w.distinctivePartsDiffer

theorem holding (w : World) (ha : Assessments w) : NotInfringes w .reproduction ∧ NotInfringes w .derivativeWork := by
  exact ⟨.notSimilar (.onlyCommonShared ha.a1 ha.a2), .notSimilar (.onlyCommonShared ha.a1 ha.a2)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sharedPartsCommonplace := True
    distinctivePartsDiffer := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2014Da14375
