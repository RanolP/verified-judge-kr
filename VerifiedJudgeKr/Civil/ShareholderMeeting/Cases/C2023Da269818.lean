import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2023-12-28 선고 2023다269818 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2023-12-28_2023다269818.md` (sha256 `0d5f2720e1408e13…`).
문장 대장: `docs/shmeet376/ledger/2023다269818.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2023Da269818

namespace I1

/-!
## 쟁점 2023다269818-1 — 검증용(사후 검증)

법원의 결론: 제388조의 근거가 없어 보수를 청구(보유)할 수 없다
[s26] 원문: "원고가 이른바 1인회사에 해당하지 아니함은 앞서 본 바와 같으므로 원심의 이러한 판단에는 이사의 보수청구권 및 주주총회 결의에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다"

**미증명** (rule_conflict): 원심은 주주 3명 전원의 의사나 동의에 따라 지급되었다고 보았고, 대법원은 그 사실을 부정하지 않은 채 1인회사가 아니므로 총회 결의가 있었던 것과 같이 볼 수 없다고 했다. 규칙(PayFixed)은 1인회사가 아니어도 주주 전원의 동의를 총회 결의로 보므로, 그 사실을 넣으면 보수의 근거가 있다는 반대 결론이 난다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고는 원고의 주식 3,300주(지분율 33%)를 보유한 주주이자 사내이사" -/
  f1 : w.office = some .director
  /-- [s10] 원문: "원고의 정관 제36조 본문에서는 임원의 보수는 주주총회의 결의로 정하는 것으로 규정하고 있다" -/
  f2 : w.charterPay = some .absent
  /-- [s12] 원문: "원고는 주주총회의 결의 없이 2017. 1. 20. 피고에게 1억 6,500만 원(이하 ‘이 사건 지급금’이라 한다)을 지급하였다" -/
  f3 : w.meetingPay = some .absent
  /-- [s9] 원문: "원고의 주식 3,300주(지분율 33%)를 보유한 주주이자 사내이사, 소외 1은 원고의 주식 3,400주(지분율 34%)" -/
  f4 : w.soleShareholder = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "이사인 피고에게 지급된 보수" -/
  a1 : w.payForOffice

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : NoStatutoryBasis w := by
  have _ := hf.f1
  have _ := ha.a1
  exact ⟨Or.inl hf.f2, Or.inl hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director
    charterPay := some .absent
    meetingPay := some .absent
    soleShareholder := some false
    payForOffice := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.ShareholderMeeting.Cases.C2023Da269818
