import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2016-10-27 선고 2016두44391 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-27_2016두44391.md` (sha256 `341b96b2596b1fdd…`).
문장 대장: `docs/acq7/ledger/2016두44391.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2016Du44391

namespace I1

/-!
## 쟁점 2016두44391-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s15] 원문: "원고가 사실상 취득한 것임이 분명하므로"

**미증명** (other): 다툼은 상계합의에 의한 연부금 지급이 확정적 효력이 있는지(완공 시까지의 기한 연장인지)이다. 지급 사실만 받으면 다툼이 된 판단 없이 성립하고, 그 판단을 받으면 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가 매수한 이 사건 사업부지" -/
  f1 : w.subject = .property

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2016Du44391
