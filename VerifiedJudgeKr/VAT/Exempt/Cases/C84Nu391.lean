import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1985-09-10 선고 84누391 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-09-10_84누391.md` (sha256 `186c16e1abecdde4…`).
문장 대장: `docs/vat26/ledger/84누391.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C84Nu391

namespace I1

/-!
## 쟁점 84누391-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s9] 원문: "면세대상인 교육용역이라고 보아야 할 것이고"

이 판결이 스스로 세운 법리로 증명함: registrationSuffices
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "주무관청인 대구직할시 교육위원회에 등록을 마치고" -/
  f1 : w.facilityLawApproval = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고의 주된 사업내용은 수강생들에게 미용체조 등을 가르치는 교육용역이고" -/
  a1 : w.activity = .teaching

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Exempt w := by
  have h : EducationExempt w := ⟨ha.a1, hf.f1⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    facilityLawApproval := some true
    activity := .teaching }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 84누391-2 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s9] 원문: "위 교육용역의 부수용역으로서 이것 역시 같은 법 제12조 제3항에 의하여 면세된다"

**미증명** (rule_gap): 운동기구·샤워시설 이용이 교육에 '부수'한다는 것이 곧 이 쟁점의 다툼이고 그 판단 하나가 결론이다. 또 World는 공급 하나를 나타내므로 주된 교육용역의 면세와 부수 시설이용을 한 World에서 함께 말할 수 없다(rules_notes.md).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "주무관청인 대구직할시 교육위원회에 등록을 마치고" -/
  f1 : w.facilityLawApproval = some true
  /-- [s8] 원문: "운동기구나 샤워시설 등은 수강생들에게 미용체조 교육과 관련하여" -/
  f2 : w.suppliesMain = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    facilityLawApproval := some true
    suppliesMain := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C84Nu391
