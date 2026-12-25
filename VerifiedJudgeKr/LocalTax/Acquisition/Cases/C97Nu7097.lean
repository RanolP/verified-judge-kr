import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1998-01-23 선고 97누7097 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-01-23_97누7097.md` (sha256 `f76b27b5d08dff38…`).
문장 대장: `docs/acq7/ledger/97누7097.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C97Nu7097

namespace I1

/-!
## 쟁점 97누7097-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s12] 원문: "당초의 매매대금이 모두 지급된 때라고 한 결론은 정당하고"

**미증명** (rule_gap): 다툼은 취득시기(당초 대금 완납일 대 청산금 납부일)와 비업무용 토지의 정당한 사유이다. 취득시기·중과세 조문이 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "이 사건 토지를 매매대금을" -/
  f1 : w.subject = .property
  /-- [s11] 원문: "매수하고, 계약당일" -/
  f2 : w.cause = .sale
  /-- [s11] 원문: "매수하고, 계약당일" -/
  f3 : w.buyerParty
  /-- [s11] 원문: "나머지 매매대금 전액을 모두 지급하였는데" -/
  f4 : w.paidInFull

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale
    buyerParty := True
    paidInFull := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C97Nu7097
