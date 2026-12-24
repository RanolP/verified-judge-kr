import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1980-07-22 선고 79누136 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1980-07-22_79누136.md` (sha256 `a657e70983103ad6…`).
문장 대장: `docs/acq7/ledger/79누136.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C79Nu136

namespace I1

/-!
## 쟁점 79누136-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s11] 원문: "원심의 조치는 정당하여"

**미증명** (rule_gap): 다툼은 양도허가 전 인도·관리운영만으로 사실상 취득인지와 그 시기이다. 인도에 의한 사실상 취득과 조건부 허가 법리가 규칙에 없고 대금 지급 사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "조선 관계시설 및 영업권 일체를" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "양수하는 계약을 체결하고" -/
  f2 : w.cause = .sale
  /-- [s10] 원문: "양수하는 계약을 체결하고" -/
  f3 : w.buyerParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    buyerParty := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 79누136-2 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s38] 원문: "원심의 판단은 정당하고"

**미증명** (no_facts): 인수 전후의 지분율이 판결문에 없다. 또 1974년 취득의 과점주주 기준(제23조 제3항)은 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "증자결의에 따라 발행한 신주를 인수 취득함으로써" -/
  f1 : w.subject = .shares
  /-- [s28] 원문: "증자결의에 따라 발행한 신주를 인수 취득함으로써" -/
  f2 : w.sharesAcquired

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares
    sharesAcquired := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.Acquisition.Cases.C79Nu136
