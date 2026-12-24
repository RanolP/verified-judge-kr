import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2011-07-28 선고 2009두17070 (부가 가치세 부과 처분 취소)

원문: precedent-kr `세무/대법원/대법원_2011-07-28_2009두17070.md` (sha256 `bf711d29cc5cf5c9…`).
문장 대장: `docs/vat17/ledger/2009두17070.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2009Du17070

namespace I2

/-!
## 쟁점 2009두17070-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s16] 원문: "필요한 심리를 다하지 아니한 잘못이 있다"

**미증명** (court_undetermined): 원고의 인식(알았거나 중대한 과실) 여부를 더 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "수출업자인 원고가" -/
  f1 : w.zeroRatedSales = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    zeroRatedSales := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2009Du17070
