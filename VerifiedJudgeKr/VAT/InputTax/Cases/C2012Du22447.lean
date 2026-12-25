import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2016-02-18 선고 2012두22447 (부가가치세환급청구거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-02-18_2012두22447.md` (sha256 `7cd5217197afd1dd…`).
문장 대장: `docs/vat17/ledger/2012두22447.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2012Du22447

namespace I2

/-!
## 쟁점 2012두22447-2 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s32] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 각 비용이 토지 관련(면세) 비용인지 주택 관련(과세) 비용인지 확정하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고가 이 사건 사업을 시행하면서 2008년 제2기에" -/
  f1 : w.supplyYear = some 2008

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2008 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2012Du22447
