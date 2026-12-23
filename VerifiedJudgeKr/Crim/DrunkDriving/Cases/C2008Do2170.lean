import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2008-05-08 선고 2008도2170 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2008-05-08_2008도2170.md` (sha256 `d3f72b6e3e496c3e…`).
문장 대장: `docs/dui44/ledger/2008도2170.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2008Do2170

namespace I1

/-!
## 쟁점 2008도2170-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s12] 원문: "피고인의 음주운전 사실을 유죄로 인정한 제1심판결을 그대로 유지한 것은 앞서 본 법리에 비추어 정당하고"

**미증명** (no_facts): 판결문에 법원이 운전 당시 농도로 인정한 혈중알코올농도 수치가 없고(호흡측정 결과의 신빙성을 부정할 수 없다고만 함), 차의 종류·운전 장소·행위일·적용 벌칙 조문을 말하는 구절도 없다. OverLimit w와 Driver w 어느 쪽도 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2008Do2170
