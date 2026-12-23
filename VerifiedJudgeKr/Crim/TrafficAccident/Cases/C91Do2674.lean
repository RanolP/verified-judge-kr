import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1992-10-13 선고 91도2674 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1992-10-13_91도2674.md` (sha256 `3b98744d6f52d143…`).
문장 대장: `docs/traffic3/ledger/91도2674.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C91Do2674

namespace I1

/-!
## 쟁점 91도2674-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s8] 원문: "원심의 인정 판단은 정당한 것으로 수긍이 되고, 거기에 채증법칙을 위배하여 사실을 오인한 위법은 없다"

**미증명** (no_facts): 단서 제1호 전단(신호위반) 불해당을 끌어내려면 신호위반이 없었다는 인정·판단(¬ signalViolated, ranRed = false)이나 직접 원인이 아니라는 판단이 있어야 한다. 판결문에는 '공소사실에 부합하는 증거들을 믿을 수 없다고 배척'했고 '횡단보도에 진입할 당시 차량운행용 신호기에 황색등이 들어와 있었음을 인정할 증거도 없다'는 원심 판단이 정당하다는 구절뿐이다(증명 부족). 신호위반이 없었다고 인정하거나 판단한 구절이 아니어서 전제로 옮기지 않았다('인정할 증거가 없다'를 = false로 옮길지는 rules_notes 약속 1이 정하지 않았다). 피고인의 운전, 공소사실의 죄명, 처벌불원·보험을 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "교통사고처리특례법 제3조 제2항(단서) 제1호 위반사실을 들어 공소가 제기되었음은 공소장 기재 그 자체에 의하여 명백하므로" -/
  f1 : w.raised = some [.clause .signal]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91도2674-2 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s16] 원문: "같은 조항(단서) 제6호의 위반 여부까지 판단할 수 없다고 한 것은 정당하고"

**미증명** (rule_gap): 법원이 판단한 것은 '공소장이 제1호 위반사실을 들었으므로 제6호 위반 여부까지는 판단할 수 없다'는 심판 범위뿐이다. 이 법리는 규칙에서 Barred·RaisedGroundsFail이 raised에 든 사유만 보는 꼴로 들어 있을 뿐, 허용 목표 가운데 '공소장이 들지 않은 사유는 심판 대상이 아니다'만 말하는 것이 없다. Barred·RaisedGroundsFail은 제1호 불해당(쟁점 1, 미증명)이 있어야 하고 처벌불원·보험을 말하는 구절도 없다. 제6호가 문제 된 사유 목록에 없다는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "교통사고처리특례법 제3조 제2항(단서) 제1호 위반사실을 들어 공소가 제기되었음은 공소장 기재 그 자체에 의하여 명백하므로" -/
  f1 : w.raised = some [.clause .signal]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∀ gs, w.raised = some gs → Ground.clause .crosswalk ∉ gs := by
  intro gs h
  rw [hf.f1] at h
  cases h
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.TrafficAccident.Cases.C91Do2674
