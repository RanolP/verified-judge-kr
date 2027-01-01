import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 2006-12-07 선고 2005두4106 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-12-07_2005두4106.md` (sha256 `f3379ff48731a7ae…`).
문장 대장: `docs/nts55/ledger/2005두4106.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C2005Du4106

namespace I1

/-!
## 쟁점 2005두4106-1 — 보정용

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s10] 원문: "이 사건 소는 필요적 전심절차를 거치지 아니한 채 제기된 것으로서 부적법하다 할 것"

이 판결이 스스로 세운 법리로 증명함: corporate_owner_pair
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1997년 귀속 종합소득세 411,681,420원을, 1998년 귀속 종합소득세 68,684,020원을 부과·고지한 사실" -/
  f1 : w.tax = .national
  /-- [s8] 원문: "2001. 7. 2. 원고에 대하여 1997년 귀속 종합소득세 411,681,420원을" -/
  f2 : w.dispDate = some 20010702
  /-- [s8] 원문: "위 심사청구 이외에 이 사건 각 종합소득세 부과처분을 대상으로 하는 별도의 전심절차를 거친 바는 없는 사실" -/
  f3 : (w.claim .tribunal).made = false
  /-- [s8] 원문: "원고는 2002. 2. 6. 이 사건 각 종합소득세 부과처분의 취소를 구하는 이 사건 소를 제기하였으나" -/
  f4 : w.suitFiled = some 20020206
  /-- [s8] 원문: "수원세무서장의 1997년 및 1998년 각 법인세 부과처분 및 인정상여처분이 정당하다는 이유로 기각결정을 하였고" -/
  f5 : w.priorMerits = true
  /-- [s8] 원문: "불복사유서 중 ‘청구취지’란에는 ‘1997년 및 1998년 각 법인세 부과처분 및 인정상여처분에 대한 취소결정을 구한다.’는 취지로" -/
  f6 : (w.claim .review).made = false
  /-- [s9] 원문: "동방전자부품에 대한 법인세 부과처분과 원고에 대한 이 사건 각 종합소득세 부과처분은 모두 손금에 산입한 금액 일부가 가공의 거래라는 이유로 손금불산입함으로써 발생한 동일 법인소득에 근거를 둔 것" -/
  f7 : w.priorPair = some .corporateAndOwner

theorem holding (w : World) (hf : Findings w) : Unlawful w ∧ ¬ Excused w := by
  have hi : IndependentPair w := Or.inr (Or.inl hf.f7)
  refine ⟨unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 hf.f6 hf.f3), ?_⟩
  intro h
  cases h with
  | general _ _ _ hn => exact hn hi
  | superseding _ _ _ hn _ => exact hn hi

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20010702
    suitFiled := some 20020206
    priorMerits := true
    priorPair := some .corporateAndOwner }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2005Du4106
