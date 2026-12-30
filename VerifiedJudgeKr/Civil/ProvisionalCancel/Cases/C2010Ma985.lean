import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 대법원 2010-12-30 선고 2010마985 (간접강제)

원문: precedent-kr `민사/대법원/대법원_2010-12-30_2010마985.md` (sha256 `d1bea55c096d2381…`).
문장 대장: `docs/prov288/ledger/2010마985.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2010Ma985

namespace I1

/-!
## 쟁점 2010마985-1 — 보정용

법원의 결론: 집행기간 2주를 넘겼다
[s12] 원문: "그 기간을 지나서 신청된 이 사건 간접강제신청은 부적법하다"

이 판결이 스스로 세운 법리로 증명함: exec_start
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "취지의 이 사건 가처분결정을 발령하여" -/
  f1 : w.basis = some .order
  /-- [s12] 원문: "채무자가 이 사건 가처분결정이 있기 이전부터 이 사건 가처분결정에서 명한 부작위에 위반되는 행위를 계속해 왔으므로" -/
  f2 : w.duty = some .inactionOngoing
  /-- [s11] 원문: "2009. 9. 24. 채권자 및 채무자에게 각 고지된 사실" -/
  f3 : w.notified = some 20090924
  /-- [s11] 원문: "2010. 3. 11.에 이르러서야 이 사건 간접강제결정의 발령을 신청한 사실" -/
  f4 : w.execOn = some 20100311

theorem holding (w : World) (hf : Findings w) : ExecLate w := by
  refine ⟨hf.f1, 20090924, 20100311, ?_, hf.f4, by decide⟩
  simp only [ExecStarts, hf.f2]
  exact hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .order
    duty := some .inactionOngoing
    notified := some 20090924
    execOn := some 20100311 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2010Ma985
