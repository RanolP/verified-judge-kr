import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1992-02-11 선고 91누6399 (지방세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-02-11_91누6399.md` (sha256 `ce11bfc2552216c4…`).
문장 대장: `docs/acq7/ledger/91누6399.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C91Nu6399

namespace I1

/-!
## 쟁점 91누6399-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s9] 원문: "이 사건 부과처분은 적법하다고 판시한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 주식의 발행회사인 소외 성일철선주식회사" -/
  f1 : w.subject = .shares
  /-- [s9] 원문: "이 사건 주식의 발행회사인 소외 성일철선주식회사의 직원인 소외인" -/
  f2 : w.holderTie = some .employeeOfIssuer

theorem holding (w : World) (hf : Findings w) : ¬ GroupedWithHolder w := by
  simp [GroupedWithHolder, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    holderTie := some .employeeOfIssuer }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C91Nu6399
