import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1985-10-22 선고 84누788 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-10-22_84누788.md` (sha256 `e4d841daa42197c4…`).
문장 대장: `docs/pit80/ledger/84누788.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C84Nu788

namespace I1

/-!
## 쟁점 84누788-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s12] 원문: "피고의 이 사건 추계조사결정은 그 요건을 갖추지 아니한 경우이어서 위법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: procedure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고의 이 사건 추계조사결정" -/
  f1 : w.estimated = true
  /-- [s8] 원문: "금전출납부 및 설계대장만을 기장하여 왔을" -/
  f2 : w.submittedForReview = true
  /-- [s8] 원문: "피고가 원고에게 그 제시자료의 부당성을 지적하고 새로운 자료의 제시를 요구한 사실이 있음에 대한 아무런 주장 입증이 없을" -/
  f3 : w.noDefectPointedOut = true

theorem holding (w : World) (hf : Findings w) : (¬ w.futilityClear → ProcedureSkipped w) := by
  intro h
  exact ⟨hf.f1, hf.f2, Or.inl hf.f3, h⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    estimated := true
    submittedForReview := true
    noDefectPointedOut := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C84Nu788
