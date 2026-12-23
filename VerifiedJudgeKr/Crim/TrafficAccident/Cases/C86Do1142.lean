import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1986-09-09 선고 86도1142 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1986-09-09_86도1142.md` (sha256 `eae47b2d09fee8a1…`).
문장 대장: `docs/traffic3/ledger/86도1142.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C86Do1142

namespace I1

/-!
## 쟁점 86도1142-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s20] 원문: "교통사고처리특례법 제3조 제2항 제2호 소정의 경우에 해당하지 않는다고 본 원심의 판단은 앞서본 법리에 비추어 수긍할 수 있고"

**미증명** (no_facts): 법원은 법리(s11)를 밝히고 원심이 확정한 사실(s19)을 든 뒤 '제2호 소정의 경우에 해당하지 않는다고 본 원심의 판단은 앞서본 법리에 비추어 수긍할 수 있다'고 결론만 적었다. 이 사건에 관하여 부득이한 사유가 있다(unavoidable)거나 중앙선 침범이 직접 원인이 아니라고 판단한 구절이 따로 없다. 결론 문장에서 그 판단을 거꾸로 끌어내 전제로 받으면 결론을 되풀이하는 것이 된다. 확정된 사실은 오히려 '뒤늦게 발견하고 급정차한 과실', '당황한 나머지 핸들을 급히 과대조작'이어서 사실만으로 부득이한 사유라고 옮길 수도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "교통사고처리특례법 제3조 제2항 제2호 소정의 경우에 해당하지 않는다고 본 원심의 판단" -/
  f1 : w.raised = some [.clause .centerline]
  /-- [s19] 원문: "핸들을 좌측으로 급히 과대조작하는 바람에 그곳 도로의 중앙분리대를 넘어 반대차선으로 미끄러져 들어가게 되었고 그때 마침 반대차선상을 운행하던 피해자 김인근 운전의 대구 1가7200호 자가용 승용차의 전면을 피고인차 앞 밤바부분으로 2차 충격하게 되어" -/
  f2 : w.keptAcross = false
  /-- [s19] 원문: "이 사건 교통사고의 발생지점이 중앙선을 넘어선 지점이기는 하나" -/
  f3 : Line.center ∈ w.crossedLines
  /-- [s19] 원문: "피고인이 봉고승용차를 시속 약 70킬로미터의 속도로 운행하던중" -/
  f4 : w.accusedDrove = true
  /-- [s19] 원문: "피고인이 봉고승용차를 시속 약 70킬로미터의 속도로 운행하던중" -/
  f5 : w.whileDriving = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline]
    crossedLines := [.center] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C86Do1142
