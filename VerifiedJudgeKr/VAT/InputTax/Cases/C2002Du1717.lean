import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2004-05-27 선고 2002두1717 (부가가치세환급거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-05-27_2002두1717.md` (sha256 `c65ff3bc4e4531ec…`).
문장 대장: `docs/vat17/ledger/2002두1717.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2002Du1717

namespace I1

/-!
## 쟁점 2002두1717-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s9] 원문: "매입세액을 공제하여야 한다고 판단한 원심판결에는 세금계산서에 관한 법리를 오해하여"

**미증명** (rule_gap): 수정세금계산서 요건을 갖추지 못한 이중발행 세금계산서는 효력이 없다는 법리(s8, 시행령 제59조)가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1차 세금계산서에 의한 매입세액이 불공제 처분된 후에" -/
  f1 : w.supplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2002Du1717
