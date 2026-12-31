import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1996-11-22 선고 95누1071 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-11-22_95누1071.md` (sha256 `4eb4bb8d3a470bca…`).
문장 대장: `docs/vat26/ledger/95누1071.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C95Nu1071

namespace I4

/-!
## 쟁점 95누1071-4 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s31] 원문: "면세대상인 인적 용역에 해당하지 아니한다"

**미증명** (rule_gap): 기술감독이 기자재 공급(과세사업)에 '필수적으로 부수되지 아니하는 용역의 독립 공급'이 아니라는 판단이 곧 결론이다. 함께 공급했다는 사실만으로 독립성이 없다고 끌어내는 기준이 없다. 참조로 든 92누9715의 문장도 "…공급한 것이라면 … 볼 수 없다"는 그 사건의 적용 문장이다. 함께 공급하면 언제나 독립한 사업이 아니라고 하면 시행령 제35조 본문 괄호(겸영 사업자가 필수적으로 부수되지 아니하는 용역을 독립하여 공급하는 경우)의 예외가 빠진다(2027-01 검토).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "각종 기자재 등을 공급함에 있어 그 기술감독 등의 인적 용역도 공급한 것" -/
  f1 : w.activity = .supervisionWithPlant

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .supervisionWithPlant }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.Exempt.Cases.C95Nu1071
