import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2025-12-11 선고 2025도6752 (도로교통법위반(음주운전)[식당에서 음주운전 여부 등을 확인한 뒤 음주측정을 한 것이 위법한지 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2025-12-11_2025도6752.md` (sha256 `3c39eae92de62dbb…`).
문장 대장: `docs/dui44/ledger/2025도6752.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2025Do6752

namespace I1

/-!
## 쟁점 2025도6752-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s24] 원문: "이러한 원심판단에는 호흡측정기에 의한 음주측정, 임의수사, 위법수집증거에 관한 법리 등을 오해하여 판결 결과에 영향을 미친 잘못이 있다"

**미증명** (rule_gap): 대법원이 판단한 것은 경찰관의 식당 출입이 임의수사로 허용되고 이어진 음주측정이 적법하다는 점(증거능력)뿐이고, 무죄 판결을 파기환송했다. 증거능력을 가르는 규칙이 없다. 판결문에는 피고인이 차를 운전했다는 인정 구절도, 법원이 인정한 운전 당시 혈중알코올농도도 없다(운전·농도·일시는 공소사실 s9와 112 신고 내용 s17에만 나온다). Driver w와 OverLimit w 어느 쪽도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로교통법(2023. 10. 24. 법률 제19745호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 19745

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 19745 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2025Do6752
