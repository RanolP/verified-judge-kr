import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1989-03-14 선고 85누451 (이자소득세등부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1989-03-14_85누451.md` (sha256 `31d52d986e6fc750…`).
문장 대장: `docs/pit127/ledger/85누451.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C85Nu451

namespace I1

/-!
## 쟁점 85누451-1 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s15] 원문: "원천징수의무자인 원고에게 위 별지3기재와 같이 이건 이자소득세 및 방위세를 부과(징수)처분한 것은 무효라할 것이다"

이 판결이 스스로 세운 법리로 증명함: paid_before_disposition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고가 1984.4.29. 원고에 대하여" -/
  f1 : w.dispositionDate = some 19840429
  /-- [s10] 원문: "위 별지 4기재 채권자들로부터는 이건 부과처분이 있기 전에 위 세액을 이미 납부받았으므로" -/
  f2 : ∃ p, w.sourceTaxPaid = some p ∧ p < 19840429

theorem holding (w : World) (hf : Findings w) : ExtinguishedBeforeDisposition w := by
  obtain ⟨p, h1, h2⟩ := hf.f2
  exact ⟨p, 19840429, h1, hf.f1, h2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispositionDate := some 19840429
    sourceTaxPaid := some 19840101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 85누451-2 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s19] 원문: "피고의 이건 가산세부과처분이 무효가 아니라고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: penalty_survives
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "다음달 10.까지 소득세를 원천징수하여 피고에게 납부하지 아니한" -/
  f1 : w.missedDueDate = true

theorem holding (w : World) (hf : Findings w) : PenaltyStands w := by
  exact hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    missedDueDate := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 85누451-3 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s21] 원문: "원천징수의무의 소멸과 무효에 관한 법리오해의 위법이 없다"

이 판결이 스스로 세운 법리로 증명함: judged_at_disposition
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고가 1984.4.29. 원고에 대하여" -/
  f1 : w.dispositionDate = some 19840429
  /-- [s10] 원문: "이건 부과처분 후에 위 세액을 납부받거나" -/
  f2 : ∃ p, w.sourceTaxPaid = some p ∧ 19840429 < p

theorem holding (w : World) (hf : Findings w) : NotVoidedByLaterPayment w := by
  obtain ⟨p, h1, h2⟩ := hf.f2
  exact ⟨p, 19840429, h1, hf.f1, h2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispositionDate := some 19840429
    sourceTaxPaid := some 19850101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Withholding.Cases.C85Nu451
