import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2002-08-27 선고 2001다71699 (전부금)

원문: precedent-kr `민사/대법원/대법원_2002-08-27_2001다71699.md` (sha256 `fd9415105c9d1d83…`).
문장 대장: `docs/seiz246/ledger/2001다71699.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2001Da71699

namespace I1

/-!
## 쟁점 2001다71699-1 — 보정용

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s10] 원문: "양도금지의 특약이 있는 채권이라도 압류 및 전부명령에 따라 이전될 수 있고"

**미증명** (no_facts): 전부명령이 확정되었다는 구절이 없다(제3채무자인 피고에게 송달된 사실만 있다). 송달 당시 임대차가 끝났는지 등 채권의 상태를 말하는 구절도 없다. 그래서 Perfected의 Settled와 ClaimFit이 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "채권압류및전부명령을 받아 그 명령이 피고에게 송달되었는 데" -/
  f1 : w.thirdServed = some true
  /-- [s8] 원문: "피고로부터 피고 경영의 ○○○○병원 내 영안실을 임차보증금 5억 4,900만 원에 임차하였고" -/
  f2 : w.hasBasis = some true
  /-- [s8] 원문: "위 임차보증금 중 2억 원 반환채권에 대한 채권압류및전부명령을 받아" -/
  f3 : w.seized = some 200000000
  /-- [s10] 원문: "원심이 이 사건 임차보증금반환채권이 양도하지 못하는 것인지 여부와 원고가 이를 알고 있었는지 여부에 관하여 판단을 하지 아니하였다고 하더라도 판결 결과에 영향이 없다" -/
  f4 : w.objections = [.noAssignClause]
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.rectified = none
  /-- [s8] 원문: "채권압류및전부명령을 받아" -/
  f6 : w.order = some .transfer

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ServedThird w ∧ (∀ o, o ∈ w.objections → Rebutted w o) := by
  refine ⟨Or.inr ⟨by simp [hf.f5], hf.f1⟩, ?_⟩
  intro o ho
  rw [hf.f4] at ho
  cases List.mem_singleton.mp ho
  exact trivial

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    thirdServed := some true
    hasBasis := some true
    seized := some 200000000
    objections := [.noAssignClause] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2001Da71699
