import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2010-06-25 선고 2007두12514 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-06-25_2007두12514.md` (sha256 `0afbfcbd37033623…`).
문장 대장: `docs/nts55/ledger/2007두12514.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2007Du12514

namespace I1

/-!
## 쟁점 2007두12514-1 — 보정용

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s16] 원문: "이 사건 심사청구는 원고가 피고로부터 이 사건 재조사결정에 따른 후속 처분의 통지를 받은 날인 2005. 10. 24.부터 90일 이내에 제기된 것으로서 적법하다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: reinvestigation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 부가가치세 부과처분에 대한 이의신청을 하자" -/
  f1 : w.tax = .national
  /-- [s15] 원문: "원고가 2005. 6. 29. 피고에게 이 사건 부가가치세 부과처분에 대한 이의신청을 하자" -/
  f2 : (w.claim .objection).made = true
  /-- [s15] 원문: "원고가 2005. 6. 29. 피고에게 이 사건 부가가치세 부과처분에 대한 이의신청을 하자" -/
  f3 : (w.claim .objection).filed = some 20050629
  /-- [s15] 원문: "피고는 2005. 7. 27. 이 사건 재조사결정을 한 사실" -/
  f4 : (w.claim .objection).decided = some 20050727
  /-- [s15] 원문: "피고는 2005. 7. 27. 이 사건 재조사결정을 한 사실" -/
  f5 : (w.claim .objection).reinvest = true
  /-- [s16] 원문: "원고가 피고로부터 이 사건 재조사결정에 따른 후속 처분의 통지를 받은 날인 2005. 10. 24." -/
  f6 : (w.claim .objection).followup = some 20051024
  /-- [s15] 원문: "원고는 2005. 10. 28. 국세청장에게 이 사건 심사청구를 한 사실" -/
  f7 : (w.claim .review).made = true
  /-- [s15] 원문: "원고는 2005. 10. 28. 국세청장에게 이 사건 심사청구를 한 사실" -/
  f8 : (w.claim .review).filed = some 20051028

theorem holding (w : World) (hf : Findings w) : ClaimTimely w .review := by
  exact .within 20051024 20051028 hf.f8 (.followup .objection 20051024 trivial hf.f5 hf.f6)
    (claimWithin_of_le60 w _ _ (by decide))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    claim := fun s => match s with
      | .objection => { made := true, filed := some 20050629, decided := some 20050727, reinvest := true, followup := some 20051024 }
      | .review => { made := true, filed := some 20051028 }
      | _ => {} }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2007Du12514
