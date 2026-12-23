import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2003-08-22 선고 2001두3525 (종합토지세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-08-22_2001두3525.md` (sha256 `0f049a55581fc6db…`).
문장 대장: `docs/nts55/ledger/2001두3525.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2001Du3525

namespace I1

/-!
## 쟁점 2001두3525-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s11] 원문: "제소기간 도과로 인하여 부적법하다고 할 것이므로"

**미증명** (no_facts): 규칙 HsaLate.known(및 year)은 심판청구를 하지 않았다는 사실((w.claim .tribunal).made = false)을 요구하는데, 판결문에는 '이의신청을 거치지 아니한 채 바로 심사청구를 한 다음 … 취소소송을 제기'했다는 구절만 있고 심판청구를 하지 않았다고 적은 구절이 없다(made = false는 판결문이 하지 않았다고 적은 때에만 쓸 수 있다). 임의적 전치, 처분 통지일(늦어도 1998. 10. 31.)부터 90일 도과까지는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "그 처분에 따른 종합토지세 등을 모두 납부하고" -/
  f1 : w.tax = .localTax
  /-- [s11] 원문: "이의신청을 거치지 아니한 채" -/
  f2 : (w.claim .objection).made = false
  /-- [s11] 원문: "바로 심사청구를 한 다음" -/
  f3 : (w.claim .review).made = true
  /-- [s11] 원문: "1999. 3. 16.에 이르러서야 비로소 이 사건 취소소송을 제기한 사실" -/
  f4 : w.suitFiled = some 19990316
  /-- [s11] 원문: "납세고지서가 원고에게 송달되어 1998. 10. 31. 그 처분에 따른 종합토지세 등을 모두 납부하고" -/
  f5 : ∃ d, w.dispNotice = some d ∧ toDays d ≤ toDays 19981031

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Optional w ∧ (w.claim .objection).made = false ∧ ∃ b, Known w b ∧ SuitDateU w 19990316 ∧ ¬ HsaWithin w b 19990316 := by
  obtain ⟨d, hd, hle⟩ := hf.f5
  refine ⟨⟨hf.f1, 19990316, hf.f4, by decide, by decide⟩, hf.f2, d, Or.inr (noticed_self w hd), .filed _ hf.f4, ?_⟩
  apply not_hsaWithin_of_gap
  have h : toDays 19981031 + 96 < toDays 19990316 := by decide
  omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    tax := .localTax
    dispNotice := some 19981031
    claim := fun s => match s with
      | .review => { made := true }
      | _ => {}
    suitFiled := some 19990316 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, ⟨19981031, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2001Du3525
