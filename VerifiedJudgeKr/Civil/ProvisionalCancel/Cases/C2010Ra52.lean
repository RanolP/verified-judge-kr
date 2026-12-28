import VerifiedJudgeKr.Civil.ProvisionalCancel.Rules

/-!
# 광주고등법원 2010-06-08 선고 2010라52 (간접강제)

원문: precedent-kr `민사/하급심/광주고등법원_2010-06-08_2010라52.md` (sha256 `08cedc796f259870…`).
문장 대장: `docs/prov288/ledger/2010라52.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ProvisionalCancel.Cases.C2010Ra52

namespace I1

/-!
## 쟁점 2010라52-1 — 검증용(사후 검증)

법원의 결론: 집행기간 2주를 넘겼다
[s22] 원문: "이러한 간접강제신청은 그 집행기간을 넘긴 것으로서 부적법하다"

**미증명** (no_facts): 위반이 고지 전부터 계속된 것인지 고지 뒤에 시작된 것인지를 이 결정이 말하지 않고(송달받은 날부터 불이행이라고만 함), 고지 전부터였다면 필요한 채권자 고지일도 없다(채무자 송달일만 있음). 위반한 날부터 2주를 넘겨 신청한 것까지만 증명된다. 상급심(2010마985)은 고지 전부터 위반이 계속됐다고 보았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "취지의 가처분결정(이하 ‘이 사건 가처분결정’이라 한다)을 발령하였으며" -/
  f1 : w.basis = some .order
  /-- [s22] 원문: "이 사건 가처분결정이 채무자에게 단순한 부작위를 명하는 임시의 지위를 정하기 위한 가처분에 해당함이 분명하고, 채무자가 이 사건 가처분결정을 송달받은 2009. 9. 24.로부터 그 의무를 이행하지 아니하였음" -/
  f2 : w.duty = some .inactionOngoing ∨ w.duty = some .inactionLater
  /-- [s22] 원문: "2009. 9. 24.로부터 그 의무를 이행하지 아니하였음은 당사자 사이에서 다툼이 없으므로" -/
  f3 : w.needFrom = some 20090924
  /-- [s22] 원문: "2010. 3. 11.에야 이 사건 간접강제신청을 하였는바" -/
  f4 : w.execOn = some 20100311

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (∃ d x, w.needFrom = some d ∧ w.execOn = some x ∧ AfterDays d 14 x) ∧ (w.duty = some .inactionLater → ExecLate w) := by
  refine ⟨⟨20090924, 20100311, hf.f3, hf.f4, by decide⟩, fun h => ⟨hf.f1, 20090924, 20100311, ?_, hf.f4, by decide⟩⟩
  simp only [ExecStarts, h]
  exact hf.f3

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .order
    needFrom := some 20090924
    execOn := some 20100311
    duty := some .inactionLater }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ProvisionalCancel.Cases.C2010Ra52
