import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 광주지방법원 2008-10-09 선고 2008라271 (채권압류및전부명령)

원문: precedent-kr `민사/하급심/광주지방법원_2008-10-09_2008라271.md` (sha256 `e6bea7d16912dbb3…`).
문장 대장: `docs/prov288/ledger/2008라271.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2008Ra271

namespace I1

/-!
## 쟁점 2008라271-1 — 검증용(사후 검증)

법원의 결론: 집행기간 2주를 넘겼다
[s10] 원문: "채권자는 더는 이 사건 가처분을 집행할 수 없게 되었다 할 것이다"

**미증명** (rule_gap): [순환] 가처분과 동시에 한 간접강제결정의 배상금을 압류로 집행한 사안이다. 그 압류신청이 2주 제한을 받는 가처분의 집행인지가 바로 다툰 점이라 basis = order, execOn = 2008. 7. 28.로 받으면 순환이고, 규칙에는 간접강제결정이 독립된 집행권원인 경우의 법리가 없다. 상급심(2008마1608)은 2주 안에 할 필요가 없다고 보아 이 결정을 파기했다. 압류신청일이 기산일부터 2주를 넘었다는 날짜 계산만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "내용의 가처분결정(이하 ‘이 사건 가처분결정’이라 한다)을 한 사실" -/
  f1 : w.measure = some .injunction
  /-- [s9] 원문: "2008. 5. 27. 채권자 대리인 및 채무자 대리인에게 각 송달된 사실" -/
  f2 : w.notified = some 20080527
  /-- [s10] 원문: "간접강제가 가능한 시점인 2008. 6. 2.부터" -/
  f3 : w.needFrom = some 20080602

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ d, w.needFrom = some d ∧ AfterDays d 14 20080728 := by
  exact ⟨20080602, hf.f3, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    measure := some .injunction
    notified := some 20080527
    needFrom := some 20080602 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2008Ra271
