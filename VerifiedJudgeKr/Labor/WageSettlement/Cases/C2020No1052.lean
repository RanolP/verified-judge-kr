import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 춘천지방법원 2021-12-24 선고 2020노1052 (근로기준법위반·근로자퇴직급여보장법위반)

원문: precedent-kr `형사/대법원/춘천지방법원_2021-12-24_2020노1052.md` (sha256 `c0c9b70cfee9fe1a…`).
문장 대장: `docs/wage36/ledger/2020노1052.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2020No1052

namespace I1

/-!
## 쟁점 2020노1052-1 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s59] 원문: "근로기준법 위반죄 및 근로자퇴직급여 보장법 위반죄의 고의가 인정된다고 봄이 타당하다"

**미증명** (court_undetermined): 이 대장의 결론(근로기준법 위반 유죄)은 유지되지 않았다. 상고심 2022도742는 소멸시효가 지난 임금·연차수당 부분에 다툴 근거가 있다고 보아 근로기준법 위반의 고의 판단을 잘못이라 하고 근로기준법 부분을 전부 파기환송했다. 피고인은 고의를 다투었는데(s27) 그 배척을 받을 수 없어 목표에 ¬ NoIntent w를 둘 수 없고, Offense w만으로는 다툰 요건이 빠진다. 환송심 판결은 precedent-kr에서 찾지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2019. 1. 15. 법률 제16270호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s37] 원문: "2018. 6. 27. 사직하였다" -/
  f2 : w.endKind = some .retire
  /-- [s37] 원문: "2018. 6. 27. 사직하였다" -/
  f3 : w.endDate = some 20180627
  /-- [s85] 원문: "각각 그 퇴직일로부터 14일 이내에 지급하지 아니하였다" -/
  f4 : w.paidWithin14 = some false
  /-- [s98] 원문: "근로자가 피고인에 대한 처벌을 원하고 있다" -/
  f5 : w.noPunishWish = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s59] 원문: "공소외 1은 근로기준법상 근로자에 해당하고" -/
  a1 : w.worker
  /-- [s59] 원문: "피고인은 공소외 1의 사용자로서" -/
  a2 : Employer w
  /-- [s59] 원문: "시간외 근로수당, 연차유급휴가 미사용 수당과 퇴직금을 지급할 의무가 있음에도" -/
  a3 : w.owed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.worker ∧ Employer w ∧ Terminated w ∧ w.owed ∧ NonPayment w := by
  have _ := hf.f1
  have _ := hf.f3
  have _ := hf.f5
  exact ⟨ha.a1, ha.a2, by simp [Terminated, hf.f2], ha.a3, nonPayment_since1981 w hf.f3 (by decide) (Or.inl hf.f4)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20180627
    paidWithin14 := some false
    worker := True
    owed := True
    actsForOwner := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base, NoIntent, Employer]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020노1052-2 — 검증용(사후 검증)

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s59] 원문: "근로기준법 위반죄 및 근로자퇴직급여 보장법 위반죄의 고의가 인정된다고 봄이 타당하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "근로자퇴직급여 보장법(2021. 4. 13. 법률 제18038호로 개정되기 전의 것) 제9조" -/
  f1 : w.charge = .rba
  /-- [s37] 원문: "2018. 6. 27. 사직하였다" -/
  f2 : w.endKind = some .retire
  /-- [s37] 원문: "2018. 6. 27. 사직하였다" -/
  f3 : w.endDate = some 20180627
  /-- [s85] 원문: "각각 그 퇴직일로부터 14일 이내에 지급하지 아니하였다" -/
  f4 : w.paidWithin14 = some false
  /-- [s98] 원문: "근로자가 피고인에 대한 처벌을 원하고 있다" -/
  f5 : w.noPunishWish = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (4개) -/
structure Assessments (w : World) : Prop where
  /-- [s59] 원문: "공소외 1은 근로기준법상 근로자에 해당하고" -/
  a1 : w.worker
  /-- [s59] 원문: "피고인은 공소외 1의 사용자로서" -/
  a2 : Employer w
  /-- [s59] 원문: "시간외 근로수당, 연차유급휴가 미사용 수당과 퇴직금을 지급할 의무가 있음에도" -/
  a3 : w.owed
  /-- [s59] 원문: "고의가 인정된다고 봄이 타당하다" -/
  a4 : ¬ NoIntent w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Offense w ∧ ¬ NoIntent w := by
  have _ := hf.f1
  have _ := hf.f3
  have _ := hf.f5
  exact ⟨⟨ha.a1, ha.a2, by simp [Terminated, hf.f2], ha.a3, nonPayment_since1981 w hf.f3 (by decide) (Or.inl hf.f4),
    fun _ r h => by rw [hf.f3] at h; cases h; decide⟩, ha.a4⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .rba
    endKind := some .retire
    endDate := some 20180627
    paidWithin14 := some false
    worker := True
    owed := True
    actsForOwner := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base, NoIntent, Employer]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.WageSettlement.Cases.C2020No1052
