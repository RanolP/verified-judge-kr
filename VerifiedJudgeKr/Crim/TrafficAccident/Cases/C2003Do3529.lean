import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2003-10-23 선고 2003도3529 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2003-10-23_2003도3529.md` (sha256 `33b396b75122a2a6…`).
문장 대장: `docs/traffic3/ledger/2003도3529.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2003Do3529

namespace I1

/-!
## 쟁점 2003도3529-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s11] 원문: "이 사건 공소를 기각하고 말았으니, 거기에는 횡단보도에서의 보행자보호의무에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다고 하지 않을 수 없다"

**미증명** (no_facts): 대법원은 보행등이 없는 횡단보도에서도 보행자보호의무가 있고 인접 교차로의 차량진행신호가 그 의무를 면하게 하지 않는다는 법리만 밝히고 파기환송했다. 피고인이 보행자의 횡단을 방해하거나 위험을 주었다(failedToYield)거나 그 위반이 사고의 직접 원인(directCause)이라고 이 법원이 판단한 구절이 없어 Excluded3·AnyClauseAct를 끌어낼 수 없다. 보호 대상 보행자가 횡단보도를 통행하고 있었다는 부분(PedProtected)만 인정사실에서 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "약 6주간의 치료를 요하는 좌측척골주두골절 등의 상해를 입게 하였다는 것이다" -/
  f1 : w.charge = .injury
  /-- [s7] 원문: "2002. 5. 8. 20:40경" -/
  f2 : w.accidentDate = some 20020508
  /-- [s8] 원문: "교통사고처리특례법 제3조 제2항 단서 제6호의 횡단보도에서의 보행자보호의무 위반" -/
  f3 : w.raised = some [.clause .crosswalk]
  /-- [s8] 원문: "피고인은 당시 위 차량을 운전하여 1차로로 운행중이었는데" -/
  f4 : w.accusedDrove = true
  /-- [s8] 원문: "피고인은 당시 위 차량을 운전하여 1차로로 운행중이었는데" -/
  f5 : w.whileDriving = true
  /-- [s8] 원문: "사고지점은 네거리 교차로에 인접한 횡단보도상으로" -/
  f6 : w.pedOnCrosswalk = true
  /-- [s8] 원문: "보행자신호등은 없었고" -/
  f7 : w.pedLight = .noSignal
  /-- [s8] 원문: "피해자는 피고인 진행방향의 우측에서 길을 건너려고 횡단보도로 뛰어나오다가" -/
  f8 : w.pedMode = .walking
  /-- [s8] 원문: "피고인이 운전한 차량이 자동차종합보험에 가입되어 있는 사실이 인정되므로" -/
  f9 : ({ kind := .comprehensive } : Policy) ∈ w.policies

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : PedProtected w := by
  refine ⟨hf.f6, by simp [hf.f7], ?_⟩
  simp [hf.f8]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accidentDate := some 20020508
    raised := some [.clause .crosswalk]
    pedOnCrosswalk := true
    policies := [{ kind := .comprehensive }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2003Do3529
