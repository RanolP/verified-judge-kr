import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2001-01-30 선고 99두6897 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-01-30_99두6897.md` (sha256 `eeebf3496f34bc17…`).
문장 대장: `docs/acq7/ledger/99두6897.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C99Du6897

namespace I1

/-!
## 쟁점 99두6897-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s9] 원문: "이 사건 부과처분이 적법하다고 한 원심의 판단은 정당하고"

**미증명** (no_facts): 취득 전후 지분율, 취득일, 법인 보유 재산의 인정사실이 판결문에 없다. 조례 면제가 과점주주에게 미치지 않는다는 판단은 다툼의 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "과점주주가 됨으로써 이 사건 부동산 등을 취득한 것으로 간주된 원고" -/
  f1 : w.subject = .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C99Du6897
