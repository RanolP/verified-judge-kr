import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2023-12-21 선고 2023두53799 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-12-21_2023두53799.md` (sha256 `7a6518ea7722d5cc…`).
원심: 수원고등법원 2023-09-08 선고 2022누15178, precedent-kr `세무/하급심/수원고등법원_2023-09-08_2022누15178.md` (sha256 `d1d42dd7d0624e55…`).
제1심: 수원지방법원 2022-10-26 선고 2021구단7055, precedent-kr `세무/하급심/수원지방법원_2022-10-26_2021구단7055.md` (sha256 `ed31f5082ae027fa…`).
문장 대장: `docs/pit_onehouse/ledger/2023두53799.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2023Du53799

namespace I1

/-!
## 쟁점 2023두53799-1 — 옛 검증용(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s17] 원문: "이러한 원심의 판단은 정당하고"

**미증명** (rule_gap): 제1심에서 양도일과 공동상속주택(2013. 2. 23. 상속, 보유 중)을 가져와 그 주택이 주택 수에 들어간다는 것(¬ Alone w)까지 부분 증명했다. 남은 다툼은 상속개시 당시 피상속인과 1세대였던 상속인에게 공동상속주택 특례(시행령 제155조 제3항)가 적용되는지인데 그 요건을 옮긴 규칙이 없다. 기존 평가 전제(상속 주택에는 특례가 적용되지 않는다, s16)는 다툼에 대한 답 그 자체라서 ¬ OneHouse w까지 올리지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2020. 8. 18. 법률 제17477호로 개정되기 전의 것) 제89조 제1항 제3호 (나)목" -/
  f1 : w.lawBefore = some 17477
  /-- [m1] 원문: "구 소득세법 시행령(2020. 2. 11. 대통령령 제30395호로 개정되기 전의 것) 제155조 제2항, 제3항" -/
  f2 : w.decreeBefore = some 30395
  /-- [제1심 수원지방법원 2022-10-26 선고 2021구단7055 · b14] 원문: "원고는 2019. 11. 15. 이 사건 양도주택을 양도하면서"
  상급심에서 파기·배척되지 않음: 처분 경위의 다툼 없는 사실(b17). 원심이 제1심을 인용(a10)했고 상고 기각(s19) -/
  f3 : w.transfer = some 20191115
  /-- [제1심 수원지방법원 2022-10-26 선고 2021구단7055 · b9] 원문: "원고의 배우자(소외 1)는 2013. 2. 23. 사망하였고, 상속인들의 협의분할에 의해 원고는 아래와 같이 상속받은"
  상급심에서 파기·배척되지 않음: 처분 경위의 다툼 없는 사실(b17) -/
  f4 : ∃ o, o ∈ w.others ∧ o.kind = .house ∧ o.owner = .self ∧ o.how = .inherited ∧ o.acquired = some 20130223 ∧ o.disposed = none
  /-- [원심 수원고등법원 2023-09-08 선고 2022누15178 · a12] 원문: "피상속인과 상속인이 상속 개시 당시 1세대이었던 원고"
  상급심에서 파기·배척되지 않음: 원심의 판단이고 b36도 동일세대라고 한다. 상고 기각(s19) -/
  f5 : ∃ o, o ∈ w.others ∧ o.how = .inherited ∧ o.acquired = some 20130223 ∧ o.decedentSameHousehold = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 특례조항은 원칙적으로 상속개시 당시 상속인과 피상속인이 1세대인 경우에는 적용되지 않는다고 보아, 이와 같은 전제에서 이루어진 이 사건 처분이 적법하다고 판단하였다" -/
  a1 : ∀ o, o ∈ w.others → o.how = .inherited → o.decedentSameHousehold = true → ¬ w.specialApplies o

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Alone w := by
  intro h
  obtain ⟨o, ho, hk, how, _, hacq, hdis⟩ := hf.f4
  refine h o ho ⟨Or.inl how, by simp [IsHouse, hk], fun t ht => ?_⟩
  rw [hf.f3] at ht
  cases ht
  simp [Holding.heldAt, hacq, hdis]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 17477
    decreeBefore := some 30395
    others := [{ how := .inherited, acquired := some 20130223, decedentSameHousehold := true }]
    transfer := some 20191115 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2023Du53799
