import VerifiedJudgeKr.LocalTax.Luxury.Rules

/-!
# 대법원 1992-09-22 선고 92누930 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-22_92누930.md` (sha256 `623483061f97e6d1…`).
문장 대장: `docs/lux13/ledger/92누930.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Luxury.Cases.C92Nu930

namespace I1

/-!
## 쟁점 92누930-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s13] 원문: "비록 영업허가가 일시 존속하고 있었다고 하더라도 위 규정을 들어 고급오락장을 취득하였다고 할 수는 없다 할 것이다"

**미증명** (no_facts): 과세관청이 무엇을 근거로 어떤 처분을 했는지(처분의 근거 ground, 세목)를 직접 말하는 문장이 판결문에 없다. Heavy w는 ground에 따라 정해지므로 ¬ Heavy w를 끌어낼 수 없다(시범 97누9154와 같은 기준). 취득 당시 그 용도에 사용되지 않았다는 것(¬ Used w)만 부분 증명했다. ground = .entertainment가 주어지면 not_heavy_of_not_used로 결론이 나온다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "위 건물 2층에 있었던 고급오락장시설인 판시 룸싸롱의 영업시설이 1990.5.3. 이전에 모두 철거된 상태" -/
  f1 : w.operating = false
  /-- [s8] 원문: "위 건물 2층에 있었던 고급오락장시설인 판시 룸싸롱의 영업시설이 1990.5.3. 이전에 모두 철거된 상태" -/
  f2 : w.facilitiesKept = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이 사건 건물의 취득 당시의 현황이 고급오락장이 아니었고" -/
  a1 : ¬ w.inSubstance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Used w := by
  intro h
  rcases h with h | h | h
  · simp [hf.f1] at h
  · simp [hf.f2] at h
  · exact ha.a1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Luxury.Cases.C92Nu930
