import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1977-12-27 선고 77도1308 (수뢰ㆍ허위공문서작성)

원문: precedent-kr `형사/대법원/대법원_1977-12-27_77도1308.md` (sha256 `09cb4947a61b759a…`).
문장 대장: `docs/jeop326/ledger/77도1308.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C77Do1308

namespace I1

/-!
## 쟁점 77도1308-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s19] 원문: "이에 대한 심리를 다하지 아니하고 판단이 실체적인 심리에 들어가 유죄의 판결을 한 원심은 심리미진의 위법"

**미증명** (court_undetermined): 공소취소 뒤에 발견된 다른 중요한 증거가 있는지, 공소취소에 의한 공소기각결정이 확정되었는지를 더 살피라고 파기환송했다(s18). 재기소 요건을 갖추었는지 결론을 내지 않았다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "앞뒤의 공소사실은 동일 범죄 사실이라 할 것이고" -/
  a1 : w.relation = some .sameFact

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    relation := some .sameFact
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C77Do1308
