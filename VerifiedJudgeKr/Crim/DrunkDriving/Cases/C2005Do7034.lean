import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2006-11-23 선고 2005도7034 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2006-11-23_2005도7034.md` (sha256 `5f6be2896754d23a…`).
문장 대장: `docs/dui44/ledger/2005도7034.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2005Do7034

namespace I1

/-!
## 쟁점 2005도7034-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s8] 원문: "같은 취지에서 이 사건 공소사실에 대하여 무죄를 선고한 원심은 정당하다"

이 판결이 스스로 세운 법리로 증명함: unrinsed_breath
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "도로교통법(2005. 5. 31. 법률 제7545호로 전문 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 7545
  /-- [s8] 원문: "호흡측정기에 의한 측정수치가 0.05%로 나타난 이 사건에 있어, 물로 입 안을 헹굴 기회를 달라는 피고인의 요구를 무시한 채로 한 이 사건 호흡측정기에 의한 혈중알코올 농도 측정결과" -/
  f3 : w.bac = some (.unrinsed 50)

theorem holding (w : World) (hf : Findings w) : ¬ DrunkDriving w := by
  refine not_drunk_of_std05 w (by simp [Std03, byVersion, hf.f1, hf.f2]) (not_bacAtLeast w 50 _ hf.f3 ?_)
  exact fun p => absurd p.1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7545
    bac := some (.unrinsed 50) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2005Do7034
