import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1994-03-08 선고 93누17324 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-03-08_93누17324.md` (sha256 `e7b23775a50eb492…`).
문장 대장: `docs/pit_onehouse/ledger/93누17324.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C93Nu17324

namespace I1

/-!
## 쟁점 93누17324-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s11] 원문: "이 사건 아파트분양권의 양도로 인하여 발생하는 소득은 구 소득세법 제5조 제6호 (자)목, 구 같은법시행령 제15조 제1항, 구 같은법시행규칙 제6조 제1항 소정의 비과세소득이라 할 것이다"

이 판결이 스스로 세운 법리로 증명함: member_right_house, member_right_temp, temp_text_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법 (1988.12.26. 법률 제4019호로 개정되기 전의 것) 제5조 제6호(자) 목" -/
  f1 : w.lawBefore = some 4019
  /-- [m1] 원문: "같은법시행령 제15조 제1항 (1988.8.25. 대통령령 제12509호로 개정되기 전의 것) 제2호" -/
  f2 : w.decreeBefore = some 12509
  /-- [s11] 원문: "관리처분계획에 따라 이 사건 아파트분양권을 취득하여 1988.3.17. 이를 양도한 것이라면" -/
  f3 : w.transfer = some 19880317
  /-- [s8] 원문: "이 사건 토지와 무허가주택을 재개발조합에 출자하고, 그 대가로 1987.11.21.자 서울특별시고시 제829호로 인가고시된 관리처분계획에 따라 1988.2.9. 재개발조합으로부터 신축예정의 아파트 중 △동□□□호를 배정받은 사실" -/
  f4 : w.subject = .memberRight
  /-- [s11] 원문: "원고가 1985.1.23.이전에 종전의 무허가주택 및 그 부수토지를 취득하여 보유하다가" -/
  f5 : ∃ a, a ≤ 19850123 ∧ w.acquired = some a
  /-- [s11] 원문: "1987.9.말경 주거이전의 목적으로 다른 주택을 취득하여 주거를 이전한 후 관리처분계획에 따라 이 사건 아파트분양권을 취득하여 1988.3.17. 이를 양도한 것이라면" -/
  f6 : ∃ a m, 19870901 ≤ a ∧ a ≤ 19880317 ∧ m ≤ 19880317 ∧ w.others = [{ acquired := some a, movedIn := some m }]

theorem holding (w : World) (hf : Findings w) : OneHouse w := by
  obtain ⟨a0, ha0, hacq⟩ := hf.f5
  obtain ⟨a, m, ha1, ha2, hm, ho⟩ := hf.f6
  refine ⟨by simp [SubjectOk, hf.f4], Or.inr ⟨{ acquired := some a, movedIn := some m }, ⟨by simp [ho], ?_, ?_⟩, Or.inl ⟨by simp, a, 19880317, rfl, hf.f3, ?_, ?_, ?_⟩⟩, 19880317, ?_, ?_⟩
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
    exact ha2
  · intro o' ho' _
    simpa [ho] using ho'
  · exact ⟨a0, Or.inl hacq, by simp only [Date] at *; omega⟩
  · intro o' ho'
    left
    simpa [ho] using ho'
  · refine Or.inr (Or.inr (Or.inl ⟨by simp [Off, hf.f2, hf.f3], by decide, by decide, ?_, m, rfl, ?_⟩))
    · simp only [plusYears, Date] at *
      omega
    · simp only [plusYears, Date] at *
      omega
  · exact Or.inl ⟨hf.f3, Or.inr (by simp [Off, hf.f2, hf.f3])⟩
  · simp only [PeriodBy]
    refine Or.inr (Or.inl ⟨by simp [On, hf.f2, hf.f3], by simp [Off, hf.f2, hf.f3], Or.inr ⟨a0, Or.inl hacq, ?_⟩⟩)
    simp only [plusYears, Date] at *
    omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4019
    decreeBefore := some 12509
    transfer := some 19880317
    subject := .memberRight
    acquired := some 19850123
    others := [{ acquired := some 19870930, movedIn := some 19870930 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ⟨19850123, ?_, ?_⟩, ⟨19870930, 19870930, ?_, ?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C93Nu17324
