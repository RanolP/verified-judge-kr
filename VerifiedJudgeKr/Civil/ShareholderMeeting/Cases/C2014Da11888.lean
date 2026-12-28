import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2016-01-28 선고 2014다11888 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_2016-01-28_2014다11888.md` (sha256 `ff7faf0debf1c2b4…`).
문장 대장: `docs/shmeet376/ledger/2014다11888.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2014Da11888

namespace I1

/-!
## 쟁점 2014다11888-1 — 검증용(사후 검증)

법원의 결론: 제388조의 근거가 없어 보수를 청구(보유)할 수 없다
[s28] 원문: "그 배임행위의 결과인 이 사건 퇴직금규정을 근거로 퇴직금 청구권을 행사할 수는 없다"

**미증명** (rule_conflict): 총회가 지급률을 정한 퇴직금규정을 가결했으므로 규칙(PayFixed)으로는 보수의 근거가 있고 청구가 막히지 않는다. 법원은 그 결의가 이사의 충실의무(제382조의3)를 어긴 배임행위의 결과여서 결의를 거쳤어도 청구할 수 없다고 했다. 이 예외가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고 2는 2008. 1. 15.부터 2010. 11. 17.까지 피고의 이사로 재직하였다" -/
  f1 : w.office = some .director
  /-- [s20] 원문: "“이사의 급여, 상여금 기타 보수 및 퇴직금의 결정은 주주총회에 출석한 주주의 의결권의 과반수와 발행주식총수의 4분의 1 이상의 찬성으로 의결한다.”고 규정하고 있다" -/
  f2 : w.charterPay = some .absent
  /-- [s21] 원문: "발행주식 90%를 보유한 EKI B.V.의 찬성으로 이 사건 퇴직금규정 제정안을 가결하였는데" -/
  f3 : w.meetingPay = some .fixed

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director
    charterPay := some .absent
    meetingPay := some .fixed }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014다11888-2 — 검증용(사후 검증)

법원의 결론: 제388조의 근거가 없어 보수를 청구(보유)할 수 없다
[s37] 원문: "이 사건 연봉인상계약에 따라 인상된 보수에 관하여 주주총회의 결의가 있다고 볼 수 없어 그 효력이 없다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "당시 이사인 원고 2의 경우 연봉 4,800만 원에서 연봉 8,000만 원으로 인상되어" -/
  f1 : w.office = some .director
  /-- [s20] 원문: "“이사의 급여, 상여금 기타 보수 및 퇴직금의 결정은 주주총회에 출석한 주주의 의결권의 과반수와 발행주식총수의 4분의 1 이상의 찬성으로 의결한다.”고 규정하고 있다" -/
  f2 : w.charterPay = some .absent
  /-- [s34] 원문: "위 정기주주총회에서 이사들의 2010년 보수를 전년도인 2009년 말과 동일하게 결정한 사실이 인정되므로 위 인상된 연봉에 관한 주주총회결의가 있다고 볼 수 없다" -/
  f3 : w.meetingPay = some .absent

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s34] 원문: "이 사건 연봉인상계약에 따른 원고들의 보수청구를 배척하였다" -/
  a1 : w.payForOffice

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Covered w ∧ NoStatutoryBasis w := by
  exact ⟨⟨Or.inl hf.f1, ha.a1⟩, Or.inl hf.f2, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director
    charterPay := some .absent
    meetingPay := some .absent
    payForOffice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2014Da11888
