import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 2003-11-27 선고 2002두2673 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-11-27_2002두2673.md` (sha256 `994f8d94edbcaffe…`).
문장 대장: `docs/pit80/ledger/2002두2673.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C2002Du2673

namespace I3

/-!
## 쟁점 2002두2673-3 — 보정용

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s21] 원문: "원심의 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: omitted_expense
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "실지조사를 하여 원고의 매출누락액을 확인하였으므로" -/
  f1 : w.revenueByAudit = true
  /-- [s20] 원문: "필요경비를 지출하였다는 점에 관한 장부 기타 증빙자료를 전혀 제출하지 아니하고 있어" -/
  f2 : w.extraExpenseUnproven = true

theorem holding (w : World) (hf : Findings w) : NoExpenseEstimate w := by
  exact ⟨hf.f1, Or.inr hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    revenueByAudit := true
    extraExpenseUnproven := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.PIT.Estimate.Cases.C2002Du2673
