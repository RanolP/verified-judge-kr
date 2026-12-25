import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 1995-11-10 선고 94도1477 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_1995-11-10_94도1477.md` (sha256 `52e4a78a86874856…`).
문장 대장: `docs/wage36/ledger/94도1477.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C94Do1477

namespace I1

/-!
## 쟁점 94도1477-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s9] 원문: "위 피고인에게 그 체불로 인한 죄책을 물을 수 없다고 보아야 할 것"

이 판결이 스스로 세운 법리로 증명함: accrual, authority_at_due
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa
  /-- [s9] 원문: "피고인 A가 주식회사 C의 대표이사로 근무하여 오던 중" -/
  f2 : w.role = some .corpRep
  /-- [s9] 원문: "1992.9.28. 수원지방법원에서 위 회사에 대하여 회사정리절차 개시결정이 내려지고" -/
  f3 : w.authLost = some 19920928
  /-- [s9] 원문: "지급사유발생일인 퇴직일" -/
  f4 : w.endKind = some .retire

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "1992.9.28. 수원지방법원에서 위 회사에 대하여 회사정리절차 개시결정이 내려지고 위 회사의 관리인으로 피고인 D가 선임된 사실을 알 수 있으므로, 피고인 A로서는 위 정리절차 개시결정과 동시에 위 회사 사업의 경영과 재산에 대한 관리처분 등의 권한을 상실하게 되었다고 할 것이고, 따라서 위 피고인에 대한 공소사실 기재의 각 퇴직 근로자들에게 지급할 금원 중 위 정리절차 개시결정 후에 지급사유 발생일로부터 14일이 경과하게 되는 부분에 대하여는 위 피고인에게 그 체불로 인한 죄책을 물을 수 없다고 보아야 할 것인데, 원심판결과 원심이 인용한 제1심판결 이유에 의하면 원심은, 위 정리절차 개시결정 후에야 지급사유 발생일인 퇴직일로부터 14일이 경과하게 되는, 즉 위 정리절차 개시결정시까지 지급사유발생일인 퇴직일로부터 아직 14일이 경과하지 아니한" -/
  a1 : WithinPeriod w 19920928

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have _ := hf.f1
  have _ := hf.f2
  have _ := hf.f4
  refine exempt_of_lostAuthority w (Or.inr ?_)
  simp only [hf.f3]
  exact ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := some .corpRep
    authLost := some 19920928
    endKind := some .retire
    endDate := some 19920920 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, WithinPeriod] <;> decide

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 94도1477-2 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s10] 원문: "그 체불로 인한 죄책을 지지 않는다고 보아야 할 것"

이 판결이 스스로 세운 법리로 증명함: accrual, authority_at_due
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa
  /-- [s10] 원문: "1993.7.1. 사임하여 그 날부터는 관리인으로서의 업무를 수행하지 아니한 사실" -/
  f2 : w.authLost = some 19930701
  /-- [s10] 원문: "지급사유발생일인 퇴직일" -/
  f3 : w.endKind = some .retire

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "1993.7.1. 사임하여 그 날부터는 관리인으로서의 업무를 수행하지 아니한 사실을 알 수 있으므로, 위 피고인으로서는 이 사건 공소사실 기재의 각 퇴직 근로자들에게 지급할 금원 중 위 사임일 이후에 지급사유가 발생하거나 지급사유 발생일로부터 14일이 경과하게 되는 부분에 대하여는 그 체불로 인한 죄책을 지지 않는다고 보아야 할 것인데, 원심판결과 원심이 인용한 제1심판결 이유에 의하면 원심은 위 사임일 이후에 지급사유가 발생하거나 위 사임일까지 지급사유발생일인 퇴직일로부터 아직 14일이 경과하지 아니한" -/
  a1 : w.endAfterAuthLost = true ∨ WithinPeriod w 19930701

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have _ := hf.f1
  have _ := hf.f3
  refine exempt_of_lostAuthority w ?_
  cases ha.a1 with
  | inl h => exact Or.inl h
  | inr h =>
    refine Or.inr ?_
    simp only [hf.f2]
    exact h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    authLost := some 19930701
    endKind := some .retire
    endAfterAuthLost := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 94도1477-3 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "원심으로서는 마땅히 위와 같은 점들을 좀더 밝혀 보고 위 피고인의 죄책 유무를 판단하여야 할 것임에도 불구하고 이에 이르지 아니하고"

**미증명** (court_undetermined): 법원은 불가피한 사정이 인정되면 자금집행계획서에 퇴직금이 계상되어 있었거나 기일 연장 합의가 없었더라도 죄책을 물을 수 없다는 법리만 밝히고, 자금을 실제로 마련할 수 있었는지와 피고인이 주장하는 노력·자금사정을 더 심리하라며 파기환송했다. 최선의 노력(bestEfforts)과 불가피한 사정(impossible)의 유무를 판단하지 않았다. 노력에 관한 구절은 피고인의 주장을 소개한 것뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로기준법 제30조" -/
  f1 : w.charge = .lsa
  /-- [s14] 원문: "이 사건 퇴직자들" -/
  f2 : w.endKind = some .retire
  /-- [s13] 원문: "퇴직자들과 퇴직금 지불에 관한 기일 연장의 합의도 전혀 하지 아니한 사실이 인정되는바" -/
  f3 : w.extAgreed = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    extAgreed := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.WageSettlement.Cases.C94Do1477
