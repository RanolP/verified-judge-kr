import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1995-12-22 선고 94도1519 (교통사고처리특례법위반·도로교통법위반·업무상과실군용물손괴·무단이탈)

원문: precedent-kr `형사/대법원/대법원_1995-12-22_94도1519.md` (sha256 `e57921fdc5e94197…`).
문장 대장: `docs/dui44/ledger/94도1519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C94Do1519

namespace I1

/-!
## 쟁점 94도1519-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s63] 원문: "법리를 오해한 위법이 있으므로 논지는 이유 있다"

**미증명** (no_facts): 법원은 이 사건 승용차가 도로교통법 제2조 제14호의 자동차에 해당한다는 점만 판단해 무죄 부분을 파기했다. 판결문에는 법원이 운전 당시 혈중알코올농도로 인정한 값이 없고('음주운전을 하다가'라고만 적혀 있다), 운전 장소가 도로라는 구절도 없으며 행위일·구법 표기도 없어 OverLimit w와 PlaceOk w가 나오지 않는다. 자동차등 해당과 운전만 부분 증명했다. 일반사면에 따른 면소(s64-s65)는 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m6] 원문: "제107조의2" -/
  f3 : w.penalty = some .art107_2
  /-- [s58] 원문: "이 사건 포니엑셀 승용차가 원동기를 사용하여 운전되는 차로서" -/
  f4 : w.vehicle = some .automobile
  /-- [s69] 원문: "피고인은 음주운전을 하다가 교통사고를 일으켜 피해자에게 상해를 입힌 것임을 알 수 있어" -/
  f5 : w.operation = some .drove

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CoveredVehicle w ∧ Driving w := by
  exact ⟨Or.inl hf.f4, Or.inl hf.f5⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C94Do1519
