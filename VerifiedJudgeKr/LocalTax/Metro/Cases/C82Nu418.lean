import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1983-11-22 선고 82누418 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-11-22_82누418.md` (sha256 `42621220137b5fa9…`).
원심: 서울고등법원 1982-07-13 선고 82구169, precedent-kr `세무/하급심/서울고등법원_1982-07-13_82구169.md` (sha256 `ded32ebfe55b87d0…`).
문장 대장: `docs/metro13/ledger/82누418.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C82Nu418

namespace I1

/-!
## 쟁점 82누418-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s9] 원문: "원심판결은 정당하고"

이 판결이 스스로 세운 법리로 증명함: loan_recovery
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.decreeAsOf = none
  /-- [s8] 원문: "지방세법 제138조 제1항 제3호, 동시행령 제102조 제2항에 의하여 등록세중과세대상이 되는 부동산등기는" -/
  f4 : w.basis = .metroCorp
  /-- [s8] 원문: "피고의 이 사건 등록세 중과세처분은 위법하다" -/
  f5 : w.tax = .registration
  /-- [s8] 원문: "1981.1.5. 서울민사지방법원으로 부터 경매개시결정을 얻어 원고가 이를 경락취득하여 같은해 5.22. 그 소유권이전등기를 마친" -/
  f6 : w.regDate = some 19810522
  /-- [원심 서울고등법원 1982-07-13 선고 82구169 · a8] 원문: "원고는 1978.4.14."
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f7 : w.eventKind = .establishment ∧ w.eventDate = some 19780414
  /-- [원심 서울고등법원 1982-07-13 선고 82구169 · a10] 원문: "대도시지역내 법인등기등의 중과세대상지역인 안양시"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f8 : w.eventPlace = some .capital
  /-- [원심 서울고등법원 1982-07-13 선고 82구169 · a10] 원문: "원고가 1981.4.20. 서울민사지방법원으로부터 서울 종로구 부암동 95의 24 대397 평방미터와 위 지상 제1호 연와조와즙 평가건 주택 1동 건평 20평(이하, 이사건 부동산이라고 한다)을 대금 18,700,000원에 경락취득하고"
  상급심에서 파기·배척되지 않음: 처분의 경위·인정사실(다툼 없는 사실)이고 상고심에서 다투어지지 않았다. -/
  f9 : w.acqDate = some 19810420 ∧ w.propPlace = some .seoul
  /-- [s8] 원문: "소외 강 송자에게 금원을 대여하면서 소외 김신웅 소유인 이 사건 부동산에 관하여 근저당설정등기를 경료하였다가 위 소외인이 위 차용금을 변제하지 아니하자 그 담보권의 실행을 위하여 1981.1.5. 서울민사지방법원으로 부터 경매개시결정을 얻어 원고가 이를 경락취득" -/
  f10 : w.usePurpose = some .loanRecovery

theorem holding (w : World) (hf : Findings w) : ¬ Heavy w := by
  have hno : ¬ OwnUse w := by
    simp only [OwnUse, hf.f10, UseQualifies]
    rintro ⟨⟨_, ⟨t, ht, hle⟩ | ⟨a, hq, _⟩⟩, _⟩
    · simp [taxDate, hf.f5, hf.f6] at ht
      subst ht
      exact absurd hle (by decide)
    · rw [hf.f3] at hq
      cases hq
  have hna : ¬ AfterScope w := by
    have hreg : taxDate w = some 19810522 := by simp [taxDate, hf.f5, hf.f6]
    intro h
    rcases h with ⟨⟨_, ht⟩, _⟩ | ⟨_, hon, _⟩ | ⟨_, _, _, _, hu⟩ | ⟨_, _, _, hu⟩
    · rw [hf.f5] at ht
      cases ht
    · obtain ⟨_, hd⟩ := hon
      rcases hd with ⟨t, ht, hle⟩ | ⟨a, hq, _⟩
      · rw [hreg] at ht
        cases ht
        exact absurd hle (by decide)
      · rw [hf.f3] at hq
        cases hq
    · exact hno hu
    · exact hno hu
  refine not_heavy_of_not_scope w hf.f4 (fun hs => hs.elim hna (fun hb => ?_))
  obtain ⟨⟨e, a, he, ha', hlt⟩, _⟩ := hb
  rw [hf.f7.2] at he
  rw [hf.f9.1] at ha'
  cases he
  cases ha'
  exact absurd hlt (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regDate := some 19810522
    eventDate := some 19780414
    eventPlace := some .capital
    acqDate := some 19810420
    propPlace := some .seoul
    usePurpose := some .loanRecovery }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C82Nu418
