import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1986-01-21 선고 85누630 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-01-21_85누630.md` (sha256 `f286ed56083b9d4f…`).
원심: 대구고등법원 1985-06-21 선고 85구121, precedent-kr `세무/하급심/대구고등법원_1985-06-21_85구121.md` (sha256 `07472d9f86d56978…`).
문장 대장: `docs/metro13/ledger/85누630.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C85Nu630

namespace I1

/-!
## 쟁점 85누630-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s13] 원문: "같은 취지에서 등록세 중과세대상이 아니라고 본 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: loan_recovery
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "1985.8.26. 대통령령 제11751호로 개정되기 전의것" -/
  f2 : w.decreeBefore = some 11751
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [원심 대구고등법원 1985-06-21 선고 85구121 · a11] 원문: "지방세법 제138조 제1항 제3호"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실이고 상고심에서 다투어지지 않았다. -/
  f4 : w.basis = .metroCorp
  /-- [s13] 원문: "등록세 중과세대상이 아니라고 본 원심판단은 정당하고" -/
  f5 : w.tax = .registration
  /-- [원심 대구고등법원 1985-06-21 선고 85구121 · a8] 원문: "원고는 1979.11.26. 설립되어 대구직할시 중구 서성로2가 39의 3에 본점을 두고"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f6 : w.eventKind = .establishment ∧ w.eventDate = some 19791126 ∧ w.eventPlace = some .daegu
  /-- [원심 대구고등법원 1985-06-21 선고 85구121 · a8] 원문: "각 1984.8.16.자 경락을 원인으로 하여"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f7 : w.acqDate = some 19840816
  /-- [원심 대구고등법원 1985-06-21 선고 85구121 · a8] 원문: "같은해 11.2. 원고 명의로 소유권이전등기를 경료하고"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f8 : w.regDate = some 19841102
  /-- [s13] 원문: "이 사건 부동산에 근저당권설정등기를 받고 그 판시와 같은 금전을 대여하였다가 채무자가 원리금을 변제하지 않아 근저당권 실행에 의하여 이를 경락취득한 것" -/
  f9 : w.usePurpose = some .loanRecovery

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  have hno : ¬ OwnUse w := by
    simp only [OwnUse, hf.f9, UseQualifies]
    rintro ⟨_, h, _⟩
    rcases h with h | ⟨t, ht, hlt⟩
    · simp [decreeLacks, hf.f2] at h
    · simp [taxDate, hf.f5, hf.f8] at ht
      subst ht
      exact absurd hlt (by decide)
  have hna : ¬ AfterScope w := by
    intro h
    rcases h with ⟨h, _⟩ | ⟨_, h, _⟩ | ⟨_, _, _, _, h⟩ | ⟨_, _, _, h⟩
    · have h2 := h.2
      rw [hf.f5] at h2
      cases h2
    · have h1 := h.1
      simp [decreeHas, hf.f2] at h1
    · exact hno h
    · exact hno h
  refine not_heavy_of_not_scope w hf.f4 (fun hs => hs.elim hna (fun hb => ?_))
  obtain ⟨⟨e, a, he, ha', hlt⟩, _⟩ := hb
  rw [hf.f6.2.1] at he
  rw [hf.f7] at ha'
  cases he
  cases ha'
  exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 11751
    eventDate := some 19791126
    eventPlace := some .daegu
    acqDate := some 19840816
    regDate := some 19841102
    usePurpose := some .loanRecovery }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C85Nu630
