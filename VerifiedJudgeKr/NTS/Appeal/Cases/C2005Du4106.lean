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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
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

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고는 동방전자부품의 대표이사 자격으로 위 각 법인세 부과처분 및 인정상여처분에 대하여 심사청구를 한 것으로 보이고" -/
  a1 : (w.claim .review).made = false
  /-- [s9] 원문: "중복하여 전심절차를 거칠 필요가 없는 경우에도 해당하지 않는다 할 것이다" -/
  a2 : ¬ Excused w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w ∧ ¬ Excused w := by
  refine ⟨?_, ?_⟩
  · exact unlawful_of_notExhausted w (notExhausted_of_none w hf.f1 ha.a1 hf.f3)
  · exact ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20010702
    suitFiled := some 20020206
    priorMerits := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ⟨rfl, ?_⟩⟩
  intro h
  cases h with
  | general _ ho _ => exact ho
  | superseding hs _ _ => exact absurd hs (by decide)

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C2005Du4106
