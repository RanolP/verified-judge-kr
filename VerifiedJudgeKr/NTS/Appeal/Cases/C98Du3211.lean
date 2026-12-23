import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1998-05-26 선고 98두3211 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-05-26_98두3211.md` (sha256 `ec7dfd62b954fdc2…`).
문장 대장: `docs/nts55/ledger/98두3211.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C98Du3211

namespace I1

/-!
## 쟁점 98두3211-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s12] 원문: "이 사건 소가 적법한 제소기간을 도과하였다고 판단한 원심은 정당하고"

**미증명** (rule_gap): 법원은 재조사하여 경정하라는 심판결정의 결정서를 받은 날(1996. 9. 6.)부터 제소기간을 세어 도과로 보았다(감액경정결정에 별도의 쟁송수단을 인정할 특별한 사정이 없으면 당초 처분 기준). 규칙은 2007두12514 전원합의체 이후의 법리만 담아, 재조사결정이면 후속 처분의 통지를 받은 날부터 세고(SuitStartU.followup) 결정 통지일 기산(SuitStartU.decision)은 재조사결정이 아닐 때만 쓴다. 이 판결의 법리는 규칙에 없다. 후속 처분(1996. 11. 19. 감액경정결정)의 통지를 받은 날도 판결문에 없다(법원은 고지 여부가 영향이 없다고 했다). 구법의 기각 간주(DeemedAt)는 보정기간에 관한 구절이 없어 쓸 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "합계 금 4,335,271,190원의 상속세를 부과고지한 사실" -/
  f1 : w.tax = .national
  /-- [s8] 원문: "1995. 4. 1. 그 상속인들인 원고들에 대하여 합계 금 4,335,271,190원의 상속세를 부과고지한 사실" -/
  f2 : w.dispDate = some 19950401
  /-- [s8] 원문: "원고들이 이에 불복하여 심사청구를 거쳐" -/
  f3 : (w.claim .review).made = true
  /-- [s8] 원문: "1995. 7. 12. 심판청구를 제기하자" -/
  f4 : (w.claim .tribunal).made = true
  /-- [s8] 원문: "1995. 7. 12. 심판청구를 제기하자" -/
  f5 : (w.claim .tribunal).filed = some 19950712
  /-- [s8] 원문: "국세심판소는 1996. 9. 5." -/
  f6 : (w.claim .tribunal).decided = some 19960905
  /-- [s8] 원문: "사용처가 분명하지 아니하여 상속세과세가액에 산입할 금액은 재조사하여 이를 경정한다는 내용의 심판결정을 하였고" -/
  f7 : (w.claim .tribunal).reinvest = true
  /-- [s8] 원문: "원고들의 대리인인 세무사 소외 2는 1996. 9. 6. "이 재결에 이의가 있을 때에는 이 결정서를 받은 날로부터 60일 이내에 행정소송을 제기할 수 있습니다."라는 내용이 부기된 위 심판결정을 송달받은 사실" -/
  f8 : (w.claim .tribunal).notice = some 19960906
  /-- [s8] 원문: "1997. 2. 15.에야 제기된 것으로" -/
  f9 : w.suitFiled = some 19970215

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Mandatory w ∧ Final w .tribunal ∧ DecisionNoticed w .tribunal 19960906 ∧ ¬ SuitWithin w 19960906 19970215 := by
  refine ⟨Or.inl hf.f1, Or.inl ⟨rfl, hf.f4⟩, Or.inl hf.f8, ?_⟩
  apply not_suitWithin_of_gap
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 19950401
    claim := fun s => match s with
      | .review => { made := true }
      | .tribunal => { made := true, filed := some 19950712, decided := some 19960905, notice := some 19960906, reinvest := true }
      | _ => {}
    suitFiled := some 19970215 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C98Du3211
