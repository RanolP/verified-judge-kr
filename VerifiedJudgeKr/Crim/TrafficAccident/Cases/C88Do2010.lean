import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 1989-05-23 선고 88도2010 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1989-05-23_88도2010.md` (sha256 `2109e5a1da7a0924…`).
문장 대장: `docs/traffic3/ledger/88도2010.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C88Do2010

namespace I1

/-!
## 쟁점 88도2010-1 — hold-out(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s12] 원문: "중앙선침범은 부득이한 것이어서 위 처벌특례의 예외인 중앙선침범에 해당하지 않는다고 판단한원심판결은 정당하다"

**미증명** (no_facts): 규칙상 중앙선 침범 행위는 '계속적인 침범운행을 했거나 부득이한 사유 없이 침범한 경우'다. 부득이한 침범이라는 판단 구절은 있으나, 계속적인 침범운행이 없었다(keptAcross = false)고 말하는 구절이 없다. 확정된 경위('급제동 → 미끄러지며 중앙선 침범 → 그곳에 서 있던 피해자들 충돌')에서 그렇게 미루어 볼 수는 있으나 구절이 직접 말하는 것은 아니므로 전제로 두지 않았다. 처벌불원 의사·보험 가입, 죄명을 말하는 구절도 없어 Barred는 더욱 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고인은 사고차량을 운전하여 번호미망 영업용 차량을 뒤따라 가다가" -/
  f1 : w.accusedDrove = true
  /-- [s12] 원문: "피고인은 사고차량을 운전하여 번호미망 영업용 차량을 뒤따라 가다가" -/
  f2 : w.whileDriving = true
  /-- [s12] 원문: "사고차량이 미끄러지면서 중앙선을 침범하여" -/
  f3 : Line.center ∈ w.crossedLines
  /-- [s12] 원문: "위 처벌특례의 예외인 중앙선침범에 해당하지 않는다고 판단한" -/
  f4 : w.raised = some [.clause .centerline]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "중앙선침범은 부득이한 것이어서" -/
  a1 : w.unavoidable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.keptAcross = false → RaisedGroundsFail w := by
  intro hk
  refine ⟨_, hf.f4, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  cases hm.2.1.2.2 with
  | inl h => simp [hk] at h
  | inr h => exact h ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    crossedLines := [.center]
    raised := some [.clause .centerline]
    unavoidable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C88Do2010
