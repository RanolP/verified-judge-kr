import VerifiedJudgeKr.CIT.Interest.Rules

/-!
# 대법원 2022-01-27 선고 2017두36045 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2022-01-27_2017두36045.md` (sha256 `3866505175acf659…`).
문장 대장: `docs/cit28/ledger/2017두36045.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Interest.Cases.C2017Du36045

namespace I1

/-!
## 쟁점 2017두36045-1 — 검증용(사후 검증)

법원의 결론: 손금불산입 대상에 해당하지 않는다
[s42] 원문: "건설비 상당의 채권을 보유하고 있음을 전제로 지급이자를 손금불산입하고 인정이자를 익금산입한 부분은 위법하다"

이 판결이 스스로 세운 법리로 증명함: claim_held
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "이 사건 철도역사의 건설비 상당액의 회수를 정당한 사유 없이 지연시켰으므로" -/
  f1 : w.pay = .uncollected

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s41] 원문: "원고가 국가에 대하여 이 사건 철도역사에 관한 건설비 상당의 채권을 보유하고 있다고 볼 수 없다" -/
  a1 : w.claimAbsent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ LoanTarget w := by
  intro h
  exact h.2.2 ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    pay := .uncollected
    claimAbsent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Interest.Cases.C2017Du36045
