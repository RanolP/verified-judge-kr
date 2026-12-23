import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2009-05-28 선고 2006두16403 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-05-28_2006두16403.md` (sha256 `11fca3998c93ae8c…`).
문장 대장: `docs/nts55/ledger/2006두16403.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2006Du16403

namespace I1

/-!
## 쟁점 2006두16403-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s11] 원문: "원고가 국세청장의 위 심사결정서를 수령한 2004. 6. 15.부터 90일을 훨씬 지난 2005. 3. 7.에야 제기된 것으로서 부적법하다고 할 것이고"

**미증명** (rule_gap): 법원은 재조사를 명한 심사결정서를 수령한 날(2004. 6. 15.)부터 제소기간을 세어 도과로 보았다. 규칙은 이 법리를 변경한 2007두12514 전원합의체에 따라 재조사결정이면 후속 처분의 통지를 받은 날부터 세고(SuitStartU.followup), 결정 통지일부터 세는 SuitStartU.decision은 재조사결정이 아닐 것을 요구한다(f6과 어긋난다). 후속 처분(2004. 9. 8. 감액경정처분)은 처분을 한 날만 적혀 있고 원고가 그 통지를 받은 날은 판결문에 없다. 심판청구를 하지 않았다는 구절도 없다(Final). 심사결정서 수령일부터 세면 기간을 넘겼다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고는 2002. 11. 1. 원고에게 1997년 종합소득세를 부과하는 처분(이하 ‘당초 처분’이라 한다)을 하였고" -/
  f1 : w.tax = .national
  /-- [s10] 원문: "피고는 2002. 11. 1. 원고에게 1997년 종합소득세를 부과하는 처분(이하 ‘당초 처분’이라 한다)을 하였고" -/
  f2 : w.dispDate = some 20021101
  /-- [s10] 원문: "이에 대하여 원고가 2003. 4. 18. 국세심사청구를 하자" -/
  f3 : (w.claim .review).made = true
  /-- [s10] 원문: "이에 대하여 원고가 2003. 4. 18. 국세심사청구를 하자" -/
  f4 : (w.claim .review).filed = some 20030418
  /-- [s10] 원문: "국세청장은 2004. 6. 8. 원고가 소외 주식회사(이하 ‘소외 회사’라 한다)의 사실상 대표자 역할을 하였는지 여부와 상여처분액의 실제 귀속 여부를 재조사하여 그 과세표준과 세액을 경정하라는 내용의 심사결정을 하였고" -/
  f5 : (w.claim .review).decided = some 20040608
  /-- [s10] 원문: "재조사하여 그 과세표준과 세액을 경정하라는 내용의 심사결정을 하였고" -/
  f6 : (w.claim .review).reinvest = true
  /-- [s10] 원문: "2004. 6. 15. 원고가 위 심사결정서를 수령하였으며" -/
  f7 : (w.claim .review).notice = some 20040615
  /-- [s11] 원문: "90일을 훨씬 지난 2005. 3. 7.에야 제기된 것" -/
  f8 : w.suitFiled = some 20050307

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Mandatory w ∧ DecisionNoticed w .review 20040615 ∧ ¬ SuitWithin w 20040615 20050307 := by
  refine ⟨Or.inl hf.f1, noticed_self w hf.f7, ?_⟩
  apply not_suitWithin_of_gap
  decide

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20021101
    claim := fun s => match s with
      | .review => { made := true, filed := some 20030418, decided := some 20040608, reinvest := true, notice := some 20040615 }
      | _ => {}
    suitFiled := some 20050307 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2006Du16403
