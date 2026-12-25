import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1983-03-22 선고 81누242 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-03-22_81누242.md` (sha256 `9566aadf700df17e…`).
문장 대장: `docs/acq7/ledger/81누242.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C81Nu242

namespace I1

/-!
## 쟁점 81누242-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s19] 원문: "피고의 이 사건 처분이 적법하다고 판단하였음은 정당하고"

**미증명** (rule_gap): 다툼은 취득시기(일부 지급일 대 사실상 잔금지급일)와 비업무용 토지 중과이다. 취득시기·중과세 조문이 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 토지를 공장용 부지로" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "분양받기 위하여 대전시와 공업단지 입주계약을 체결하고" -/
  f2 : w.cause = .sale
  /-- [s9] 원문: "나머지 금 19,500,000원을 각 지급하여서 정산키로 한 분담금도 완납한" -/
  f3 : w.paidInFull

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    paidInFull := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C81Nu242
