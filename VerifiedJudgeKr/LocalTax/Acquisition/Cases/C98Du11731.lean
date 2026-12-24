import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2000-03-16 선고 98두11731 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-03-16_98두11731.md` (sha256 `c5a3caa77c103b8c…`).
문장 대장: `docs/acq7/ledger/98두11731.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C98Du11731

namespace I2

/-!
## 쟁점 98두11731-2 — 보정용

법원의 결론: 성립하지 않는다
[s16] 원문: "원심판결에는 상고이유에서 지적하는 바와 같은 법리오해의 위법이 있고"

**미증명** (rule_gap): 다툼은 과점주주가 된 뒤 주주로부터 취득할 때 이미 갖고 있던 주식분까지 과세할 수 있는지(시행령 제78조 제1항의 효력)이다. 과세 범위(과세표준)를 정하는 규칙이 없고, 설립 시 취득 경위의 인정사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "소외 회사 설립 당시 발행된 주식" -/
  f1 : w.subject = .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C98Du11731
