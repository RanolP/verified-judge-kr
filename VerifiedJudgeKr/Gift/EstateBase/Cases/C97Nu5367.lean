import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1998-02-10 선고 97누5367 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1998-02-10_97누5367.md` (sha256 `319d3d5b5aaaf8c5…`).
문장 대장: `docs/inh13/ledger/97누5367.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C97Nu5367

namespace I1

/-!
## 쟁점 97누5367-1 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s9] 원문: "피상속인의 종국적인 부담으로 지급하였어야 할 것이 확실시되는 경우에는 상속채무로 보아 상속재산가액에서 공제하여야 한다고 한 원심의 판단은 타당하고"

이 판결이 스스로 세운 법리로 증명함: certain_debt, guaranty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피상속인이 부담하던 계속적 보증채무" -/
  f1 : w.item = .guaranty
  /-- [s11] 원문: "피상속인이 부담하던 계속적 보증채무" -/
  f2 : w.owed = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "주채무자인 소외 신라코포레이션, 이오에스회사가 상속개시 당시 변제불능의 무자력 상태에 있었고" -/
  a1 : w.principalInsolvent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ResidentDeduction w := by
  simp only [ResidentDeduction, hf.f1]
  exact ⟨hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .guaranty
    owed := true
    principalInsolvent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누5367-2 — hold-out(사후 검증)

법원의 결론: 그 항목 때문에 처분이 (적어도 일부) 위법하다(가산·산입할 수 없거나 공제하여야 한다)
[s14] 원문: "그 부분도 상속세 과세가액에서 공제하여야 할 것이라고 한 원심의 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: co_guarantor, guaranty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "연대보증인인 소외 주식회사 신라상사의 부담 부분까지 같은 연대보증인인 피상속인 명의의 예금에서 변제되었으나" -/
  f1 : w.item = .coGuarantyShare
  /-- [s14] 원문: "같은 연대보증인인 피상속인" -/
  f2 : w.owed = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "주채무자인 소외 신라코포레이션, 이오에스회사가 상속개시 당시 변제불능의 무자력 상태에 있었고" -/
  a1 : w.principalInsolvent
  /-- [s14] 원문: "주식회사 신라상사가 변제불능의 무자력 상태에 있어서 구상하여 변제를 받을 가능성이 없으므로" -/
  a2 : w.coGuarantorInsolvent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ResidentDeduction w := by
  simp only [ResidentDeduction, hf.f1]
  exact ⟨hf.f2, ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .coGuarantyShare
    owed := true
    principalInsolvent := True
    coGuarantorInsolvent := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.EstateBase.Cases.C97Nu5367
