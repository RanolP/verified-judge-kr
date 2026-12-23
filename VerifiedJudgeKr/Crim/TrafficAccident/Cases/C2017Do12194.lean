import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2017-12-22 선고 2017도12194 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2017-12-22_2017도12194.md` (sha256 `5f9eb448bdd60b0d…`).
문장 대장: `docs/traffic3/ledger/2017도12194.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2017Do12194

namespace I1

/-!
## 쟁점 2017도12194-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "피고인의 행위가 교통사고처리 특례법 제3조 제2항 단서 제1호에서 규정한 ‘신호를 위반하여 운전한 경우’에 해당하는지를 판단하였어야 한다"

**미증명** (court_undetermined): 대법원은 긴급자동차라도 교통안전에 특히 주의하여 통행하였는지를 심리한 뒤 신호위반(단서 제1호) 해당 여부를 판단해야 한다며 심리 미진으로 파기환송했다. 신호위반 여부도 공소제기의 적법 여부도 정하지 않았다. 적색점멸 신호에서 일시정지하지 않은 사실과 긴급자동차 특례는 어휘에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "각각 상해를 입게 하였다는 것이다" -/
  f1 : w.charge = .injury
  /-- [s7] 원문: "경찰관인 피고인이 2015. 6. 15. 23:52경" -/
  f2 : w.accidentDate = some 20150615
  /-- [s13] 원문: "교통사고처리 특례법 제3조 제2항 단서 제1호에서 규정한 ‘신호를 위반하여 운전한 경우’에 해당하는지" -/
  f3 : w.raised = some [.clause .signal]
  /-- [s8] 원문: "피고인이 위 사고 당시 강도범인 검거 등 범죄수사 및 그 밖의 긴급한 경찰업무 수행을 위하여 이 사건 승합차의 사이렌을 울리고 경광등을 켠 상태로 운전하였으므로" -/
  f4 : w.accusedDrove = true
  /-- [s8] 원문: "피고인이 위 사고 당시 강도범인 검거 등 범죄수사 및 그 밖의 긴급한 경찰업무 수행을 위하여 이 사건 승합차의 사이렌을 울리고 경광등을 켠 상태로 운전하였으므로" -/
  f5 : w.whileDriving = true
  /-- [s8] 원문: "이 사건 승합차가 사고 당시 자동차종합보험에 가입되어 있었고" -/
  f6 : ({ kind := .comprehensive } : Policy) ∈ w.policies
  /-- [s8] 원문: "피해자들이 피고인의 처벌을 원하지 않는다는 의사를 명시적으로 표시하였다" -/
  f7 : ∃ v, v ∈ w.waivers ∧ v.who = .victim

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accidentDate := some 20150615
    raised := some [.clause .signal]
    policies := [{ kind := .comprehensive }]
    waivers := [{ who := .victim, stage := .beforeFirstJudgment }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2017Do12194
