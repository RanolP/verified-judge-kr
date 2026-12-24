import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1986-03-25 선고 86누30 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-03-25_86누30.md` (sha256 `f6dc6e321a48fb78…`).
문장 대장: `docs/cit40/ledger/86누30.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C86Nu30

namespace I1

/-!
## 쟁점 86누30-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 처분이 임대료를 산입한 각 사업연도의 기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 임대료를 단독으로 징수취득" -/
  f1 : w.item = Item.lease
  /-- [s9] 원문: "1983.9.13 상고허가 신청 기각되어 확정" -/
  f2 : w.litigationFinal = some 19830913

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 임대료 지급을 거절하여 온" -/
  a1 : w.disputeReasonable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Ref w 19830913 := by
  exact Ref.disputed _ hf.f2 ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.lease
    litigationFinal := some 19830913 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C86Nu30
