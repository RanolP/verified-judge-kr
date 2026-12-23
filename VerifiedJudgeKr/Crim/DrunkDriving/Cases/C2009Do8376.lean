import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2010-01-14 선고 2009도8376 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2010-01-14_2009도8376.md` (sha256 `ebc57b716e304d5a…`).
문장 대장: `docs/dui44/ledger/2009도8376.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2009Do8376

namespace I1

/-!
## 쟁점 2009도8376-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s7] 원문: "그 범죄의 증명이 없음을 이유로 무죄를 선고한 제1심판결을 유지한 것은 정당하고"

**미증명** (rule_gap): 법원은 음주측정 결과를 적은 적발보고서가 위법수집증거로서 증거능력이 없어 범죄의 증명이 없다고 보았다. 증거능력 판단을 옮긴 규칙이 없다. 판결문은 어느 구성요건(농도, 운전)이 증명되지 않았는지 따로 말하지 않고 "그 범죄의 증명이 없음"이라고만 하므로, 이것을 ¬ OverLimit w 판단 전제로 받으면 결론을 되풀이하는 것이 된다. 운전·농도·장소에 관한 인정사실 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m3] 원문: "도로교통법 제148조의2 제1호" -/
  f3 : w.penalty = some .art148_2

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art148_2 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2009Do8376
