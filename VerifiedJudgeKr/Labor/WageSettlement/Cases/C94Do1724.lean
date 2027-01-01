import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1995-04-14 선고 94도1724 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1995-04-14_94도1724.md` (sha256 `0e56f39e0ba46e6d…`).
문장 대장: `docs/wage36/ledger/94도1724.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C94Do1724

namespace I1

/-!
## 쟁점 94도1724-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s8] 원문: "공소외 4에 대한 퇴직금 체불까지 그 책임을 지우고 있음이 명백한바, 이는 필경 근로기준법 제30조의 퇴직금 체불에 관한 법리를 오해한 위법을 저지른 것"

이 판결이 스스로 세운 법리로 증명함: left_before_retirement
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa
  /-- [s8] 원문: "1991.12.2.에 퇴직한 공소외 4" -/
  f3 : w.endDate = some 19911202
  /-- [s8] 원문: "1991.12.2.에 퇴직한 공소외 4" -/
  f4 : w.endKind = some .retire
  /-- [s8] 원문: "위 회사의 대표이사직을 물러나 사용자의 지위를 떠난 이후인 1991.12.2.에 퇴직한 공소외 4" -/
  f2 : w.endAfterAuthLost = true
  /-- [s8] 원문: "위 회사의 대표이사직을 물러나" -/
  f5 : w.authEvent = some .leftOffice
  /-- [s7] 원문: "공소외 2 주식회사의 대표이사로 각 재직하고 있던" -/
  f6 : w.role = some .corpRep

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have _ := hf.f1
  have _ := hf.f3
  have _ := hf.f4
  exact exempt_of_lostAuthority w ⟨Or.inl ⟨hf.f6, _, hf.f5⟩, Or.inl hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endAfterAuthLost := true
    endDate := some 19911202
    endKind := some .retire
    role := some .corpRep
    authEvent := some .leftOffice }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94도1724-2 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "원심이 피고인에 대한 범죄를 포괄일죄로 의율한 제1심판결을 그대로 유지한 것은 필경 포괄일죄에 관한 법리를 오해한 위법을 저질렀다고 아니할 수 없다"

**미증명** (rule_gap): 이 쟁점에서 법원이 판단한 것은 죄수다(근로자마다 범의가 따로 있으므로 포괄일죄로 의율한 것은 위법). 규칙은 죄수를 다루지 않는다. 법원은 나머지 근로자 5명에 대한 죄의 성립 여부는 따로 판단하지 않고 파기환송했으므로 결론을 '판단하지 않음'으로 적었다. 근로자성(worker)과 지급의무(owed)를 말하는 법원의 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa
  /-- [s7] 원문: "피고인이 1991.4.20.부터 1991.7.29.까지 공소외 1 주식회사의 대표이사로, 1991.7.30.부터 1991. 11.19.까지 위 공소외 1 주식회사에서 상호를 바꾼 공소외 2 주식회사의 대표이사로 각 재직하고 있던" -/
  f2 : w.role = some .corpRep
  /-- [s9] 원문: "이 사건 근로자들의 퇴직일자가 모두 다른" -/
  f3 : w.endKind = some .retire
  /-- [s7] 원문: "각 퇴직일로부터 14일 이내에 각 지급하지 아니하였다" -/
  f4 : w.paidWithin14 = some false
  /-- [s7] 원문: "1991.4.29.부터 1991.12.2.사이에 위 회사에서 근무하다 퇴직한" -/
  f5 : ∃ r, w.endDate = some r ∧ 19910429 ≤ r
  /-- [s7] 원문: "위 회사에서 근무하다 퇴직한" -/
  f6 : w.ownStaff = true
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.repExcluded = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Employer w ∧ Terminated w ∧ NonPayment w := by
  obtain ⟨r, hr, hge⟩ := hf.f5
  have _ := hf.f1
  refine ⟨Or.inr (Or.inl (Or.inl ⟨hf.f2, by simp [hf.f7], Or.inl hf.f6⟩)), ?_, nonPayment_since1981 w hr (Nat.le_trans (by decide) hge) (Or.inl hf.f4)⟩
  simp [Terminated, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    endKind := some .retire
    paidWithin14 := some false
    endDate := some 19910429
    ownStaff := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C94Do1724
