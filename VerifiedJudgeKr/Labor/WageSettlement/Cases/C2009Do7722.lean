import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2010-05-27 선고 2009도7722 (사기·근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2010-05-27_2009도7722.md` (sha256 `c9f87f2b6bec08fa…`).
문장 대장: `docs/wage36/ledger/2009도7722.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2009Do7722

namespace I2

/-!
## 쟁점 2009도7722-2 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s23] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍할 수 있고"

이 판결이 스스로 세운 법리로 증명함: accrual, authority_at_due, loss_by_bankruptcy
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "근로기준법 제36조" -/
  f1 : w.charge = .lsa
  /-- [s21] 원문: "위 회사의 대표이사였던 피고인" -/
  f2 : w.role = some .corpRep
  /-- [s20] 원문: "근로자들의 퇴사일은 2008. 4. 5., 2008. 4. 6. 또는 2008. 4. 9." -/
  f3 : w.endKind = some .retire
  /-- [s20] 원문: "근로자들의 퇴사일은 2008. 4. 5., 2008. 4. 6. 또는 2008. 4. 9." -/
  f4 : w.endDate = some 20080405
  /-- [s21] 원문: "공소외 주식회사가 파산선고를 받음으로써" -/
  f5 : w.authEvent = some .bankruptcy
  /-- [s21] 원문: "공소외 주식회사가 파산선고를 받음으로써 위 회사의 대표이사였던 피고인이 퇴직금 등의 지급권한을 상실한 2008. 4. 18." -/
  f6 : w.authLost = some 20080418
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.blameSpecial = none

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have _ := hf.f1
  have _ := hf.f3
  refine exempt_of_lostAuthority w ⟨Or.inl ⟨hf.f2, _, hf.f5⟩, Or.inr ⟨by simp [hf.f7], Or.inr ⟨?_, ?_⟩⟩⟩
  · rintro ⟨r, hr, h⟩
    rw [hf.f4] at hr
    cases hr
    exact absurd h (by decide)
  · simp only [hf.f6, WithinPeriod, hf.f4]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    endKind := some .retire
    endDate := some 20080405
    authLost := some 20080418
    authEvent := some .bankruptcy }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2009Do7722
