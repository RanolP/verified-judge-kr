import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 1993-07-13 선고 93누6690 (취득세가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-13_93누6690.md` (sha256 `dc802c7e94a220a3…`).
문장 대장: `docs/acq10/ledger/93누6690.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C93Nu6690

namespace I1

/-!
## 쟁점 93누6690-1 — hold-out(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s16] 원문: "같은 취지의 원심판결은 정당하고"

**미증명** (no_facts): 판결문에 처분이 그 비용을 과세표준에 넣었다(costInBase)는 것을 말하는 문장이 없다. 법원은 가사용 승인일 이후의 비용을 포함시켜서는 안 된다고만 하고 처분의 내용은 적지 않았다. 취득시기 이후의 비용이어서 취득가격에서 빠진다는 점(CostOut)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "가사용 승인일 이후 준공검사일까지 그 건물부분에 추가로 소요된 비용을 포함시켜서는 안된다" -/
  a1 : w.costBeforeAcq = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : CostOut w := by
  exact Or.inl ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    costBeforeAcq := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C93Nu6690
