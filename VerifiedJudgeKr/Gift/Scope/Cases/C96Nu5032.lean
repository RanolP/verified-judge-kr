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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "건축비는 연립주택의 분양대금으로 충당하기로 하여 이를 건축한 후 원고들 등 6인 공유로 보존등기를 마쳤는데" -/
  f1 : w.costFromSales
  /-- [s11] 원문: "이 사건 처분 당시까지 일부가 분양되고 일부가 임대되었으며 이후에도 임대 및 분양이 계속되었음이 인정되는바" -/
  f2 : w.salesOngoing

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "이 사건 건축비의 실제 출자액은 확정되지 않았다" -/
  a1 : ¬ w.contributionFixed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotChargeable w := by
  exact Or.inr (Or.inl (Or.inr (Or.inr (Or.inr ⟨hf.f1, hf.f2, ha.a1⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    costFromSales := True, salesOngoing := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C96Nu5032
