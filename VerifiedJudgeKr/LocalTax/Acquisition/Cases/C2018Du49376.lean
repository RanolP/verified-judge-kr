import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2018-11-09 선고 2018두49376 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2018-11-09_2018두49376.md` (sha256 `daaa4d0ffb4af464…`).
문장 대장: `docs/acq7/ledger/2018두49376.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2018Du49376

namespace I1

/-!
## 쟁점 2018두49376-1 — 검증용(사후 검증)

법원의 결론: 성립하지 않는다
[s20] 원문: "과점주주의 주식 비율이 증가된 경우에 해당한다고 할 수 없다"

**미증명** (other): 다툼은 명의신탁 기간에 원고가 주주권을 실질적으로 행사했는지(명의회복에 불과한지)이다. 그 판단은 곧 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "이 사건 주식" -/
  f1 : w.subject = .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2018Du49376
