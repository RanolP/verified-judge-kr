import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 2025-10-16 선고 2025두33508 (취득세등부과처분취소[현물출자의 이행으로 취득한 부동산에 부과된 취득세의 취소를 구하는 사건])

원문: precedent-kr `세무/대법원/대법원_2025-10-16_2025두33508.md` (sha256 `06ad07edaddc6362…`).
문장 대장: `docs/acq7/ledger/2025두33508.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C2025Du33508

namespace I1

/-!
## 쟁점 2025두33508-1 — 검증용(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s24] 원문: "그때 이 사건 부동산의 사실상 취득에 따른 취득세 납세의무가 성립한다고 보아야 한다"

**미증명** (rule_gap): 다툼은 발기설립 현물출자의 취득시기(주식 교부일 대 설립등기일)이다. 취득시기 조문이 규칙에 없고, 뒤의 등기로 성립만 증명하면 다툼 없이 성립한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 부동산" -/
  f1 : w.subject = .property
  /-- [s10] 원문: "현물출자하기로 하여" -/
  f2 : w.cause = .sale

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C2025Du33508
