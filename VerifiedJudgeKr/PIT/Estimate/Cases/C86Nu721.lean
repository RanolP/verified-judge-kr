import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1987-03-10 선고 86누721 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-03-10_86누721.md` (sha256 `9828ec1e9c790a5a…`).
문장 대장: `docs/pit80/ledger/86누721.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C86Nu721

namespace I1

/-!
## 쟁점 86누721-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s15] 원문: "원심의 법률판단은 앞에서 밝힌 당원의 견해에 입각한 것으로 이 또한 정당하고"

이 판결이 스스로 세운 법리로 증명함: procedure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "동업자권형의 방법에 의하여 원고의 1982년도 총수입액을 추계결정" -/
  f1 : w.estimated = true
  /-- [s14] 원문: "진료기록부 기타 의약품매입세금계산서, 입출금과 대체전표 등을 비치, 기장하고 있었던 사실" -/
  f2 : w.submittedForReview = true
  /-- [s14] 원문: "원고 제시의 제반서류등의 부당성을 지적하고 새로 자료제시를 요구하는등 실지조사의 노력을 다하였다는 흔적도 찾아볼 수 없으므로" -/
  f3 : w.noDefectPointedOut = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "장부들의 일부가 미비 또는 허위라고 볼 증거도 없으려니와" -/
  a1 : w.futilityNotShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ProcedureSkipped w := by
  exact ⟨hf.f1, hf.f2, Or.inl hf.f3, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    estimated := true
    submittedForReview := true
    noDefectPointedOut := true
    futilityNotShown := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C86Nu721
