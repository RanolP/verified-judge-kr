import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1992-04-28 선고 91누8104 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-28_91누8104.md` (sha256 `f6a7ae6b8091a00a…`).
문장 대장: `docs/vat29/ledger/91누8104.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C91Nu8104

namespace I1

/-!
## 쟁점 91누8104-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s11] 원문: "파기를 면할 수 없다"

**미증명** (rule_gap): [규칙 추가 검토에서 내림] 다툼은 봉사료가 원고의 용역에 대한 대가인지, 독립된 사업자(캐디)의 대가를 대신 받아 전달한 것인지였다. 구분해 받지 않았으면 넣는다는 규칙은 영 제48조 제1항이 요구하는 대가관계를 따지지 않아 그 다툼을 건너뛰고, 공공요금 대행 법리(96누13, 2007두9778)의 요건을 다른 돈에 넓힌 것이다. 대가관계가 있다는 법원의 판단(s9, s10)은 곧 결론이라 전제로 받지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "정액의 봉사료를 회비에 가산하여 시설이용료와 함께 그 총액을 골프연습장 사용자로부터 일괄하여 납부받았고" -/
  f1 : w.item = .tip
  /-- [s9] 원문: "그 영수증에는 봉사료를 별도로 기재하지 않는 사실이 인정되는바" -/
  f2 : w.statedSeparately = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .tip
    statedSeparately := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C91Nu8104
