import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2016-02-18 선고 2014다31806 (설계용역대금등)

원문: precedent-kr `민사/대법원/대법원_2016-02-18_2014다31806.md` (sha256 `d9a8fe574b60408c…`).
문장 대장: `docs/rehab152/ledger/2014다31806.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2014Da31806

namespace I1

/-!
## 쟁점 2014다31806-1 — 검증용(사후 검증)

법원의 결론: 공익채권이다
[s22] 원문: "공익채권자인 원고의 동의가 없는 이상 그 규정이 원고에게 효력이 없다고 판단한 것은 정당하고"

**미증명** (no_facts): 공익채권이 되는 호를 말하는 문장이 없다. 원고를 공익채권자로 전제할 뿐이고, 개시 당시 양쪽 채무가 미이행이었다는 구절(openState)과 관리인이 이행을 선택했다는 구절(elected·noRescission)이 없다. 대가관계 판단(a1)은 이 쟁점에서 다툰 것이기도 하다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고의 사용승인도서 작성의무와 건축물관리대장 도서납품의무 등이 쌍무계약상 대등한 대가관계에 있는 채무로서 주된 의무에 해당한다" -/
  a1 : w.reciprocal

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reciprocal := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2014Da31806
