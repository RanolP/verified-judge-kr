import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2012-07-26 선고 2010두12552 (부가가치세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2012-07-26_2010두12552.md` (sha256 `830ccc2d0ca70495…`).
문장 대장: `docs/vat17/ledger/2010두12552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2010Du12552

namespace I1

/-!
## 쟁점 2010두12552-1 — 보정용

법원의 결론: 매입세액을 공제한다
[s18] 원문: "불공제대상 매입세액에 해당하지 않는다고 봄이 상당하다"

**미증명** (rule_gap): 다툼은 주식 인수 컨설팅비의 사업 관련성이다. 관련성은 "목적과 경위에 비추어 개별 판단"하는 평가 요건이고 규칙에는 그 긍정을 받는 목표가 없다. 판단을 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "동부청과는 이 사건 시장정비사업구역 내 토지면적의 약 75%를 소유하고 있어" -/
  f1 : w.supplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010두12552-2 — 보정용

법원의 결론: 매입세액을 공제한다
[s24] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 업무대행 용역비가 토지관련 매입세액이 아니라는 것을 보이려면 토지의 가치 증가 비용이 아니라는 부정이 필요한데, 판결문의 판단을 전제로 받으면 결론과 같다. 규칙에 그 부정 목표가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "이 사건 각 용역계약에 따라 실제로 제공된 용역은 이 사건 시장정비사업 시행을 위한 업무대행용역이었을 뿐" -/
  f1 : w.supplied = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplied := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.InputTax.Cases.C2010Du12552
