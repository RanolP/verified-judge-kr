import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 1999-09-21 선고 98두11830 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-09-21_98두11830.md` (sha256 `f86c6eae183620dc…`).
문장 대장: `docs/gift2/ledger/98두11830.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C98Du11830

namespace I1

/-!
## 쟁점 98두11830-1 — hold-out(사후 검증)

법원의 결론: 과세할 수 있다(처분을 받아들인다)
[s11] 원문: "양수인인 원고에게 증여세를 과세할 수 있다"

**미증명** (no_facts): 다툼은 이중과세인데 원고(수증자)에게 소득세가 부과되지 않았다는 사실이 적혀 있지 않다. 저가양수 과세요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고가 그 친족으로부터" -/
  f1 : w.fromRelative

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "현저히 저렴한 가액의 대가로써 주식을 양수한" -/
  a1 : w.muchLower

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Holds w .relativeCheap := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fromRelative := True, muchLower := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.ScopeLedger.Cases.C98Du11830
