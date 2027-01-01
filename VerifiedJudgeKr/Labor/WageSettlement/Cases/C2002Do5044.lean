import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2002-11-26 선고 2002도5044 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2002-11-26_2002도5044.md` (sha256 `0d828f3dd4a54e83…`).
문장 대장: `docs/wage36/ledger/2002도5044.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2002Do5044

namespace I1

/-!
## 쟁점 2002도5044-1 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s7] 원문: "피고인에게 임금 등의 체불에 대한 죄책을 물을 수 없고"

이 판결이 스스로 세운 법리로 증명함: accrual, authority_at_due
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "피고인은 1999. 5. 24. 공소외인 주식회사의 대표이사로 취임하였다가" -/
  f1 : w.role = some .corpRep
  /-- [s7] 원문: "1999. 5. 24. 공소외인 주식회사의 대표이사로 취임하였다가 같은 해 10월 4일 위 대표이사직에서 해임되었는데" -/
  f2 : w.authLost = some 19991004
  /-- [s7] 원문: "각 퇴직 근로자의 경우 그 지급 사유 발생일인 각 퇴직일이 모두 1999. 9. 30." -/
  f3 : w.endDate = some 19990930
  /-- [s7] 원문: "각 퇴직 근로자의 경우 그 지급 사유 발생일인 각 퇴직일" -/
  f4 : w.endKind = some .retire
  /-- [s7] 원문: "같은 해 10월 4일 위 대표이사직에서 해임되었는데" -/
  f5 : w.authEvent = some .leftOffice
  /-- [s7] 원문: "피고인이 위 공소사실 부분에 대하여도 임금 체불에 대한 책임을 져야 될 사정이 있음을 인정할 만한 증거가 없다" -/
  f6 : w.blameSpecial = some false

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have _ := hf.f4
  refine exempt_of_lostAuthority w ⟨Or.inl ⟨hf.f1, _, hf.f5⟩, Or.inr ⟨by simp [hf.f6], Or.inr ⟨?_, ?_⟩⟩⟩
  · rintro ⟨r, hr, h⟩
    rw [hf.f3] at hr
    cases hr
    exact absurd h (by decide)
  · simp only [hf.f2, WithinPeriod, hf.f3]
    decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    authLost := some 19991004
    endDate := some 19990930
    endKind := some .retire
    authEvent := some .leftOffice
    blameSpecial := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.WageSettlement.Cases.C2002Do5044
