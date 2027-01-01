import VerifiedJudgeKr.Admin.AppealPeriod.Rules

/-!
# 대법원 1995-09-05 선고 94누16250 (일반목욕장업허가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1995-09-05_94누16250.md` (sha256 `81d99f8768840441…`).
문장 대장: `docs/admappeal27/ledger/94누16250.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.AppealPeriod.Cases.C94Nu16250

namespace I1

/-!
## 쟁점 94누16250-1 — 보정용

법원의 결론: 그 서면은 행정심판청구다
[s9] 원문: "위 문서는 이 사건 허가처분에 대한 행정심판청구로 보는 것이 옳을 것이다"

이 판결이 스스로 세운 법리로 증명함: form_free
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1992.5.14. 피고에게 이 사건 처분을 철회하여 달라는 취지의 진정서를 제출한 사실이 인정되는바" -/
  f1 : w.docOn = some 19920514
  /-- [s9] 원문: "이 사건 처분을 철회하여 달라는 취지의 진정서를 제출한 사실이 인정되는바" -/
  f2 : w.docAsksReview = some true
  /-- [s9] 원문: "피고에게 이 사건 처분을 철회하여 달라는 취지의 진정서를 제출한 사실이 인정되는바" -/
  f3 : w.docToAgency = some true

theorem holding (w : World) (hf : Findings w) : ∃ f, FiledOn w f := by
  exact ⟨19920514, Or.inr (Or.inl ⟨hf.f1, hf.f2, Or.inl hf.f3⟩)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docOn := some 19920514
    docAsksReview := some true
    docToAgency := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94누16250-2 — 보정용

법원의 결론: 심판청구가 청구기간 안에 있었다(또는 기간이 지나지 않았다)
[s10] 원문: "원고의 이 사건 소가 적법한 전심절차를 거치지 아니한 부적법한 것이라고 판단한 원심판결에는 행정소송의 전심절차에 관한 법리를 오해한 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: form_free
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1992.5.14. 피고에게 이 사건 처분을 철회하여 달라는 취지의 진정서를 제출한 사실이 인정되는바" -/
  f1 : w.docOn = some 19920514
  /-- [s9] 원문: "이 사건 처분을 철회하여 달라는 취지의 진정서를 제출한 사실이 인정되는바" -/
  f2 : w.docAsksReview = some true
  /-- [s9] 원문: "피고에게 이 사건 처분을 철회하여 달라는 취지의 진정서를 제출한 사실이 인정되는바" -/
  f3 : w.docToAgency = some true
  /-- [s7] 원문: "피고가 1991.11.16. 소외인에 대하여 이 사건 일반목욕장업허가처분을 한 사실" -/
  f4 : ∃ a, w.acted = some a ∧ 19911116 ≤ a
  /-- [판결문 전체] 해당 표기가 없다. -/
  f5 : w.actedMonths = none

theorem holding (w : World) (hf : Findings w) : TimelyActed w := by
  obtain ⟨a, ha', hle⟩ := hf.f4
  have hmono : ∀ x : Nat, 19911116 ≤ x → dayNum 19920514 ≤ dayNum x + 180 := by
    intro x hx
    have e : dayNum 19920514 = 2480802 := by decide
    rw [e]
    have hy : x / 10000 = 1991 ∨ x / 10000 = 1992 ∨ 1993 ≤ x / 10000 := by omega
    have hq : (14 - x / 100 % 100) / 12 = 0 ∨ (14 - x / 100 % 100) / 12 = 1 := by omega
    have hc : x / 100 / 100 = x / 10000 := by omega
    rcases hy with hy | hy | hy <;> rcases hq with hq | hq <;> simp only [dayNum, hy, hq] <;> omega
  exact ⟨19920514, Or.inr (Or.inl ⟨hf.f1, hf.f2, Or.inl hf.f3⟩), acted_ok_of_lower w hf.f5 ha' hle hmono⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docOn := some 19920514
    docAsksReview := some true
    docToAgency := some true
    acted := some 19911116 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.AppealPeriod.Cases.C94Nu16250
