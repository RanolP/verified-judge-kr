import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 1983-05-10 선고 83도340 (부정수표단속법위반·사기)

원문: precedent-kr `형사/대법원/대법원_1983-05-10_83도340.md` (sha256 `f3124c4e273b49d2…`).
문장 대장: `docs/badcheck2/ledger/83도340.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C83Do340

namespace I1

/-!
## 쟁점 83도340-1 — hold-out(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s21] 원문: "부정수표단속법 제2조 제2항 소정의 구성요건을 충족하지 못하는 것"

이 판결이 스스로 세운 법리로 증명함: date_needed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s20] 원문: "발행일란의 발행 연월일 중 월의 기재가 없어 결국 발행일의 기재가 없는 수표" -/
  f2 : w.faceDate = some .blank

theorem holding (w : World) (hf : Findings w) : ¬ Offense w := by
  exact not_offense_of_not_presented w hf.f1 (by simp [PresentedInTime, hf.f2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    faceDate := some .blank }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 83도340-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s43] 원문: "부정수표단속법 제2조 제2항의 적용대상에서 제외될 수 없으니 이 점에 관한 논지는 이유없다"

**미증명** (rule_gap): 발행지 기재가 없는 국내수표도 제2조 제2항의 적용대상이라는 법리(s38, s39)가 규칙에 없고, 발행지 기재 여부와 국내수표인지를 적을 필드가 World에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "부정수표단속법 제2조 제2항" -/
  f1 : w.charge = .dishonor
  /-- [s36] 원문: "예금부족을 이유로 지급거절이 되었음을 알 수가 있다" -/
  f2 : w.refusal = some .shortFunds

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    refusal := some .shortFunds }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.BadCheck.Cases.C83Do340
