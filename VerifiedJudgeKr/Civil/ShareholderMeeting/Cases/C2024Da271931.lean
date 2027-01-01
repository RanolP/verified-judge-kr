import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2024-12-24 선고 2024다271931 (부당이득반환등청구의소)

원문: precedent-kr `민사/대법원/대법원_2024-12-24_2024다271931.md` (sha256 `435a532127aed3e0…`).
문장 대장: `docs/shmeet376/ledger/2024다271931.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2024Da271931

namespace I1

/-!
## 쟁점 2024다271931-1 — 검증용(사후 검증)

법원의 결론: 결의에 하자(취소·부존재·무효 사유)가 있다
[s20] 원문: "위 각 임시주주총회의 결의는 존재하지 아니한다고 보아야 한다"

이 판결이 스스로 세운 법리로 증명함: one_person
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "대표이사 소외 1 외 2인 81,841주(90.9%), 소외 2 2,679주(3.0%), 소외 3 2,000주(2.2%), 피고 1,578주(1.8%), 소외 4 952주(1.1%), 소외 5 950주(1.0%)로 구성되어 있었다" -/
  f1 : w.soleShareholder = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "임시주주총회가 실제로 개최된 사실이 없음에도 주주총회의 결의가 있었던 것처럼 주주총회 의사록만 형식적으로 작성된 것으로 보이는" -/
  a1 : w.held = some false
  /-- [s20] 원문: "임시주주총회가 실제로 개최된 사실이 없음에도 주주총회의 결의가 있었던 것처럼 주주총회 의사록만 형식적으로 작성된 것으로 보이는" -/
  a2 : w.allAgreed = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Nonexistent w := by
  exact nonexistent_of_not_held w ha.a1 (uncured w ha.a2 hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    held := some false
    allAgreed := some false
    soleShareholder := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다271931-2 — 검증용(사후 검증)

법원의 결론: 제388조의 근거가 없어 보수를 청구(보유)할 수 없다
[s21] 원문: "피고 등 임원에 대한 성과급에 관하여 기본급의 1200%로 산정하여 지급하기로 하는 주주총회 결의가 있었다고 볼 자료가 없다"

**미증명** (no_facts): 정관·총회 결의의 근거가 없다는 것은 나오지만, 피고가 이사인지 감사인지(office) 말하는 구절이 없고("피고 등 임원"), 입금된 돈이 직무의 대가라는 것도 피고의 주장으로만 적혀 있어 Covered를 세울 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고의 정관에서는 이사의 보수와 특별상여금은 주주총회의 의결로 정한다고 규정하고 있다" -/
  f1 : w.charterPay = some .absent
  /-- [s21] 원문: "성과급에 관하여 기본급의 1200%로 산정하여 지급하기로 하는 주주총회 결의가 있었다고 볼 자료가 없다" -/
  f2 : w.meetingPay = some .absent

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NoStatutoryBasis w := by
  exact ⟨Or.inl hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charterPay := some .absent
    meetingPay := some .absent }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2024Da271931
