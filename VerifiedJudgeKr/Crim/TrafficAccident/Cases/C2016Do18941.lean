import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2017-01-25 선고 2016도18941 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2017-01-25_2016도18941.md` (sha256 `7402d73e56add669…`).
문장 대장: `docs/traffic3/ledger/2016도18941.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2016Do18941

namespace I1

/-!
## 쟁점 2016도18941-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s12] 원문: "이 사건 사고가 중앙선 침범 사고에 해당하지 않는다고 한 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: uturn_zone
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피해자에게 약 2주간의 치료를 요하는 우측 견관절부 염좌 등의 상해를 입게 하였다" -/
  f1 : w.charge = .injury
  /-- [s10] 원문: "이 사건 사고가 교통사고처리 특례법이 규정한 중앙선 침범 사고라는 검사의 주장" -/
  f2 : w.raised = some [.clause .centerline]
  /-- [s9] 원문: "피고인이 2015. 6. 15. 22:15경" -/
  f3 : w.accidentDate = some 20150615
  /-- [s11] 원문: "피고인이 유턴을 상시 허용하는 안전표지에 따라 유턴허용구역 내에서 흰색 점선인 표시선을 넘어 유턴한 행위" -/
  f4 : w.crossedLines = [.uTurnZoneDotted]
  /-- [s11] 원문: "피고인이 유턴을 상시 허용하는 안전표지에 따라 유턴허용구역 내에서 흰색 점선인 표시선을 넘어 유턴한 행위" -/
  f5 : w.accusedDrove = true
  /-- [s10] 원문: "이 사건 사고는 피고인이 유턴 허용 지점에서 유턴을 함에 있어서 지켜야 할 업무상 주의의무를 게을리한 과실로 인하여 발생한 것" -/
  f6 : w.whileDriving = true

theorem holding (w : World) (hf : Findings w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f2, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  have h := hm.2.1.1
  simp [hf.f4] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .centerline]
    accidentDate := some 20150615
    crossedLines := [.uTurnZoneDotted] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2016Do18941
