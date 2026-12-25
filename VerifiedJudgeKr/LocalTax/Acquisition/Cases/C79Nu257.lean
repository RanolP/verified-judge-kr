import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1980-02-12 선고 79누257 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-02-12_79누257.md` (sha256 `df44d40b2219b272…`).
문장 대장: `docs/acq7/ledger/79누257.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C79Nu257

namespace I1

/-!
## 쟁점 79누257-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s20] 원문: "원심판결의 위와같은 판단은 적법하고"

**미증명** (no_facts): 이전 최고 지분율(priorMax), 간주취득 대상 법인 부동산 보유(corpHasProperty), 주주권을 행사할 지위(canExercise)를 말하는 인정사실 문장이 판결문에 없다. 다툼(1973년 신주 인수가 주식 취득인지)은 1977년 전에는 걸리지 않는 SourceOk로 담겨 있다. 1973년 기준(구 지방세법 제23조 제3항, 주주 수에 따라 50·60·70%)은 규칙에 없으나 81.96%는 어느 단계도 넘어 이것이 증명을 막지는 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "총 주식중 81.96%에 해당하는 신주를" -/
  f1 : w.subject = .shares
  /-- [s9] 원문: "신주를 동 회사로부터 인수취득함으로써" -/
  f2 : w.sharesAcquired
  /-- [s9] 원문: "81.96%" -/
  f3 : w.ratioAfter = 8196

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    sharesAcquired := True
    ratioAfter := 8196 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C79Nu257
