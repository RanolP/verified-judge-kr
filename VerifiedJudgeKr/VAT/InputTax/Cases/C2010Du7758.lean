import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2011-06-30 선고 2010두7758 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-06-30_2010두7758.md` (sha256 `79409a1bb119122e…`).
문장 대장: `docs/vat17/ledger/2010두7758.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2010Du7758

namespace I2

/-!
## 쟁점 2010두7758-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s29] 원문: "필요한 심리를 다하지 아니함으로써 판결 결과에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 수출·구매확인서 영세율 부분은 원고의 인식 여부를 더 심리하라며 파기환송했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "금지금의 수출이나 구매확인서에 의한 영세율 매출을 한 원고가" -/
  f1 : w.zeroRatedSales = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    zeroRatedSales := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010두7758-3 — 보정용

법원의 결론: 매입세액을 공제한다
[s25] 원문: "국내의 과세거래에 관련된 매입세액의 공제·환급에 대하여는 적용될 수 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: chain_bar_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "국내의 과세거래에 관련된 매입세액의 공제·환급에 대하여도 이를 거부하는 내용이 포함되어 있는 사실" -/
  f1 : w.zeroRatedSales = some false

theorem holding (w : World) (hf : Findings w) : ¬ ChainBar w := by
  intro h
  have := h.1
  simp [hf.f1] at this

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    zeroRatedSales := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.InputTax.Cases.C2010Du7758
