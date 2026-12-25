import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1990-01-25 선고 89누1612 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-01-25_89누1612.md` (sha256 `f43e6f7b25f9c2ff…`).
문장 대장: `docs/vat26/ledger/89누1612.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C89Nu1612

namespace I1

/-!
## 쟁점 89누1612-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s14] 원문: "부가가치세법 제12조 제1항 제7호에 관한 법리를 오해한 위법이 있다고 볼 수 없으므로"

**미증명** (rule_gap): 시시력표가 '도서'인지가 곧 다툼이고, 도서의 일반 기준이 조문·법리에 없다(원심의 형식·등록 고려는 이 물건에 대한 판단).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고가 제조하여 판매한 시시력표나 색각검사표는" -/
  f1 : w.activity = .visionChartSale

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .visionChartSale }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C89Nu1612
