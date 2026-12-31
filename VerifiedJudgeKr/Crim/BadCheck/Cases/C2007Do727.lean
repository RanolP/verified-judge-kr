import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2008-01-31 선고 2007도727 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2008-01-31_2007도727.md` (sha256 `a1873c22b6fa9e74…`).
원심: 서울서부지방법원 2007-01-09 선고 2006노235, precedent-kr `형사/하급심/서울서부지방법원_2007-01-09_2006노235.md` (sha256 `2238ade19e91cc3b…`).
문장 대장: `docs/badcheck2/ledger/2007도727.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2007Do727

namespace I1

/-!
## 쟁점 2007도727-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s10] 원문: "무죄로 판단한 것은 결론적으로 정당하다고 할 것이므로"

**미증명** (rule_gap): 순환: 피고인의 위임·동의 없이 정정된 수표의 제시기간을 정정 전 발행일부터 세는지가 다툰 점이다. 규칙은 제시 당시 적힌 발행일(faceDate)로 세며, 발행인의 동의 없는 정정을 무시한다는 s9의 법리가 없다. 날짜도 없어 제시기간을 쓰려면 법원의 결론(withinPeriod)을 받아야 한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s10] 원문: "그 수표들이 발행된 후에" -/
  f2 : w.act = some .delivered

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .delivered }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007도727-2 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s11] 원문: "발행으로 보지 아니한 원심의 조치는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [원심 서울서부지방법원 2007-01-09 선고 2006노235 · a122] 원문: "양해 아래 위 수표의 액면금이 20,000,000원으로, 발행일자가 2001. 11. 6.로 각 정정된 사실을 인정할 수 있을 뿐"
  상급심이 수긍함: [s12] "원심의 이 부분 사실인정에 주장과 같은 채증법칙 위반이나 법리오해 등의 위법이 없다" -/
  f2 : w.act = some .corrected

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_issued w (Or.inl hf.f1) (by simp [Issued, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .corrected }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C2007Do727
