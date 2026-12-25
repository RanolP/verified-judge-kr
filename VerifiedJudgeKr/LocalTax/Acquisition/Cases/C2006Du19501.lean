import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2008-10-23 선고 2006두19501 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-10-23_2006두19501.md` (sha256 `29dd5a912d246d39…`).
문장 대장: `docs/acq7/ledger/2006두19501.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2006Du19501

namespace I1

/-!
## 쟁점 2006두19501-1 — 보정용

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s10] 원문: "같은 취지의 원심 판단은 정당하고"

**미증명** (no_facts): 취득 전후 집단 지분율(2심 a81~a89: 49% → 95%)은 있으나, 이전 최고지분율(priorMax)이나 그 전에 과점주주였던 적이 없다는 인정 문장이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "원고들이 주식을 취득한 것으로 기재되어 있고" -/
  f1 : w.subject = .shares

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .shares }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2006Du19501
