import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1993-06-08 선고 92누10548 (등록세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-06-08_92누10548.md` (sha256 `b2701f43546ef06d…`).
문장 대장: `docs/metro13/ledger/92누10548.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C92Nu10548

namespace I1

/-!
## 쟁점 92누10548-1 — hold-out(사후 검증)

법원의 결론: 중과한다(중과 처분이 적법하다)
[s9] 원문: "위 부칙 규정의 적용대상이 아니라고 판단하였는바, 기록과 원심판결 및 관계법령을 검토하여 보면 원심의 위 판단은 정당하고"

**미증명** (no_facts): 법원은 중과 제외 업종 단서(부칙 경과조치)가 적용되지 않는다는 것만 판단했다. 본문 요건을 말하는 문장이 없다: 법인 설립지와 부동산 소재지(당사자 표시의 '부산직할시 동래구청장'뿐이다), 세목·근거 조항을 적은 판단 문장, 부동산 등기일·취득일, 관계되어 취득했다는 판단 구절이 없어 TriggerMet·Scope·Heavy를 끌어낼 수 없다. 단서가 적용되지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법시행령 (1989.8.7. 대통령령 제12773호로 개정되기 전의 것) 부칙 제5조" -/
  f1 : w.decreeBefore = some 12773
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 부칙 규정의 적용대상이 아니라고 판단하였는바" -/
  a1 : ¬ w.exemptIndustry

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Exempt w := by
  exact fun e => ha.a1 e.1.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 12773 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C92Nu10548
