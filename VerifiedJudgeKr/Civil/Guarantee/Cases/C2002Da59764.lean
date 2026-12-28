import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# 대법원 2005-08-19 선고 2002다59764 (보증채무금)

원문: precedent-kr `민사/대법원/대법원_2005-08-19_2002다59764.md` (sha256 `c5b0178b58d4ac97…`).
문장 대장: `docs/guar428/ledger/2002다59764.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Guarantee.Cases.C2002Da59764

namespace I1

/-!
## 쟁점 2002다59764-1 — 검증용(사후 검증)

법원의 결론: 보증기간이 끝난 뒤에 생긴 주채무여서 보증책임이 없다
[s23] 원문: "제1심공동피고 회사의 채무불이행이 위 보증서의 보증기간 내에 발생한 것으로 볼 수 없다고 판단한 것은 이러한 법리에 기한 것으로서 옳고"

**미증명** (rule_gap): 보증기간 안에 보증사고가 나야 책임지는 보증인데 규칙의 AfterPeriod는 주채무가 발생한 날만 보고 그런 약정을 다루지 않는다. 보증사고가 난 날(1998. 1. 24.)도 다툰 점에 대한 원심의 판단이다. 주계약의 기한이 연장되어도 보증기간이 당연히 바뀌지 않는다는 법리도 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "보증기간을 1997. 3. 20.부터 1998. 1. 18.까지로" -/
  f1 : w.periodAgreed = true
  /-- [s11] 원문: "1998. 1. 18.까지로" -/
  f2 : w.periodEnd = 19980118

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    periodAgreed := true
    periodEnd := 19980118 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Guarantee.Cases.C2002Da59764
