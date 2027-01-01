import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 2025-12-11 선고 2025다214605 (퇴직금등청구의소[대표이사의 미지급 급여 등 청구와 관련하여 상법 제388조 위반 여부가 문제된 사건])

원문: precedent-kr `민사/대법원/대법원_2025-12-11_2025다214605.md` (sha256 `4a602d6928995ff0…`).
문장 대장: `docs/shmeet376/ledger/2025다214605.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C2025Da214605

namespace I1

/-!
## 쟁점 2025다214605-1 — 검증용(사후 검증)

법원의 결론: 제388조의 근거가 없어 보수를 청구(보유)할 수 없다
[s24] 원문: "원고는 피고를 상대로 위 금원 상당의 보수청구권을 행사할 수 없다"

이 판결이 스스로 세운 법리로 증명함: pay_allocation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 2015. 3. 16.경 피고의 사내이사 및 대표이사로 취임하였고" -/
  f1 : w.office = some .director
  /-- [s14] 원문: "급여는 경영성과 및 경영 기여도에 따라 대표이사가 정할 수 있으며, 지급한도는 주주총회 결의에 의한다" -/
  f2 : w.charterPay = some .blanket
  /-- [s27] 원문: "원고의 급여를 월 20,000,000원 또는 월 25,000,000원으로 결정한 주주총회 결의가 있었다고 보기도 어려우므로" -/
  f3 : w.meetingPay = some .absent ∨ w.meetingPay = some .cap
  /-- [s24] 원문: "제3조에 따라 자신의 급여를 월 20,000,000원 및 월 25,000,000원으로 각 증액한 것" -/
  f5 : w.allocator = some .notBoard
  /-- [s17] 원문: "매월 20,000,000원, 2019. 1.부터 2021. 4.까지는 매월 25,000,000원의 급여를 지급받았고" -/
  f8 : w.paidAs = some .salary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "피고는 소외인의 1인 회사라고 보기 어렵고" -/
  a2 : w.soleShareholder = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.special ∨ PayBarred w := by
  by_cases h : w.special
  · exact Or.inl h
  · refine Or.inr ⟨⟨Or.inl hf.f1, Or.inr hf.f8⟩, ⟨Or.inr (Or.inl hf.f2), ?_⟩, Or.inl ⟨ha.a2, h⟩⟩
    rcases hf.f3 with h3 | h3
    · exact Or.inl h3
    · exact Or.inr (Or.inr ⟨h3, hf.f5⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director
    charterPay := some .blanket
    soleShareholder := some false
    allocator := some .notBoard
    paidAs := some .salary
    meetingPay := some .absent }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025다214605-2 — 검증용(사후 검증)

법원의 결론: 제388조의 근거가 없어 보수를 청구(보유)할 수 없다
[s24] 원문: "원고는 피고를 상대로 위 금원 상당의 보수청구권을 행사할 수 없다"

이 판결이 스스로 세운 법리로 증명함: pay_allocation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 2015. 3. 16.경 피고의 사내이사 및 대표이사로 취임하였고" -/
  f1 : w.office = some .director
  /-- [s27] 원문: "원고의 급여를 월 20,000,000원 또는 월 25,000,000원으로 결정한 주주총회 결의가 있었다고 보기도 어려우므로" -/
  f3 : w.meetingPay = some .absent ∨ w.meetingPay = some .cap
  /-- [s15] 원문: "연간 10억 원을 한도로 하여" -/
  f4 : w.charterPay = some .cap
  /-- [s24] 원문: "제3조에 따라 자신의 급여를 월 20,000,000원 및 월 25,000,000원으로 각 증액한 것" -/
  f7 : w.allocator = some .notBoard
  /-- [s17] 원문: "매월 20,000,000원, 2019. 1.부터 2021. 4.까지는 매월 25,000,000원의 급여를 지급받았고" -/
  f8 : w.paidAs = some .salary

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "피고는 소외인의 1인 회사라고 보기 어렵고" -/
  a2 : w.soleShareholder = some false

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : w.special ∨ PayBarred w := by
  by_cases h : w.special
  · exact Or.inl h
  · refine Or.inr ⟨⟨Or.inl hf.f1, Or.inr hf.f8⟩, ⟨Or.inr (Or.inr ⟨hf.f4, hf.f7⟩), ?_⟩, Or.inl ⟨ha.a2, h⟩⟩
    rcases hf.f3 with h3 | h3
    · exact Or.inl h3
    · exact Or.inr (Or.inr ⟨h3, hf.f7⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    office := some .director
    charterPay := some .cap
    soleShareholder := some false
    allocator := some .notBoard
    paidAs := some .salary
    meetingPay := some .absent }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C2025Da214605
