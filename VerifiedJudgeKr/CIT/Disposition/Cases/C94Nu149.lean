import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1995-06-30 선고 94누149 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-06-30_94누149.md` (sha256 `51c6de14bf542398…`).
문장 대장: `docs/cit67/ledger/94누149.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C94Nu149

namespace I1

/-!
## 쟁점 94누149-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s23] 원문: "법인의 대표자와 달리 취급하여야 할 아무런 이유가 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: receiver_exception
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "대표이사가 관리인으로 선임되어" -/
  f1 : w.position = some .receiver

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "스스로 공익적 수탁자의 지위에서 벗어나" -/
  a1 : w.leftTrusteeRole

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ReceiverRep w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    position := some .receiver
    leftTrusteeRole := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C94Nu149
