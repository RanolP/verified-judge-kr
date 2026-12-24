import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2012-12-13 선고 2011두3913 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-12-13_2011두3913.md` (sha256 `0c14913e81aee3a6…`).
문장 대장: `docs/vat26/ledger/2011두3913.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2011Du3913

namespace I1

/-!
## 쟁점 2011두3913-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s13] 원문: "위 규정에 의한 부가가치세 면제 대상에 해당하지 않는다고 본 결론은 정당하므로"

**미증명** (rule_gap): 법리는 '단순히 기존 연구결과를 응용·이용하는 용역'을 제외하지만, 이 사건 용역이 거기 해당한다는 것이 곧 다툼이자 결론이고 그보다 낮은 사실(어떤 연구결과를 어떻게 썼는지)은 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "직원들의 인성·적성검사(이하 ‘이 사건 용역’이라 한다)를 의뢰받아 용역을 수행하고" -/
  f1 : w.activity = .aptitudeTesting

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .aptitudeTesting }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2011Du3913
