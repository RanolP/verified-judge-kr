import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2023-12-28 선고 2020도6417 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2023-12-28_2020도6417.md` (sha256 `10ba9a61d10930ed…`).
문장 대장: `docs/dui44/ledger/2020도6417.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2020Do6417

namespace I1

/-!
## 쟁점 2020도6417-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s28] 원문: "이 사건 공소사실을 무죄로 본 원심의 판단에 논리와 경험의 법칙을 위반하여 자유심증주의의 한계를 벗어나거나 도로교통법 위반(음주운전)죄의 성립에 관한 법리를 오해한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: widmark_short
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고인은 2019. 7. 20. 16:25경 공소사실 기재 장소에서 공소사실 기재의 화물차량을 운전하다가" -/
  f1 : w.actDate = some 20190720
  /-- [s20] 원문: "통계자료 중 피고인에게 가장 유리한 수치인 체내흡수율 0.9, 위드마크 상수 0.52를 적용하여 계산된 결과인 0.141%[= (술의 양 360㎖ × 알코올농도 0.17 × 알코올비중 0.7894 × 체내흡수율 0.9) ÷ (피고인의 체중 59kg × 위드마크 상수 0.52 × 10)]와 2019. 9. 24. 측정된 음주수치인 0.115% 중 피고인에게 보다 더 유리한 0.141%를 후행음주로 인한 혈중알코올농도 증가분으로 추정하고, 이를 이 사건 사고 당시 측정치인 0.169%에서 공제하는 방법으로 이 사건 사고 당시 피고인의 혈중알코올농도 추정치는 0.028%(= 0.169% - 0.141%)가 된다고 본 다음" -/
  f2 : w.bac = some (.widmark 28 true)

theorem holding (w : World) (hf : Findings w) : ¬ DrunkDriving w := by
  refine not_drunk_of_std03 w (by simp [Std05, byVersion, hf.f1]) (not_bacAtLeast w 30 _ hf.f2 ?_)
  exact fun p => absurd p.1 (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20190720
    bac := some (.widmark 28 true) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2020Do6417
