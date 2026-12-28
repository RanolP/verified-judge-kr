import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 2005-04-15 선고 2004다70024 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_2005-04-15_2004다70024.md` (sha256 `a84f4645114d51c4…`).
문장 대장: `docs/seiz246/ledger/2004다70024.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C2004Da70024

namespace I1

/-!
## 쟁점 2004다70024-1 — 검증용(사후 검증)

법원의 결론: 전부명령은 효력이 있다
[s10] 원문: "이 사건 공사대금채권에 관하여 채권압류 및 전부명령을 받아 그것이 적법하게 확정됨으로써 법률상 원인 없이 이 사건 공사대금채권을 취득하였다고 판단하여"

**미증명** (no_facts): 전부명령이 제3채무자(거제시)에게 송달되었다는 구절이 없어 ServedThird가 서지 않는다. 확정되었다는 구절만 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 공사대금채권에 관하여 채권압류 및 전부명령을 받아 그것이 적법하게 확정됨으로써" -/
  f1 : w.final = some true
  /-- [s9] 원문: "당시 소외 6 회사는 소외 거제시에 대한 이 사건 공사대금채권 외에 별다른 재산이 없었던 사실" -/
  f2 : w.claim = some .present ∨ w.claim = some .conditional
  /-- [s10] 원문: "피고가 위와 같이 무효인 약속어음 발행행위에 의하여 작성된 집행증서에 터잡아" -/
  f3 : w.objections = [.execClaimGone]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Settled w ∧ ClaimFit w ∧ (∀ o, o ∈ w.objections → Rebutted w o) := by
  refine ⟨Or.inl hf.f1, hf.f2.elim Or.inl (fun h => Or.inr (Or.inl h)), ?_⟩
  intro o ho
  rw [hf.f3] at ho
  cases List.mem_singleton.mp ho
  exact trivial

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    final := some true
    claim := some .present
    objections := [.execClaimGone] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C2004Da70024
