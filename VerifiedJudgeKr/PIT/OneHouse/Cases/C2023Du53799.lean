import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2023-12-21 선고 2023두53799 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-12-21_2023두53799.md` (sha256 `7a6518ea7722d5cc…`).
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

**미증명** (no_facts): 대법원 판결문에는 법리와 원심 판단의 수긍만 있고 사실관계가 없다. 양도 주택, 양도일, 세대가 가진 다른 주택(공동상속받은 주택)의 존재·소유자·취득 경위, 상속개시 당시 피상속인과 1세대였다는 사실을 인정한 구절이 없어 양도일 현재 다른 주택이 주택 수에 들어간다는 것(Counts)을 세울 수 없다. 특례 불적용 판단만 판단 전제로 옮겼다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2020. 8. 18. 법률 제17477호로 개정되기 전의 것) 제89조 제1항 제3호 (나)목" -/
  f1 : w.lawBefore = some 17477
  /-- [m1] 원문: "구 소득세법 시행령(2020. 2. 11. 대통령령 제30395호로 개정되기 전의 것) 제155조 제2항, 제3항" -/
  f2 : w.decreeBefore = some 30395
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 특례조항은 원칙적으로 상속개시 당시 상속인과 피상속인이 1세대인 경우에는 적용되지 않는다고 보아, 이와 같은 전제에서 이루어진 이 사건 처분이 적법하다고 판단하였다" -/
  a1 : ∀ o, o ∈ w.others → o.how = .inherited → ¬ w.specialApplies o

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 17477
    decreeBefore := some 30395 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2023Du53799
