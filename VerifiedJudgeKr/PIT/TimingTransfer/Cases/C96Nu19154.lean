import VerifiedJudgeKr.PIT.TimingTransfer.Rules

/-!
# 대법원 1997-06-13 선고 96누19154 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-06-13_96누19154.md` (sha256 `90cbf1a9bd5545e1…`).
문장 대장: `docs/pit39/ledger/96누19154.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TimingTransfer.Cases.C96Nu19154

namespace I1

/-!
## 쟁점 96누19154-1 — 이전 시험(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (no_facts): 처분의 귀속연도와 처분 내용이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "변호사인 원고가 소외 종중으로부터 소송사건을 수임" -/
  f1 : w.item = Item.personal
  /-- [s9] 원문: "그에 관한 판결이 1995. 2. 19. 확정" -/
  f2 : w.litigationFinal = some 19950219

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "명백히 부당한 것이라고는 보이지 아니하므로" -/
  a1 : w.disputeReasonable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Ref w 19950219 := by
  exact Ref.disputed _ hf.f2 ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.personal
    litigationFinal := some 19950219 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TimingTransfer.Cases.C96Nu19154
