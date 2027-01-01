import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1995-12-08 선고 95도1928 (교통사고처리특례법위반·도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_1995-12-08_95도1928.md` (sha256 `406ae8a28f771f4b…`).
문장 대장: `docs/traffic3/ledger/95도1928.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C95Do1928

namespace I1

/-!
## 쟁점 95도1928-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s19] 원문: "교통사고처리특례법 제3조 제2항 단서 제1호가 정하는 신호위반 사고를 일으킨 것으로 볼 수밖에 없다 할 것임에도 불구하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 피해자에게 약 4주간의 치료를 요하는 늑골골절상 등을 입게 한 사실" -/
  f1 : w.charge = .injury
  /-- [s9] 원문: "교통사고처리특례법 제3조 제2항 단서 제1호 소정의 '도로교통법 제5조의 규정에 의한 신호기의 신호가 표시하는 지시에 위반하여 운전'한 경우에 해당하는지에 관하여 보면" -/
  f2 : w.raised = some [.clause .signal]
  /-- [s8] 원문: "이 사건 당시 피고인은 전남 6자1061호 시외버스를 운전하고" -/
  f3 : w.accusedDrove = true
  /-- [s8] 원문: "피고인 운전차량 앞 범퍼 부분으로 위 피해자 운전차량 우측 옆 부분을 충격하여" -/
  f4 : w.whileDriving = true
  /-- [s8] 원문: "위 차량신호기의 정지신호를 위반한 채 위 횡단보도 및 위 교차로 입구의 정지선을 그대로 지나쳐 교차로에 진입함으로써" -/
  f5 : w.ranRed = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건 교차로를 통과하는 모든 차량들에 관한 지시를 표시하는 신호기라고 보지 않을 수 없다" -/
  a1 : w.signalForPath

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : AnyClauseAct w := by
  exact ⟨.signal, Or.inr (Or.inl ⟨hf.f5, ha.a1⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .signal]
    ranRed := true
    signalForPath := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C95Do1928
