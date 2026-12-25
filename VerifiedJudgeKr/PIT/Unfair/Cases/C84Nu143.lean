import VerifiedJudgeKr.PIT.Unfair.Rules

/-!
# 대법원 1985-08-20 선고 84누143 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-08-20_84누143.md` (sha256 `3fc4b2f505f3268d…`).
문장 대장: `docs/pit101/ledger/84누143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Unfair.Cases.C84Nu143

namespace I1

/-!
## 쟁점 84누143-1 — hold-out(사후 검증)

법원의 결론: 처분이 위법하다(부인 요건 불충족 또는 시가 산정 위법)
[s9] 원문: "초과하는 부분은 위법하다고 판단하고"

**미증명** (no_facts): 과세관청이 계산한 임대소득 금액이 판결문에 없어 감정가액 초과를 사실에서 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "1980.1.1.부터 같은해 12.31.까지" -/
  f1 : w.basis = .art55Pre1982
  /-- [s8] 원문: "무상으로 사용토록 승락" -/
  f2 : w.deal = .provide
  /-- [s8] 원문: "무상으로 사용토록 승락" -/
  f3 : w.price = 0
  /-- [s9] 원문: "부동산 임대소득을 계산함에 있어서는" -/
  f4 : w.income = .realEstateRent
  /-- [s9] 원문: "합계 금 4,383,065원" -/
  f5 : w.appraisals = [4383065]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .art55Pre1982
    deal := .provide
    income := .realEstateRent
    appraisals := [4383065] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Unfair.Cases.C84Nu143
