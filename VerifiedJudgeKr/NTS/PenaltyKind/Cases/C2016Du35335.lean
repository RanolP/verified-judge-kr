import VerifiedJudgeKr.NTS.PenaltyKind.Rules

/-!
# 대법원 2016-07-14 선고 2016두35335 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-07-14_2016두35335.md` (sha256 `a64decbfeee39c31…`).
문장 대장: `docs/nts47/ledger/2016두35335.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.PenaltyKind.Cases.C2016Du35335

namespace I2

/-!
## 쟁점 2016두35335-2 — 검증용(사후 검증)

법원의 결론: 위법
[s14] 원문: "부당과소신고가산세 부과처분이 위법하다는 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "경남상사와 관련된 2010년 1기분 및 2010년 2기분 각 부당과소신고가산세 부과처분" -/
  f1 : w.kind = some .underReport
  /-- [s10] 원문: "세금계산서상의 공급자와 실제 공급자가 다르게 기재된 ‘사실과 다른 세금계산서’에 해당하고" -/
  f2 : w.falseInvoice = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고로서는 경남상사가 부가가치세 납부의무를 면탈할 것이라는 점을 인식하고 있었다고 보기 어렵다" -/
  a1 : ¬ w.revenueLossAwarenessShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ HeavyLawful w := by
  intro h
  exact ha.a1 (h.2.2.2.1 hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    falseInvoice := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2016두35335-3 — 검증용(사후 검증)

법원의 결론: 적법
[s22] 원문: "위 금액 상당의 과소신고가산세 부과 부분은 적법하므로"

이 판결이 스스로 세운 법리로 증명함: heavyIsRate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "과소신고가산세 부과 부분" -/
  f1 : w.kind = some .underReport
  /-- [s21] 원문: "과소신고세액 370,479,250원" -/
  f2 : w.payment = .falseInvoiceCredit
  /-- [s10] 원문: "세금계산서상의 공급자와 실제 공급자가 다르게 기재된 ‘사실과 다른 세금계산서’에 해당하고" -/
  f3 : w.falseInvoice = some true
  /-- [s21] 원문: "2010년 제1기분은 37,047,925원(과소신고세액 370,479,250원 × 10%), 2010년 제2기분은 28,089,499원(경남상사와 관련된 과소신고세액 280,894,991원 × 10%)" -/
  f4 : w.underTaxes = some [370479250, 280894991]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "원고로서는 경남상사가 부가가치세 납부의무를 면탈할 것이라는 점을 인식하고 있었다고 보기 어렵다" -/
  a1 : ¬ w.revenueLossAwarenessShown
  /-- [s10] 원문: "이를 알지 못한 데에 과실이 없다고 보기 어렵다" -/
  a2 : ¬ w.innocentBuyerShown

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : OrdinaryPartLawful w [37047925, 28089499] := by
  refine ⟨?_, fun h => ha.a1 (h.2.2.2.1 hf.f3), _, hf.f4, by decide⟩
  simp [Imposable, hf.f1, UnderBreach, FalseCreditDenied, hf.f2, ha.a2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    kind := some .underReport
    payment := .falseInvoiceCredit
    falseInvoice := some true
    underTaxes := some [370479250, 280894991] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.PenaltyKind.Cases.C2016Du35335
