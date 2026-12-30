import VerifiedJudgeKr.Civil.Seizure.Rules

/-!
# 대법원 1996-06-28 선고 95다45460 (전부금)

원문: precedent-kr `민사/대법원/대법원_1996-06-28_95다45460.md` (sha256 `3927231c86a8920c…`).
문장 대장: `docs/seiz246/ledger/95다45460.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Seizure.Cases.C95Da45460

namespace I1

/-!
## 쟁점 95다45460-1 — 보정용

법원의 결론: 전부명령은 효력이 있다(판결이 판단한 무효 사유가 서지 않는다)
[s17] 원문: "그와 같은 사정만으로는 이 사건 채권압류 및 전부명령이 소론과 같이 무효로 된다고 할 수는 없으므로"

**미증명** (no_facts): 채무자·제3채무자에 대한 송달과 피압류채권의 상태를 말하는 사실 구절이 없다. 구법이 적용되어 확정은 필요 없지만 두 송달은 있어야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 공정증서상의 채권이 소멸하였다고 하더라도 그 후에 이 사건 공정증서에 기초하여 발하여진 이 사건 채권압류 및 전부명령이 무효로 되는 것은 아니라는 이유로 이에 관한 피고의 주장을 배척한 것은 정당하고" -/
  f1 : w.objections = [.execClaimGone]
  /-- [s10] 원문: "이 사건 채권압류 및 전부명령" -/
  f2 : w.order = some .transfer
  /-- [m1] 원문: "구 민사소송법(1990. 1. 13. 법률 제4201호로 개정되기 전의 것) 제563조, 제564조" -/
  f3 : w.oldLaw = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldProcedure w ∧ (∀ o, o ∈ w.objections → Rebutted w o) := by
  refine ⟨Or.inr hf.f3, ?_⟩
  intro o ho
  rw [hf.f1] at ho
  cases List.mem_singleton.mp ho
  exact trivial

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    order := some .transfer
    oldLaw := some true
    objections := [.execClaimGone] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C95Da45460
