import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2019-08-30 선고 2016두62726 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2019-08-30_2016두62726.md` (sha256 `7d10c5da2a073610…`).
문장 대장: `docs/vat17/ledger/2016두62726.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2016Du62726

namespace I2

/-!
## 쟁점 2016두62726-2 — 검증용(사후 검증)

법원의 결론: 매입세액을 공제한다
[s33] 원문: "그 매입세액은 매출세액에서 공제될 수 있다고 보아야 한다"

**미증명** (rule_gap): 다툼은 직원 명의 등록번호가 적힌 세금계산서가 사실과 다른지다. 명의인의 등록번호를 실제 사업자의 등록번호로 보는 요건과 불공제 사유가 없음을 보이는 목표가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2008년 제1기부터 2013년 제1기까지의 부가가치세 과세기간" -/
  f1 : w.supplyYear = some 2008

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplyYear := some 2008 }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2016Du62726
