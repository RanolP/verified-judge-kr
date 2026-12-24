import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2014-03-13 선고 2013도12430 (명예훼손·사자명예훼손)

원문: precedent-kr `형사/대법원/대법원_2014-03-13_2013도12430.md` (sha256 `7b60247357a92ec5…`).
문장 대장: `docs/defamation/ledger/2013도12430.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2013Do12430

namespace I1

/-!
## 쟁점 2013도12430-1 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s45] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 발언 청중·공연성, 명예훼손 내용, 고의를 인정하는 구절이 법원 판단에 없다(청중은 공소사실 요지에만 있다). 그래서 제308조 요건을 채울 수 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "원심의 판단은 수긍할 수 있고" -/
  a1 : w.falsityProven
  /-- [s45] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고" -/
  a2 : w.knewFalse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := True
    knewFalse := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2013Do12430
