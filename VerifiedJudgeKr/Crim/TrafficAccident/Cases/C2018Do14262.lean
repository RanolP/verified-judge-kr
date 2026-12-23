import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2018-12-27 선고 2018도14262 (교통사고처리특례법위반(치상)·도로교통법위반[신호등의 ‘황색의 등화’와 신호 위반이 문제되는 사건])

원문: precedent-kr `형사/대법원/대법원_2018-12-27_2018도14262.md` (sha256 `f3cbd5480e20357c…`).
문장 대장: `docs/traffic3/ledger/2018도14262.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2018Do14262

namespace I1

/-!
## 쟁점 2018도14262-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s12] 원문: "피고인이 황색의 등화를 보고서도 교차로 직전에 정지하지 않았다면 신호를 위반하였다고 봄이 타당하다"

**미증명** (no_facts): 판결문 본문에 공소사실의 죄명(치상)을 말하는 구절이 없고(사건명에만 있다), 신호위반이 사고의 직접 원인이라는 구절도 없어 Excluded3를 끌어낼 수 없다. 법원이 판단한 것은 신호위반 해당뿐인데, 황색 등화에 정지하지 않고 교차로에 진입한 사실(s11)은 어휘에 없어(ranRed는 적색 등화만) 평가 술어 signalViolated 하나로만 받을 수 있다. 그것만으로 AnyClauseAct를 증명하면 판단 전제를 되풀이하는 것이어서 미증명으로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고인은 2016. 12. 11. 09:50경" -/
  f1 : w.accidentDate = some 20161211
  /-- [s11] 원문: "렉스턴 승용차량을 운전하여" -/
  f2 : w.accusedDrove = true
  /-- [s11] 원문: "직진 주행하여 위 교차로에 진입했다가 피고인 진행방향 오른쪽에서 왼쪽으로 주행하던 견인차량을 들이받은 사실" -/
  f3 : w.whileDriving = true
  /-- [s12] 원문: "신호를 위반하였다고 봄이 타당하다" -/
  f4 : w.raised = some [.clause .signal]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고인이 황색의 등화를 보고서도 교차로 직전에 정지하지 않았다면 신호를 위반하였다고 봄이 타당하다" -/
  a1 : w.signalViolated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accidentDate := some 20161211
    raised := some [.clause .signal]
    signalViolated := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2018Do14262
