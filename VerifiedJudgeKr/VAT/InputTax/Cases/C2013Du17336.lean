import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2013-12-26 선고 2013두17336 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-12-26_2013두17336.md` (sha256 `66927a68f615d759…`).
문장 대장: `docs/vat17/ledger/2013두17336.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2013Du17336

namespace I1

/-!
## 쟁점 2013두17336-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s12] 원문: "이 사건 매입세액은 모두 면세사업인 여객운송업에만 관련된 매입세액에 해당하여 이를 매출세액에서 공제할 수 없다"

**미증명** (rule_gap): 다툼은 버스 구입·유지 매입세액이 면세사업 전용인지 광고사업과의 공통인지다. 실지귀속을 정하는 요건이 규칙에 없고, "면세사업에만 관련"을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고는 2006년 제2기부터 2011년 제1기까지의 버스구입비" -/
  f1 : w.supplyYear = some 2006

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2006 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2013Du17336
