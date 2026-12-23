import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2015-07-09 선고 2014도16051 (특정범죄가중처벌등에관한법률위반(위험운전치사상)·도로교통법위반(음주운전)[혈액 채취에 의한 음주측정 사건])

원문: precedent-kr `형사/대법원/대법원_2015-07-09_2014도16051.md` (sha256 `c8a48f3215b2a41e…`).
문장 대장: `docs/dui44/ledger/2014도16051.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2014Do16051

namespace I1

/-!
## 쟁점 2014도16051-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s20] 원문: "이러한 원심의 판단에는 구 도로교통법 제44조 제2항, 제3항 및 혈액측정 결과의 증거능력 등에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다"

**미증명** (rule_gap): 대법원이 판단한 것은 호흡측정 뒤 동의를 받아 한 혈액 채취의 적법성과 혈액측정 결과(0.239%)의 증거능력이다. 증거능력을 가르는 규칙이 없다. 또 법원은 운전 당시의 혈중알코올농도를 인정하지 않았다. 0.239%는 운전 뒤 채혈한 혈액의 감정치로만 적혀 있어 w.bac으로 옮길 수 없고, OverLimit w가 나오지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고인은 2013. 6. 2. 00:05경 그랜저XG 승용차량을 운전하고" -/
  f1 : w.actDate = some 20130602
  /-- [s15] 원문: "그랜저XG 승용차량을 운전하고" -/
  f2 : w.vehicle = some .automobile
  /-- [s15] 원문: "그랜저XG 승용차량을 운전하고" -/
  f3 : w.operation = some .drove
  /-- [s15] 원문: "편도 4차로 도로의 1차로를 진행하다가" -/
  f4 : w.place = some .road

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Driver w ∧ Std05 w := by
  refine ⟨⟨Or.inl hf.f2, Or.inl hf.f3, Or.inr (Or.inl hf.f4)⟩, ?_⟩
  simp [Std05, byVersion, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20130602
    vehicle := some .automobile
    operation := some .drove
    place := some .road }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2014Do16051
