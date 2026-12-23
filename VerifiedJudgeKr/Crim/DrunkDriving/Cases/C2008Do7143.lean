import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2008-11-13 선고 2008도7143 (특정범죄가중처벌등에관한법률위반(위험운전치사상)·도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2008-11-13_2008도7143.md` (sha256 `9d7c5a4d4d95048f…`).
문장 대장: `docs/dui44/ledger/2008도7143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2008Do7143

namespace I1

/-!
## 쟁점 2008도7143-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s12] 원문: "원심판결에는 위 두 죄의 죄수관계에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (rule_gap): 쟁점은 위험운전치사상죄가 성립할 때 음주운전죄가 거기에 흡수되는지(죄수관계)다. 규칙에 죄수관계 법리가 없다. 판결문은 이 사건의 운전·차종·장소·혈중알코올농도를 인정한 문장을 하나도 적지 않았고, 법원도 '양 죄가 모두 성립하는 경우' 실체적 경합이라고만 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m1] 원문: "제150조 제1호" -/
  f3 : w.penalty = some .art150

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art150 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2008Do7143
