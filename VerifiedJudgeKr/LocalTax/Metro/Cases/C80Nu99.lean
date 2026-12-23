import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1981-12-22 선고 80누99 (등록세등부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1981-12-22_80누99.md` (sha256 `a79ad3f2905f5892…`).
문장 대장: `docs/metro13/ledger/80누99.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C80Nu99

namespace I1

/-!
## 쟁점 80누99-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "등록세를 중과한 처분은 위의 법령에 근거한 적법한 처분이라 할 것인바"

**미증명** (no_facts): (1) 부동산 소재지를 적은 문장이 없다(PropOk). (2) 1977. 9. 20. 전 시행령에서 규칙(AfterScope 넷째 갈래, 79누73)은 '직접 그 업무에 사용하기 위하여 취득'(ownUse)을 요구하는데 이 판결문에는 그 판단 구절이 없다. 법원은 당시 시행령이 전입 이후의 등기에 관해 아무 규정을 두지 않았더라도 법 제138조 제1항 제3호 후단과 부칙 제5항으로 중과할 수 있다고 했을 뿐 용도를 따지지 않았다(이 점에서 규칙이 이 판결의 법리보다 요건을 하나 더 둔다). 부분 증명: 전입 요건(TriggerMet), 전입 이후의 등기(AfterEvent), 1977. 9. 20. 개정 전 시행령 적용(Off).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "전입한 이후 1977.4.25 취득한 본건 부동산 소유권이전등기에 대하여 등록세를 중과한 처분" -/
  f1 : w.basis = .metroCorp
  /-- [s9] 원문: "등록세를 중과한 처분" -/
  f2 : w.tax = .registration
  /-- [s9] 원문: "원고가 1975.5.15 그 본점을 수원시에서 서울특별시내로 전입한" -/
  f3 : w.eventKind = .relocation
  /-- [s9] 원문: "원고가 1975.5.15 그 본점을 수원시에서 서울특별시내로 전입한" -/
  f4 : w.eventDate = some 19750515
  /-- [s9] 원문: "원고가 1975.5.15 그 본점을 수원시에서 서울특별시내로 전입한" -/
  f5 : w.fromPlace = some .capital ∨ w.fromPlace = some .outside
  /-- [s9] 원문: "원고가 1975.5.15 그 본점을 수원시에서 서울특별시내로 전입한" -/
  f6 : w.eventPlace = some .seoul
  /-- [s9] 원문: "원고가 1975.5.15 그 본점을 수원시에서 서울특별시내로 전입한" -/
  f7 : w.moved = some true
  /-- [s9] 원문: "1977.4.25 취득한 본건 부동산 소유권이전등기" -/
  f8 : w.regDate = some 19770425
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f10 : w.decreeAsOf = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.lawBefore = none

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : TriggerMet w ∧ AfterEvent w ∧ Off w 8697 19770920 := by
  have ht : taxDate w = some 19770425 := by simp [taxDate, hf.f2, hf.f8]
  refine ⟨?_, ⟨19750515, 19770425, hf.f4, hf.f8, by decide⟩, Or.inr ⟨19770425, ht, by decide⟩⟩
  simp only [TriggerMet, hf.f3]
  refine ⟨?_, Or.inl hf.f7⟩
  have hno : ¬ InMetro w .capital := by
    intro h
    rcases h with ⟨_, h2⟩ | ⟨_, ⟨t, h2, hle⟩ | ⟨a, h2, _⟩⟩
    · rw [hf.f2] at h2
      cases h2
    · rw [ht] at h2
      cases h2
      exact absurd hle (by decide)
    · rw [hf.f10] at h2
      cases h2
  rcases hf.f5 with h | h
  · exact ⟨.capital, .seoul, h, hf.f6, trivial, Or.inl ⟨Or.inl hno, Or.inl (by decide)⟩⟩
  · exact ⟨.outside, .seoul, h, hf.f6, trivial, Or.inl ⟨Or.inl (fun h => h), Or.inl (by decide)⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .relocation
    eventDate := some 19750515
    fromPlace := some .outside
    eventPlace := some .seoul
    moved := some true
    regDate := some 19770425 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C80Nu99
