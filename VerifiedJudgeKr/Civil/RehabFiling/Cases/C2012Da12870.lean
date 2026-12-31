import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2013-10-11 선고 2012다12870 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2013-10-11_2012다12870.md` (sha256 `3a66e3a75f3c3c3e…`).
문장 대장: `docs/rehab152/ledger/2012다12870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2012Da12870

namespace I1

/-!
## 쟁점 2012다12870-1 — 검증용(사후 검증)

법원의 결론: 공익채권이다
[s46] 원문: "휴업수당청구권은 채무자회생법에서 정한 공익채권에 해당한다"

이 판결이 스스로 세운 법리로 증명함: closure_pay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "채무자 회생 및 파산에 관한 법률" -/
  f1 : w.act = .drba
  /-- [s36] 원문: "△△△가 경영상의 이유로 이 사건 대기발령을 한 것" -/
  f2 : w.standby = some true
  /-- [s36] 원문: "피고는 원고들에게 적어도 휴업수당 상당액을 지급할 의무가 있다고" -/
  f3 : w.closureClaim = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "△△△가 경영상의 이유로 이 사건 대기발령을 한 것을 불가항력에 해당한다고 보기 어렵다" -/
  a1 : w.employerFault

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CommonClaim w := by
  refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ?_))))))))))))))
  exact ⟨hf.f2, ha.a1, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba
    standby := some true
    closureClaim := some true
    employerFault := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2012Da12870
