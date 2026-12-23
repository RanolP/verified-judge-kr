import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1986-07-22 선고 86도76 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1986-07-22_86도76.md` (sha256 `90d61ce3b33d0f10…`).
문장 대장: `docs/traffic3/ledger/86도76.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C86Do76

namespace I1

/-!
## 쟁점 86도76-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s13] 원문: "교통사고처리특례법 제3조 제2항 단서 제2호 전단의 경우에 해당하지 아니한다고 한 원심의 판단은 앞에서 본 법리에 비추어 수긍할수 있다"

**미증명** (no_facts): 법원은 법리(s11)를 밝히고 원심이 확정한 사실(s12)을 든 뒤 '제2호 전단의 경우에 해당하지 아니한다고 한 원심의 판단은 앞에서 본 법리에 비추어 수긍할수 있다'고 결론만 적었다. 이 사건에 관하여 부득이한 사유가 있다(unavoidable)고 판단한 구절이 따로 없다. 결론 문장에서 그 판단을 거꾸로 끌어내 전제로 받으면 결론을 되풀이하는 것이 된다. 얼음이 언 내리막길에서 미끄러져 침범했다는 사실은 있으나 그것이 부득이한 사유인지는 평가이고 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "교통사고처리특례법 제3조 제2항 단서 제2호 전단의 경우에 해당하지 아니한다고 한 원심의 판단" -/
  f1 : w.raised = some [.clause .centerline]
  /-- [s12] 원문: "차가 미끄러지면서 중앙선을 침범하게 되었고 그때 마침 맞은 편에서 버스가 오는 것을 발견하고 급제동조치를 취하였으나 피고인의 차가 회전하면서 버스를 충격하였다는 것이므로" -/
  f2 : w.keptAcross = false
  /-- [s12] 원문: "차가 미끄러지면서 중앙선을 침범하게 되었고" -/
  f3 : Line.center ∈ w.crossedLines
  /-- [s12] 원문: "피고인이 포니화물차를 운전하여 시속 20키로미터로 운행하던중" -/
  f4 : w.accusedDrove = true
  /-- [s12] 원문: "피고인이 포니화물차를 운전하여 시속 20키로미터로 운행하던중" -/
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

end VJK.Crim.TrafficAccident.Cases.C86Do76
