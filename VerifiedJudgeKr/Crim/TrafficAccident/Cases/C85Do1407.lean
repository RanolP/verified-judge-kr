import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1985-09-10 선고 85도1407 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1985-09-10_85도1407.md` (sha256 `042c12b7be05a30d…`).
문장 대장: `docs/traffic3/ledger/85도1407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C85Do1407

namespace I1

/-!
## 쟁점 85도1407-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s14] 원문: "교통사고처리특례법 제3조 제2항 제2호 소정의 경우에 해당하지 않는다고 본 원심의 판단은 앞서 본 법리에 비추어 수긍할 수 있고"

**미증명** (no_facts): 법원은 법리(s11)를 밝히고 원심이 확정한 사실(s13)을 든 뒤 '제2호 소정의 경우에 해당하지 않는다고 본 원심의 판단은 앞서 본 법리에 비추어 수긍할 수 있다'고 결론만 적었다. 이 사건에 관하여 부득이한 사유가 있다(unavoidable)고 판단한 구절이 따로 없다. 결론 문장에서 그 판단을 거꾸로 끌어내 전제로 받으면 결론을 되풀이하는 것이 된다(불해당은 직접 원인이 아니라는 이유로도 성립할 수 있어 결론 문장이 unavoidable을 말한다고 할 수도 없다). 횡단하는 사람을 피하려고 핸들을 꺾었다는 사실은 있으나 그것이 부득이한 사유인지는 평가이고 사실에서 끌어내는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "교통사고처리특례법 제3조 제2항 제2호 소정의 경우에 해당하지 않는다고 본 원심의 판단" -/
  f1 : w.raised = some [.clause .centerline]
  /-- [s13] 원문: "횡단하는 사람을 뒤늦게 발견하고 이를 피하기 위해 핸들을 급히 좌회전하여 중앙선을 침범하였다가 맞은편에서 달려오던 택시와 충돌하여" -/
  f2 : w.keptAcross = false
  /-- [s13] 원문: "핸들을 급히 좌회전하여 중앙선을 침범하였다가" -/
  f3 : Line.center ∈ w.crossedLines
  /-- [s13] 원문: "피고인이 시내버스를 시속 약 40킬로미터의 속도로 운행하던중" -/
  f4 : w.accusedDrove = true
  /-- [s13] 원문: "피고인이 시내버스를 시속 약 40킬로미터의 속도로 운행하던중" -/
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

end VJK.Crim.TrafficAccident.Cases.C85Do1407
