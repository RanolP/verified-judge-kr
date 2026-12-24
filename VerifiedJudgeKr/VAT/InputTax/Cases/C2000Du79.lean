import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2002-01-08 선고 2000두79 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-01-08_2000두79.md` (sha256 `98f069f34fa327df…`).
문장 대장: `docs/vat17/ledger/2000두79.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2000Du79

namespace I1

/-!
## 쟁점 2000두79-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s9] 원문: "원심의 위와 같은 인정 및 판단은 정당하고"

**미증명** (rule_gap): 다툼은 지분을 나눠 산 원고들이 세금계산서상 공급받는 자가 맞는지와 공급 전 교부 시 공급시기(법 제9조 제3항)이다. 규칙에는 공급받는 자 판정과 공급시기 의제가 없고, "공급받는 자를 사실과 다르게 기재한 것이라고 할 수 없다"를 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1995년 10월경" -/
  f1 : w.supplyYear = some 1995

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 1995 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2000Du79
