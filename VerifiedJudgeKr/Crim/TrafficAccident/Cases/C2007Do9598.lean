import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2009-05-14 선고 2007도9598 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_2009-05-14_2007도9598.md` (sha256 `70766735c27de7ae…`).
문장 대장: `docs/traffic3/ledger/2007도9598.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2007Do9598

namespace I1

/-!
## 쟁점 2007도9598-1 — 보정용

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s11] 원문: "이러한 원심의 판단에는 도로교통법 제27조 제1항에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (no_facts): 대법원은 녹색 점멸 중 횡단보도를 통행하는 보행자도 보호 대상이라는 법리로 원심을 파기했을 뿐, 피고인이 일시정지하지 않는 등 보행자 보호의무를 위반했다는 판단(failedToYield)과 그 위반이 사고의 직접 원인이라는 판단(directCause)을 말하는 구절이 없다(환송 후 심리할 사항이다). 피해자가 걸어서 건넜는지(pedMode)를 적은 구절도 없어 PedProtected 전체가 아니라 횡단보도 위에 있었고 보행신호가 적색이 아니었다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피해자를 운전차량으로 충격하여 상해를 입힌 피고인" -/
  f1 : w.charge = .injury
  /-- [s11] 원문: "피해자를 운전차량으로 충격하여 상해를 입힌 피고인" -/
  f2 : w.accusedDrove = true
  /-- [s11] 원문: "피해자를 운전차량으로 충격하여 상해를 입힌 피고인" -/
  f3 : w.whileDriving = true
  /-- [s11] 원문: "녹색등화의 점멸신호 중에 횡단보도를 통행하던 피해자" -/
  f4 : w.pedOnCrosswalk = true
  /-- [s11] 원문: "녹색등화의 점멸신호 중에 횡단보도를 통행하던 피해자" -/
  f5 : w.pedLight = .flashingGreen
  /-- [s11] 원문: "이 사건 교통사고가 교통사고처리 특례법 제3조 제2항 제6호 해당하지 않고" -/
  f6 : w.raised = some [.clause .crosswalk]

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.pedOnCrosswalk = true ∧ w.pedLight ≠ .red := by
  exact ⟨hf.f4, by simp [hf.f5]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    raised := some [.clause .crosswalk]
    pedOnCrosswalk := true
    pedLight := .flashingGreen }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2007Do9598
