import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1989-12-26 선고 89누169 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-26_89누169.md` (sha256 `e045146af1780d6f…`).
문장 대장: `docs/vat29/ledger/89누169.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C89Nu169

namespace I1

/-!
## 쟁점 89누169-1 — hold-out(사후 검증)

법원의 결론: 그 금액은 과세표준에 포함된다
[s37] 원문: "원심의 조치는 위 법률적 견해와 취지를 같이 하여 정당하고"

**미증명** (rule_gap): 실지조사로 확인한 분양가액을 실지거래가액으로 볼 것인지(증거가치)의 문제인데, 경정 근거자료의 요건을 담은 규칙이 없다.
-/

end I1

namespace I2

/-!
## 쟁점 89누169-2 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 적법하다
[s37] 원문: "과세시가표준액에 의하여 안분계산한 조치를 정당하다고 판단한 원심의 조치"

이 판결이 스스로 세운 법리로 증명함: separateRecord
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 상가분양은 건물과 그 부지인 토지의 공급이라 할 것인데" -/
  f1 : w.setting = .landWithBuilding
  /-- [s37] 원문: "지방세법에 의한 과세시가표준액에 의하여 안분계산한 조치" -/
  f2 : w.basis = .apportionByStandardValue

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "원고제출의 장부 기타 증빙서류는 그 기재가 허위라고 아니할 수 없으니" -/
  a1 : w.recordShownFalse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : MethodAllowed w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, ha.a1] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .landWithBuilding
    basis := .apportionByStandardValue
    recordShownFalse := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 89누169-3 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s40] 원문: "원심의 조치는 위 부가가치세법시행령의 규정 및 경정요건에 관한 법리를 오해하여"

이 판결이 스스로 세운 법리로 증명함: separateRecord
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "위 상가분양은 건물과 그 부지인 토지의 공급이라 할 것인데" -/
  f1 : w.setting = .landWithBuilding
  /-- [s38] 원문: "토지와 건물의 공급가액의 구분 기재부분만을 무시하고" -/
  f2 : w.basis = .apportionByStandardValue
  /-- [s38] 원문: "원고 회사는 위 점포를 분양하면서 토지공급가액과 건물가액을 구분하여 세금계산서를 발행하고, 장부에 기장하였음을 인정할 수 있고" -/
  f3 : w.recordedSeparately = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s38] 원문: "오히려 피고는 그 기재의 분양가액을 실지거래가액으로 그대로 인정하면서" -/
  a1 : ¬ w.recordShownFalse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ MethodAllowed w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3, ha.a1] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .landWithBuilding
    basis := .apportionByStandardValue
    recordedSeparately := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 89누169-4 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s49] 원문: "거기에 소론과 같은 법리오해의 위법이 있다 할 수 없으니"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s49] 원문: "제2형 점포를 특수관계에 있는 원고 회사 대표이사의 딸, 사위 등에게 분양하였는데" -/
  f1 : w.setting = .relatedSale
  /-- [s49] 원문: "가장 인접한 점포의 거래가액을 적용하여 그 시가로 삼은 사실" -/
  f2 : w.basis = .otherDealPrice
  /-- [s49] 원문: "위 제2형 점포와 권형점포는 위치, 구조, 면적이 반드시 같지 아니하고 사용목적도 판이하며 분양시기도 차이가 있다는 사실" -/
  f3 : w.otherDealDiffers = some true
  /-- [s49] 원문: "가장 인접한 점포의 거래가액을 적용하여 그 시가로 삼은 사실" -/
  f4 : w.differenceAdjusted = some false

theorem holding (w : World) (hf : Findings w) : ¬ MethodAllowed w := by
  simp only [MethodAllowed, hf.f1, hf.f2]
  intro h
  rcases h with h | ⟨_, h⟩ | ⟨_, h, _⟩
  · simp at h
  · exact h.1 ⟨hf.f3, hf.f4⟩
  · exact h rfl

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .relatedSale
    basis := .otherDealPrice
    otherDealDiffers := some true
    differenceAdjusted := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.VAT.TaxBase.Cases.C89Nu169
