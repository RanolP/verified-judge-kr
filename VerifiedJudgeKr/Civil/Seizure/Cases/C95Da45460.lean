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

법원의 결론: 전부명령은 효력이 있다
[s17] 원문: "그와 같은 사정만으로는 이 사건 채권압류 및 전부명령이 소론과 같이 무효로 된다고 할 수는 없으므로"

**미증명** (no_facts): 채무자·제3채무자에 대한 송달, 확정, 신청일·명령일, 피압류채권의 상태를 말하는 사실 구절이 없다. 1990. 1. 13. 개정 전의 민사소송법을 적용했다는 말(s9)은 있으나 날짜가 없어 OldProcedure로 옮길 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 공정증서상의 채권이 소멸하였다고 하더라도 그 후에 이 사건 공정증서에 기초하여 발하여진 이 사건 채권압류 및 전부명령이 무효로 되는 것은 아니라는 이유로 이에 관한 피고의 주장을 배척한 것은 정당하고" -/
  f1 : w.objections = [.execClaimGone]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ o, o ∈ w.objections → Rebutted w o := by
  intro o ho
  rw [hf.f1] at ho
  cases List.mem_singleton.mp ho
  exact trivial

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    objections := [.execClaimGone] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Seizure.Cases.C95Da45460
