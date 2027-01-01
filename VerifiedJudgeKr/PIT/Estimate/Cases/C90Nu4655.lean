import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1990-12-26 선고 90누4655 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-12-26_90누4655.md` (sha256 `5586da70ee5da868…`).
문장 대장: `docs/pit80/ledger/90누4655.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C90Nu4655

namespace I1

/-!
## 쟁점 90누4655-1 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지하지 않는다
[s8] 원문: "추계조사방법에 의하여 결정한 것은 위법하다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: other_evidence
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "추계조사방법에 의하여 결정한 것" -/
  f1 : w.estimated = true
  /-- [s8] 원문: "분양계약서, 전세계약서, 공과금영수증들을 빠짐없이 가지고 있고" -/
  f2 : w.otherDocuments = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이들 증빙서류에 의하여 이 사건 과세표준이 되는 소득을 계산할 수 있었던 사실" -/
  a1 : w.computable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DocumentsSuffice w := by
  exact ⟨hf.f1, hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    estimated := true
    otherDocuments := true
    computable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Estimate.Cases.C90Nu4655
