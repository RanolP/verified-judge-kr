import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2017-11-29 선고 2017도9392 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2017-11-29_2017도9392.md` (sha256 `f13a26932dc24bf5…`).
문장 대장: `docs/traffic3/ledger/2017도9392.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2017Do9392

namespace I1

/-!
## 쟁점 2017도9392-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s16] 원문: "교통사고처리 특례법 제3조 제2항 단서 제1호가 정한 ‘도로교통법 제5조에 따른 통행금지를 내용으로 하는 안전표지가 표시하는 지시를 위반하여 운전한 경우’에 해당한다"

이 판결이 스스로 세운 법리로 증명함: roundabout_sign
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피해자에게 상해를 입혔다는 것이다" -/
  f1 : w.charge = .injury
  /-- [s8] 원문: "피고인은 2016. 5. 14. 13:10경 차량을 운전하여" -/
  f2 : w.accidentDate = some 20160514
  /-- [s16] 원문: "교통사고처리 특례법 제3조 제2항 단서 제1호가 정한 ‘도로교통법 제5조에 따른 통행금지를 내용으로 하는 안전표지가 표시하는 지시를 위반하여 운전한 경우’" -/
  f3 : w.raised = some [.clause .sign]
  /-- [s16] 원문: "피고인이 회전교차로에 설치된 회전교차로 표지 및 유도표시에 표시된 화살표의 방향과 반대로 진행한 것" -/
  f4 : SignKind.roundabout ∈ w.disobeyedSigns
  /-- [s9] 원문: "피고인이 운전한 차량이 사고 당시" -/
  f5 : w.accusedDrove = true
  /-- [s9] 원문: "피고인이 운전한 차량이 사고 당시 자동차종합보험에 가입되어 있었다는 이유로" -/
  f6 : ({ kind := .comprehensive } : Policy) ∈ w.policies

theorem holding (w : World) (hf : Findings w) : AnyClauseAct w := by
  exact ⟨.sign, .roundabout, hf.f4, trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accidentDate := some 20160514
    raised := some [.clause .sign]
    disobeyedSigns := [.roundabout]
    policies := [{ kind := .comprehensive }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2017Do9392
