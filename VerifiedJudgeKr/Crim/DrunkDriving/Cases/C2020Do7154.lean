import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2020-08-20 선고 2020도7154 (도로교통법위반(음주측정거부)[개정된 도로교통법 시행 이전 전과를 포함하는 것이 형벌불소급의 원칙에 위반되는지 여부])

원문: precedent-kr `형사/대법원/대법원_2020-08-20_2020도7154.md` (sha256 `e5f6f8a45a2a762b…`).
문장 대장: `docs/dui44/ledger/2020도7154.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2020Do7154

namespace I1

/-!
## 쟁점 2020도7154-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s18] 원문: "원심판결에 도로교통법이나 형벌불소급의 원칙에 관한 법리를 오해하거나 논리와 경험의 법칙에 반하여 자유심증주의의 한계를 벗어난 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: prior_before_law
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고인은 2019. 8. 4. 음주운전을 하였다고 의심할 만한 상당한 이유가 있어 경찰공무원으로부터 3회에 걸쳐 음주측정기에 입김을 불어넣는 방법으로 음주측정에 응할 것을 요구받았는데도" -/
  f1 : w.actDate = some 20190804
  /-- [s16] 원문: "2015. 3. 6. 서울중앙지방법원에서 도로교통법 위반(음주운전)죄 등으로 징역 8개월에 집행유예 3년을 선고받았고, 2017. 3. 30. 서울동부지방법원에서 같은 죄 등으로 징역 6개월을 선고받았다" -/
  f2 : ∃ n, w.priorDrunk = some n ∧ 2 ≤ n
  /-- [s15] 원문: "음주측정기에 입김을 불어넣는 방법으로 음주측정에 응할 것을 요구받았는데도" -/
  f3 : w.request = some .breathalyzer
  /-- [s15] 원문: "음주측정기에 입을 대고 부는 시늉만 하는 방법으로" -/
  f4 : w.response = some .insufficient

theorem holding (w : World) (hf : Findings w) : RepeatSubject w := by
  refine Or.inr ⟨Or.inl ?_, Or.inl ?_⟩
  · simp [Era16037, byVersion, hf.f1]
  · obtain ⟨n, hn, h2⟩ := hf.f2
    exact ⟨n, hn, by omega⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20190804
    priorDrunk := some 2
    request := some .breathalyzer
    response := some .insufficient }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2020Do7154
