import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 1997-03-28 선고 96누5032 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-03-28_96누5032.md` (sha256 `70c6c2ce7c6f0686…`).
문장 대장: `docs/gift2/ledger/96누5032.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C96Nu5032

namespace I1

/-!
## 쟁점 96누5032-1 — hold-out(사후 검증)

법원의 결론: 과세할 수 없다
[s12] 원문: "원고들에게 증여한 것이라 할 수 없다고 한 원심의 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: unsettled_contribution
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건축비의 실제 출자액은 확정되지 않았다" -/
  a1 : w.contributionUnsettled

theorem holding (w : World) (ha : Assessments w) : NotChargeable w := by
  exact Or.inr (Or.inl (Or.inr (Or.inr (Or.inr ha.a1))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    contributionUnsettled := True }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C96Nu5032
