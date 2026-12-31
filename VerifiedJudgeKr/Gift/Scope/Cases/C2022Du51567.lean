import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2023-10-26 선고 2022두51567 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-10-26_2022두51567.md` (sha256 `9153b0ab812e7ec0…`).
문장 대장: `docs/gift2/ledger/2022두51567.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2022Du51567

namespace I1

/-!
## 쟁점 2022두51567-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s34] 원문: "과세요건을 충족하므로"

**미증명** (no_facts): 전환이익 금액(시행령 기준 1억 원 이상인지)이 판결문에 없다. s34 "과세요건을 충족"은 결론이라 받지 않았다. 부분 증명은 자본거래와 §42③ 비해당만 말한다. §4의2 요건이 따로 필요 없다는 법리는 규칙의 §42①3에 그 요건이 없는 것으로만 반영했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2015. 12. 10. 이를 ○○○ 주식으로 전환하였다" -/
  f1 : w.capitalChange

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s33] 원문: "전환 당시 ○○○와 특수관계에 있었다" -/
  a1 : w.relatedToCounterparty

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.capitalChange ∧ ¬ PracticeException w := by
  exact ⟨hf.f1, fun h => h.1 (Or.inl ha.a1)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    capitalChange := True, relatedToCounterparty := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C2022Du51567
