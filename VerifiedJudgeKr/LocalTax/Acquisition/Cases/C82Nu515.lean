import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1983-10-11 선고 82누515 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-10-11_82누515.md` (sha256 `c152cfd0b548a50b…`).
문장 대장: `docs/acq7/ledger/82누515.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C82Nu515

namespace I1

/-!
## 쟁점 82누515-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s11] 원문: "원심의 위 사실인정과 법령의 해석 및 적용은 수긍이 가고"

**미증명** (rule_gap): 다툼은 밀집해 식재된 나무가 제104조 제2호의3의 입목인지이다. 입목의 정의가 규칙에 없고, 대금 지급이나 등기 사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "매수한 경기도 신도읍" -/
  f1 : w.cause = .sale
  /-- [s9] 원문: "매수한 경기도 신도읍" -/
  f2 : w.buyerParty

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := .sale
    buyerParty := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C82Nu515
