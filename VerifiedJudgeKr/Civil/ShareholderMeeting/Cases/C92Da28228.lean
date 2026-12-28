import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1992-12-22 선고 92다28228 (퇴직금등)

원문: precedent-kr `민사/대법원/대법원_1992-12-22_92다28228.md` (sha256 `58b6b447af246c5c…`).
문장 대장: `docs/shmeet376/ledger/92다28228.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C92Da28228

namespace I1

/-!
## 쟁점 92다28228-1 — hold-out(사후 검증)

법원의 결론: 제388조의 근거가 없어 보수를 청구(보유)할 수 없다
[s9] 원문: "주주총회의 결의가 이행되었음을 인정할 증거가 없다 하여 이를 기각한 원심의 조치는 그대로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고 회사의 감사, 대표이사 등으로 재직한 기간" -/
  f1 : w.office = some .director
  /-- [s9] 원문: "퇴직한 임원의 퇴직금은 주주총회의 결의로 정한다는 피고 회사의 정관의 규정" -/
  f2 : w.charterPay = some .absent
  /-- [s9] 원문: "주주총회의 결의가 이행되었음을 인정할 증거가 없다" -/
  f3 : w.meetingPay = some .absent

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고 회사의 감사, 대표이사 등으로 재직한 기간에 상응한 퇴직금 내지 퇴직위로금" -/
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

end I1

end VJK.Civil.ShareholderMeeting.Cases.C92Da28228
