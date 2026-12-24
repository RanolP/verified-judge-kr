import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 1987-05-12 선고 86누647 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-05-12_86누647.md` (sha256 `67e018ff95734654…`).
문장 대장: `docs/vat29/ledger/86누647.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C86Nu647

namespace I1

/-!
## 쟁점 86누647-1 — hold-out(사후 검증)

법원의 결론: 그 산정 방법은 위법하다
[s18] 원문: "과세표준의 산정방법을 그르친 것으로서 위법하다고 하여 이를 취소한 조처는 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "갑 제5호증의 1 내지 41(각 분양계약서)에 의하면, 토지평수 및 공급가액이 특별히 따로 표시되어 있어" -/
  f1 : w.recordedSeparately = some true
  /-- [s9] 원문: "그 건물공급가액의 안분계산의 합리성이 결여된다는 이유로" -/
  f2 : w.setting = .landWithBuilding
  /-- [s12] 원문: "안분계산법을 적용하여 위 건물의 공급가액을 추계결정" -/
  f3 : w.basis = .apportionByStandardValue

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 기재의 각 가액은 실지거래가액으로 인정된다" -/
  a1 : ¬ w.recordShownFalse

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ MethodAllowed w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3, ha.a1] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recordedSeparately := some true
    setting := .landWithBuilding
    basis := .apportionByStandardValue }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.TaxBase.Cases.C86Nu647
