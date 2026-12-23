import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2026-10-01 선고 2025도16613 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2026-10-01_2025도16613.md` (sha256 `b21a295abaa1bdbd…`).
문장 대장: `docs/dui44/ledger/2025도16613.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2025Do16613

namespace I1

/-!
## 쟁점 2025도16613-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s77] 원문: "이를 증거로 사용하여 이 사건 공소사실을 유죄로 판단한 제1심판결을 그대로 유지한 원심판결에는, 형사소송법 제308조의2가 정하는 ‘위법수집증거의 배제’에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 있다"

**미증명** (rule_gap): 법원은 입헹굼물 제공 절차를 지키지 않고 얻은 호흡측정 결과(0.081%)가 위법수집증거로서 증거능력이 없다는 이유로 유죄 판결을 파기환송했다. 증거능력 판단을 구성요건으로 잇는 규칙이 없다. 판결문에는 법원이 인정한 운전 당시 농도도, 기준치 이상이라고 단정할 수 없다는 판단 구절도 없어(오히려 '이를 대체할 다른 증거가 없기는 하나'라고만 함) ¬ OverLimit w를 전제로 받을 수 없다. 0.081%는 운전 뒤의 측정치이고 증거능력이 부정되어 w.bac로 옮기지 않았다. 행위일(2023. 12. 9.)은 공소사실(s9)과 법령 문장(s25)에만 적혀 있어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로교통법(2024. 12. 3. 법률 제20544호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 20544
  /-- [s46] 원문: "차량 운전석에서 잠들어 있던 피고인을 증거인멸, 도주우려, 2차사고 발생 예방 등을 위해 현행범으로 체포한 후" -/
  f2 : w.inCustody = true
  /-- [s50] 원문: "호흡조사 음주측정기 불대에 숨을 불어넣음으로써 호흡조사 음주측정이 이루어졌으며" -/
  f3 : w.request = some .breathalyzer ∧ w.response = some .complied

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 20544
    inCustody := true
    request := some .breathalyzer
    response := some .complied }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2025Do16613
