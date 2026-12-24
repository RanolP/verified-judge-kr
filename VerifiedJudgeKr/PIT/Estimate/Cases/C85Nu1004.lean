import VerifiedJudgeKr.PIT.Estimate.Rules

/-!
# 대법원 1987-10-13 선고 85누1004 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-10-13_85누1004.md` (sha256 `ade65ca12770ff39…`).
문장 대장: `docs/pit80/ledger/85누1004.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Estimate.Cases.C85Nu1004

namespace I2

/-!
## 쟁점 85누1004-2 — hold-out(사후 검증)

법원의 결론: 과세(쟁점에 관한 처분·원심)를 지지한다
[s18] 원문: "원고의 주장을 배척한 조처는 정당하고"

이 판결이 스스로 세운 법리로 증명함: omitted_expense
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고가 위 각 사업년도의 소득을 실지조사에의하여 결정함에 있어" -/
  f1 : w.revenueByAudit = true
  /-- [s9] 원문: "위 유류대금이 손금으로 계상되지 아니하였다는 점에 부합하는 증인들의 증언을 배척한 조처들은 모두 수긍이 가고" -/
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

end I2

end VJK.PIT.Estimate.Cases.C85Nu1004
