import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1992-07-28 선고 92누4987 (종합소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-28_92누4987.md` (sha256 `4b3db67e37e715bf…`).
문장 대장: `docs/cit67/ledger/92누4987.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C92Nu4987

namespace I1

/-!
## 쟁점 92누4987-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 위법하다고 보았다
[s12] 원문: "피고의 과세처분을 위법하다고 본 원심판단은 그 설시이유가 다르기는 하나 결국 정당하고"

이 판결이 스스로 세운 법리로 증명함: no_dividend_under_management
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "회사정리법에 따라 한일은행이 위 회사의 보전관리인으로 선임" -/
  f1 : w.managementOrder = some true

theorem holding (w : World) (hf : Findings w) : ¬ DividendAllowed w := by
  simp [DividendAllowed, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managementOrder := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C92Nu4987
