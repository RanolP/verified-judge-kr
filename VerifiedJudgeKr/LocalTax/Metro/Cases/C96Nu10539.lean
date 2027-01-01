import VerifiedJudgeKr.LocalTax.Metro.Rules

/-!
# 대법원 1997-11-28 선고 96누10539 (등록세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-11-28_96누10539.md` (sha256 `dd142c1886122a5e…`).
문장 대장: `docs/metro13/ledger/96누10539.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Metro.Cases.C96Nu10539

namespace I1

/-!
## 쟁점 96누10539-1 — hold-out(사후 검증)

법원의 결론: 중과하지 않는다
[s11] 원문: "위 주례영업소는 등록세 중과요건으로서의 지점에 해당할 여지는 없다고 할 것이다"

**미증명** (no_facts): 판결문에 부동산등기일(납세의무 성립일)을 적은 문장이 없다. 규칙의 `BranchOk`는 대통령령 제11399호(1984. 4. 6.) 전에는 사업자등록을 요구하지 않으므로, 등기일이 없으면 `¬ Off w 11399 19840406`을 끌어낼 수 없어 `¬ TriggerMet w`가 닫히지 않는다. 사업자등록을 하지 않았고 등록 예외에도 들지 않는다는 점은 옮겼고, 그 버전 조건 아래에서 중과되지 않는다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [s11] 원문: "위 주례영업소는 등록세 중과요건으로서의 지점에 해당할 여지는 없다" -/
  f2 : w.tax = .registration
  /-- [s11] 원문: "위 주례영업소는 등록세 중과요건으로서의 지점에 해당할 여지는 없다" -/
  f3 : w.basis = .metroCorp
  /-- [s11] 원문: "이 사건에서 문제된 원고 법인의 주례영업소는" -/
  f4 : w.eventKind = .branch
  /-- [s11] 원문: "주례영업소는 부가가치세법 규정에 의한 사업자등록은 물론 법인세법 규정에 의한 사업자등록도 아니하였다는 것인바" -/
  f5 : w.branchRegistered = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "법인세법상 법인세 납부의무가 있는 영리법인으로서 법인세법에 의한 사업자등록이 가능함에도 위 주례영업소에 대하여 별도로 사업자등록을 아니한 이상" -/
  a1 : ¬ w.regExcused

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Off w 11399 19840406 → ¬ Heavy w := by
  intro hoff
  apply not_heavy_of_not_trigger w hf.f3
  simp only [TriggerMet, hf.f4]
  intro ⟨_, ⟨_, h⟩, _⟩
  rcases h with h | h | h
  · simp [hf.f5] at h
  · exact ha.a1 h
  · exact hoff h.1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    eventKind := .branch
    branchRegistered := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Metro.Cases.C96Nu10539
