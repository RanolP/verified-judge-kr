import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2011-02-24 선고 2007두21587 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-02-24_2007두21587.md` (sha256 `ea8965a6d5073772…`).
문장 대장: `docs/vat17/ledger/2007두21587.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2007Du21587

namespace I1

/-!
## 쟁점 2007두21587-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s37] 원문: "이 사건 세금계산서가 매입세액이 불공제되는 ‘사실과 다른 세금계산서’에 해당한다고 볼 수 없다"

**미증명** (rule_gap): 다툼은 용역을 공급받는 자가 원고인지 프로덕션인지다. 규칙에는 계약 당사자에서 공급받는 자를 정하는 요건과 "사실과 다르지 않다"는 목표가 없고, 그 판단을 전제로 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s36] 원문: "미술센터가 제공한 미술용역은 원고와 미술센터가 체결한 미술용역공급계약에 따라 원고를 위하여 제공된 것이고" -/
  f1 : w.supplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2007Du21587
