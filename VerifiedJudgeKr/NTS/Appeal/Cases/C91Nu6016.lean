import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1992-03-31 선고 91누6016 (탈세보상금불지급처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-03-31_91누6016.md` (sha256 `dba5c42033bd7953…`).
문장 대장: `docs/nts55/ledger/91누6016.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C91Nu6016

namespace I1

/-!
## 쟁점 91누6016-1 — hold-out(사후 검증)

법원의 결론: 전심 요건의 흠 또는 기간 도과로 부적법하다
[s13] 원문: "이 사건 소는 부적법한 것이라고 판단하였는바, 관계 증거 및 기록과 위에서 판시한 법리에 비추어 볼때, 원심의 위와 같은 인정판단은 정당한 것으로 수긍이 되고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 국세기본법에 규정된 심사청구 및 심판청구 등의 전심절차를 거치지 아니하였음을 자인하고 있을 뿐만 아니라 위와 같은 전심절차를 거쳤음을 인정할 증거도 없으며" -/
  f1 : (w.claim .review).made = false
  /-- [s13] 원문: "원고가 국세기본법에 규정된 심사청구 및 심판청구 등의 전심절차를 거치지 아니하였음을 자인하고 있을 뿐만 아니라 위와 같은 전심절차를 거쳤음을 인정할 증거도 없으며" -/
  f2 : (w.claim .tribunal).made = false
  /-- [s13] 원문: "원고가 늦어도 1990.11.5.에는 이 사건 처분이 있은 것을 알았다고 볼 것이고" -/
  f3 : ∃ d, w.dispKnown = some d ∧ toDays d ≤ toDays 19901105

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "같은법 제55조에 규정하는 처분인, 세법(조세범처벌절차법)에 의한 처분에 해당하는 이 사건 처분" -/
  a1 : w.tax = .national

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unlawful w := by
  exact unlawful_of_notExhausted w (notExhausted_of_none w ha.a1 hf.f1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispKnown := some 19901105 }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, ⟨19901105, rfl, Nat.le_refl _⟩⟩, ⟨rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C91Nu6016
