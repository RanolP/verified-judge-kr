import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1997-05-16 선고 95누10150 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-05-16_95누10150.md` (sha256 `9e1eb734047851ca…`).
문장 대장: `docs/pit_onehouse/ledger/95누10150.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C95Nu10150

namespace I1

/-!
## 쟁점 95누10150-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "이 사건 아파트의 양도는 1세대 1주택의 비과세 요건에 해당되지 아니한다"

이 판결이 스스로 세운 법리로 증명함: residence_while_owned, transfer_timing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제15조 제1항" -/
  f2 : w.decreeBefore = some 14083
  /-- [s9] 원문: "원고가 1988. 2. 17. 소외 회사로부터 이 사건 아파트를 대금 29,801,000원에 분양받으면서" -/
  f3 : w.subject = .house
  /-- [s9] 원문: "소외 회사로부터 이 사건 아파트를 대금 29,801,000원에 분양받으면서" -/
  f4 : w.rebuilt = false
  /-- [s10] 원문: "원심이 인정한 이 사건 아파트의 양도일인 1992. 11. 10." -/
  f6 : w.transfer = some 19921110
  /-- [s9] 원문: "1991. 10. 14. 원고 앞으로 소유권이전등기를 하게 되자" -/
  f5 : w.regIn = some 19911014
  /-- [s9] 원문: "1991. 11. 7. 소외 회사가 은행으로부터 융자금 6,401,000원을 직접 수령하여 잔금에 충당하였다면" -/
  f7 : w.settledIn = some 19911107

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w.timedIn := by
  apply not_oneHouse_of_not_period
  intro ⟨e, hr, hp⟩
  simp [World.timedIn, RefDate, hf.f3, hf.f6] at hr
  subst hr
  simp [World.timedIn, settleDate, PeriodBy, On, Off, HoldBy, plusYears, hf.f2, hf.f4, hf.f5, hf.f6, hf.f7] at hp

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14083
    settledIn := some 19911107
    regIn := some 19911014
    transfer := some 19921110 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C95Nu10150
