import VerifiedJudgeKr.VAT.TaxBase.Rules

/-!
# 대법원 2008-12-11 선고 2006두11620 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-12-11_2006두11620.md` (sha256 `8a97153394a939d8…`).
문장 대장: `docs/vat29/ledger/2006두11620.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.TaxBase.Cases.C2006Du11620

namespace I7

/-!
## 쟁점 2006두11620-7 — 보정용

법원의 결론: 그 산정 방법은 적법하다
[s59] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: appraisalFallback
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고 1 주식회사와 특수관계에 있는 임차원고들" -/
  f1 : w.setting = .relatedLease
  /-- [s58] 원문: "원심 감정인이" -/
  f2 : w.basis = .appraisal
  /-- [s58] 원문: "비교표준지를 선정하고 그 공시지가에 지역요인 및 개별요인 등을 참작하여" -/
  f3 : w.appraisalUsedLocalFactors = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s53] 원문: "기업은행에 대한 신관 1층의 임대 사례가 제3자와 사이에 일반적으로 거래된 시가(적정 임료)라고 단정할 수 없어 이 사건 점포들의 시가는 불분명한 경우" -/
  a1 : w.noComparable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : MethodAllowed w := by
  simp [Included, MethodAllowed, PassThrough, DiscountExcluded, LateChargeInBase, GrantExcluded, TipExcluded, MileageRuleInForce, hf.f1, hf.f2, hf.f3, ha.a1] <;> omega

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    setting := .relatedLease
    basis := .appraisal
    appraisalUsedLocalFactors := some true
    noComparable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I7

end VJK.VAT.TaxBase.Cases.C2006Du11620
