import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1996-02-09 선고 94다19501 (노임)

원문: precedent-kr `민사/대법원/대법원_1996-02-09_94다19501.md` (sha256 `1cfcc47d6aa384f1…`).
문장 대장: `docs/overt56/ledger/94다19501.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C94Da19501

namespace I1

/-!
## 쟁점 94다19501-1 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당한다
[s14] 원문: "위 체력단련비나 월동보조비는 모두 소정 근로 또는 총 근로에 대하여 지급하기로 한 금품으로서 정기적, 일률적으로 지급되는 고정적인 임금이라 할 것이므로 통상임금에 속한다고 할 것이다"

**미증명** (other): 순환: 체력단련비와 월동보조비가 통상임금인지가 다툼인데, 소정근로 대가성(forWork)과 고정성(fixedInAdvance)을 말하는 구절은 그 결론 문장뿐이다. 정기성과 일률성만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고들을 포함한 전직원에게 원심판시와 같이" -/
  f1 : w.recipients = some .all
  /-- [s14] 원문: "매년 일정시기에 월 기본급에 대한 일정액을 체력단련비로, 매년 11월에 월 기본급에 대한 일정액을 월동보조비로" -/
  f2 : w.schedule = some .periodic

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Regular w ∧ Uniform w := by
  exact ⟨hf.f2, Or.inl hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipients := some .all
    schedule := some .periodic }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94다19501-2 — hold-out(사후 검증)

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s17] 원문: "그것이 고정적인 임금이라고 할 수 없으므로 통상임금에 속한다고 할 수 없다"

**미증명** (rule_conflict): 옛 법리다. 이 판결은 휴직자 등에게 근무일수에 따라 일할 지급한다는 규정을 고정성을 부정하는 근거로 들었으나, 규칙(Fixed)은 기준급여의 일정 비율로 정한 상여금을 퇴직자 등에게도 근무일수에 비례해 지급하면 고정성이 있다고 한 2012다89399를 따른다. 옮긴 사실에 규칙을 적용하면 소정근로 대가성, 정기성, 고정성이 모두 선다. 실제 근무성적에 따라 달라진다는 구절(variesWithActual)은 다툰 점에 대한 법원의 평가여서 전제로 받으면 순환이다. 종래 법리가 적용되는 때라는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "매년 3월, 6월, 9월, 12월의 보수지급일에 각각" -/
  f1 : w.schedule = some .periodic
  /-- [s17] 원문: "근무일수를 근거로 일할계산하여 지급하도록 규정되어 있는 점" -/
  f2 : w.proRata = some true
  /-- [s17] 원문: "상여금 지급일 현재 기본급의 100%를 지급하는 것이나" -/
  f3 : w.basePayShare = some true
  /-- [s4] 원문: "1994. 2. 4. 선고 92나4569 판결" -/
  f4 : w.lowerRuling = some 19940204
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.parallel = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : OldDoctrine w := by
  exact ⟨Or.inr ⟨_, hf.f4, by decide⟩, by simp [hf.f5]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    schedule := some .periodic
    proRata := some true
    basePayShare := some true
    lowerRuling := some 19940204 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 94다19501-3 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s70] 원문: "원고들의 시간외 근무수당을 산정한 것은 시간외 근로 및 그 수당에 관한 법리를 오해한 나머지 심리를 다하지 아니한 잘못이 있다 할 것이므로"

**미증명** (court_undetermined): 1일 8시간, 1주 44시간 안의 부분은 할증임금을 줄 시간외근로가 아니라고 했으나(s58-s62), 원고들의 시간외근무에 그런 부분이 들어 있는지는 가능성만 말하고 심리하도록 파기환송했다. 실제 시간 수도 없다.
-/

end I3

namespace I4

/-!
## 쟁점 94다19501-4 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s79] 원문: "휴일근로수당 및 월차휴가수당의 산정에 관한 법리를 오해하여 판결에 영향을 미친 위법을 저질렀다 할 것이므로"

**미증명** (court_undetermined): 휴일근로수당은 실제로 근로한 시간을 기초로 산정해야 한다고만 하고, 휴일근무가 동절기(1일 7시간)에 있었는지를 심리하도록 파기환송했다. 규칙에도 휴일근로수당의 금액 산정이 없다.
-/

end I4

end VJK.Labor.OvertimeLeave.Cases.C94Da19501
