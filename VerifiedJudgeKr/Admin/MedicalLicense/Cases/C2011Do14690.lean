import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2013-04-11 선고 2011도14690 (의료법위반)

원문: precedent-kr `형사/대법원/대법원_2013-04-11_2011도14690.md` (sha256 `d234ead534a0cf26…`).
문장 대장: `docs/med66/ledger/2011도14690.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2011Do14690

namespace I1

/-!
## 쟁점 2011도14690-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s12] 원문: "유죄로 인정된다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: named_patient
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "명의로 처방전을 작성하여 교부한 행위" -/
  f1 : w.docKind = some .prescription
  /-- [s12] 원문: "공소외 1을 진료하면서 위 의원 직원인 공소외 2, 공소외 3의 명의로 처방전을 작성하여 교부" -/
  f2 : w.otherName = some true
  /-- [s12] 원문: "피고인이 2010. 6. 1. 피고인의 의원에서" -/
  f3 : w.actDate = some 20100601

theorem holding (w : World) (hf : Findings w) : Breach17 w := by
  have _ := hf.f3
  exact breach17_of_prescription w hf.f1 (Or.inr (Or.inl hf.f2))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docKind := some .prescription
    otherName := some true
    actDate := some 20100601 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2011Do14690
