import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2008-12-24 선고 2008마1608 (채권압류및전부명령)

원문: precedent-kr `민사/대법원/대법원_2008-12-24_2008마1608.md` (sha256 `6bbafa4aa18b1d12…`).
문장 대장: `docs/prov288/ledger/2008마1608.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2008Ma1608

namespace I1

/-!
## 쟁점 2008마1608-1 — 보정용

법원의 결론: 집행기간 2주를 넘기지 않았거나 그 제한이 적용되지 않는다
[s7] 원문: "가처분에 대한 재판의 집행기간이 있고 이 사건 가처분의 집행기간이 도과한 후 이 사건 간접강제결정에 기하여 강제집행을 신청하는 것만으로도 신청권의 남용에 해당한다고 판단한 것에는 간접강제에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: joint_compulsion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "부대체적 작위채무의 이행을 명하는 가처분결정과 함께" -/
  f1 : w.measure = some .injunction
  /-- [s7] 원문: "가처분결정과 함께 그 의무위반에 대한 간접강제결정이 동시에 이루어진 경우에도 가처분에 대한 재판의 집행기간이 있고 이 사건 가처분의 집행기간이 도과한 후 이 사건 간접강제결정에 기하여 강제집행을 신청하는 것" -/
  f2 : w.basis = some .jointCompulsion

theorem holding (w : World) (hf : Findings w) : ¬ ExecLate w := by
  simp [ExecLate, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := some .injunction
    basis := some .jointCompulsion }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2008Ma1608
