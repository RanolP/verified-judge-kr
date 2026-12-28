import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2015-02-12 선고 2014므4871 (친생자관계부존재확인및인지청구)

원문: precedent-kr `가사/대법원/대법원_2015-02-12_2014므4871.md` (sha256 `100b279711ff6d5f…`).
문장 대장: `docs/parent847/ledger/2014므4871.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2014Meu4871

namespace I1

/-!
## 쟁점 2014므4871-1 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: death_known
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "검사를 상대로 제기한 이 사건 친생자관계부존재확인의 소" -/
  f1 : w.suit = some .nonParentage
  /-- [s10] 원문: "검사를 상대로 제기한 이 사건 친생자관계부존재확인의 소" -/
  f2 : w.defendant = some .prosecutor
  /-- [s10] 원문: "망 소외 1이 1999. 7. 13. 사망한 사실, 원고가 그 무렵 망 소외 1이 사망한 것을 알았던 사실" -/
  f3 : w.eventOn = some 19990713 ∧ w.knownBy = some 19991231
  /-- [s10] 원문: "원고가 1970. 6. 25. 망 소외 2가 사망한 것을 알았던 사실" -/
  f4 : ∃ a, w.adultOn = some a ∧ a ≤ 19900625
  /-- [s10] 원문: "원고가 망 소외 1의 사망을 안 날부터 2년이 경과한 2013. 8. 1. 제기된 사실" -/
  f5 : w.filedFrom = some 20130801 ∧ w.filedBy = some 20130801

theorem holding (w : World) (hf : Findings w) : Untimely w := by
  obtain ⟨a, ha, hle⟩ := hf.f4
  refine Or.inr (Or.inl ⟨.death, 19991231, 20130801, _, ?_, ⟨19991231, hf.f3.2, ?_⟩, hf.f5.1, rfl, ?_⟩)
  · simp [clockOf, hf.f1, hf.f2]
  · rw [if_pos (Or.inl rfl)]
    exact Or.inr ⟨a, ha, (Nat.max_eq_left (Nat.le_trans hle (by decide))).symm⟩
  · split <;> decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    defendant := some .prosecutor
    eventOn := some 19990713
    knownBy := some 19991231
    adultOn := some 19900625
    filedFrom := some 20130801
    filedBy := some 20130801 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014므4871-2 — 보정용

법원의 결론: 제소기간(제척기간)이 지났다
[s11] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: death_known
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "망 소외 2의 친생자임의 인지를 구하며 검사를 상대로 제기한 이 사건 인지청구의 소" -/
  f1 : w.suit = some .recognition
  /-- [s10] 원문: "검사를 상대로 제기한 이 사건 인지청구의 소" -/
  f2 : w.defendant = some .prosecutor
  /-- [s10] 원문: "원고가 망 소외 2의 친생자임의 인지를 구하며" -/
  f3 : w.plaintiff = some .child
  /-- [s10] 원문: "망 소외 2가 1952. 10. 15. 사망한 사실" -/
  f4 : w.eventOn = some 19521015
  /-- [s10] 원문: "원고가 1970. 6. 25. 망 소외 2가 사망한 것을 알았던 사실" -/
  f5 : w.knownBy = some 19700625
  /-- [s10] 원문: "원고가 망 소외 2의 사망을 안 날부터 2년이 경과한 2013. 8. 1. 제기된 사실" -/
  f6 : w.filedFrom = some 20130801 ∧ w.filedBy = some 20130801

theorem holding (w : World) (hf : Findings w) : Untimely w := by
  refine Or.inr (Or.inl ⟨.death, 19900625, 20130801, _, ?_, ⟨19700625, hf.f5, ?_⟩, hf.f6.1, rfl, ?_⟩)
  · simp [clockOf, hf.f1, hf.f2]
  · simp
  · split <;> decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .recognition
    defendant := some .prosecutor
    plaintiff := some .child
    eventOn := some 19521015
    knownBy := some 19700625
    filedFrom := some 20130801
    filedBy := some 20130801 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Parentage.Cases.C2014Meu4871
