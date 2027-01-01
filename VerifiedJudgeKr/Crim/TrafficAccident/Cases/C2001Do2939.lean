import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2001-10-09 선고 2001도2939 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2001-10-09_2001도2939.md` (sha256 `8040c146a20977b0…`).
문장 대장: `docs/traffic3/ledger/2001도2939.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2001Do2939

namespace I1

/-!
## 쟁점 2001도2939-1 — 보정용

법원의 결론: 공소를 제기할 수 없다(공소기각 사유)
[s9] 원문: "같은 취지의 원심의 판단은 정당하고, 이와 달리 원심판결에 교통사고처리특례법 제3조 제2항 단서 제6호의 해석을 그르친 위법이 있다는 상고이유는 받아들일 수 없다"

이 판결이 스스로 세운 법리로 증명함: ped_red
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "교통사고처리특례법 제3조 제2항 단서 제6호" -/
  f1 : w.raised = some [.clause .crosswalk]
  /-- [s8] 원문: "횡단을 완료하기 전에 보행신호등이 적색등화로 변경된 후 차량신호등의 녹색등화에 따라서 직진하던 피고인 운전차량에 충격된" -/
  f2 : w.pedLight = .red
  /-- [s8] 원문: "횡단보도를 횡단하기 시작하여 횡단을 완료하기 전에" -/
  f3 : w.pedOnCrosswalk = true
  /-- [s8] 원문: "피고인 운전차량에 충격된" -/
  f4 : w.accusedDrove = true
  /-- [s8] 원문: "보행신호등의 녹색등화가 점멸되고 있는 상태에서 횡단보도를 횡단하기 시작하여" -/
  f5 : w.pedStart = some .flashingGreen

theorem holding (w : World) (hf : Findings w) : RaisedGroundsFail w := by
  refine ⟨_, hf.f1, by simp, ?_⟩
  intro g hg hm
  simp at hg
  subst hg
  have h : ClauseMet w .crosswalk := hm
  exact (h.2.1.1.2.1 hf.f2).1 hf.f5

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .crosswalk]
    pedLight := .red
    pedOnCrosswalk := true
    pedStart := some .flashingGreen }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2001Do2939
