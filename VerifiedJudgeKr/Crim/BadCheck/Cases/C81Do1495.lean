import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1981-09-08 선고 81도1495 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_1981-09-08_81도1495.md` (sha256 `44b90108db0822e4…`).
문장 대장: `docs/badcheck2/ledger/81도1495.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C81Do1495

namespace I1

/-!
## 쟁점 81도1495-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s9] 원문: "이 보충행위를 지목하여 수표의 발행이나 작성이라 볼 수 없을 것이니 이런 취지에서 한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: filling_not_drawing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제2조" -/
  f1 : w.charge = .illegal ∨ w.charge = .dishonor ∨ w.charge = .negligent
  /-- [s8] 원문: "피고인은 그 백지수표에 금액과 발행년월일을 각 보충기재하여 타에 양도한" -/
  f2 : w.act = some .filled

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  intro ⟨_, o⟩
  rcases hf.f1 with hc | hc | hc <;> simp [hc, UnpaidCheck, Issued, hf.f2] at o

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .filled }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C81Do1495
