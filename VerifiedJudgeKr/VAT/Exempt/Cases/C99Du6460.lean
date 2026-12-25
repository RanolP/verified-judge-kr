import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2000-11-28 선고 99두6460 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-11-28_99두6460.md` (sha256 `0bee95ecd3991d74…`).
문장 대장: `docs/vat26/ledger/99두6460.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C99Du6460

namespace I1

/-!
## 쟁점 99두6460-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s8] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (rule_gap): 다툼은 주된 공급이 도서(면세)인지 교육용역인지다. ¬ EducationExempt는 어느 쪽이 맞아도 성립해 다툼을 가르지 못한다. 문제지와 PC통신 지도 가운데 무엇이 주된 거래인지 정하는 기준이 조문·법리에 없고, '주된 거래는 교육용역'은 다툼이 된 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "교육시설에 대한 정부의 허가 또는 인가 등을 받은 적은 없는" -/
  f1 : w.facilityLawApproval = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    facilityLawApproval := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C99Du6460
