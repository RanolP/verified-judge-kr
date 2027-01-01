import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2023-07-17 선고 2021도11126 (교통사고처리특례법위반(치상)[성년후견인이 의사무능력인 피해자를 대리하여 처벌불원의사를 결정할 수 있는지 여부])

원문: precedent-kr `형사/대법원/대법원_2023-07-17_2021도11126.md` (sha256 `319e152046ad2a0b…`).
문장 대장: `docs/traffic3/ledger/2021도11126.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2021Do11126

namespace I1

/-!
## 쟁점 2021도11126-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s89] 원문: "피해자의 성년후견인이 피해자를 대리하여 처벌불원 의사표시를 하거나 처벌을 희망하는 의사표시를 철회하는 것은 허용되지 않는다고 본 원심의 판단에 반의사불벌죄에서 처벌불원의사에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: waiver_guardian
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "공소외 2는 피고인 측으로부터 합의금을 수령한 후 제1심 판결선고 전인 2020. 11. 10. 제1심법원에 "피해자는 4,000만 원을 지급받고 피고인의 형사처벌을 원하지 않는다."라는 내용의 서면을 제출하였다" -/
  f1 : w.waivers = [({ who := .guardianOfAdult, stage := .beforeFirstJudgment } : Waiver)]
  /-- [s11] 원문: "업무상 과실로 피해자에게 열린 두개 내 상처가 없는 미만성 뇌손상 등의 중상해를 입게 하였다" -/
  f2 : w.charge = .injury
  /-- [s10] 원문: "2018. 11. 19." -/
  f3 : w.accidentDate = some 20181119
  /-- [s14] 원문: "피해자는 제1심 변론종결일 무렵인 2020. 9. 21.경까지도 의식을 회복하지 못하였다" -/
  f4 : w.victimUnconscious = true
  /-- [s10] 원문: "공소외 1(남, 69세)" -/
  f5 : w.victimAdult = true

theorem holding (w : World) (hf : Findings w) : ¬ Consented w := by
  intro ⟨v, _, _, _, hw⟩
  rcases hw with ⟨_, h⟩ | ⟨_, _, h⟩ <;> exact h ⟨hf.f4, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    waivers := [{ who := .guardianOfAdult, stage := .beforeFirstJudgment }]
    accidentDate := some 20181119
    victimUnconscious := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2021Do11126
