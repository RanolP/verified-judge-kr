import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2021-02-04 선고 2020도13899 (의료법위반)

원문: precedent-kr `형사/대법원/대법원_2021-02-04_2020도13899.md` (sha256 `50390bf29099f653…`).
문장 대장: `docs/med66/ledger/2020도13899.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2020Do13899

namespace I1

/-!
## 쟁점 2020도13899-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s11] 원문: "구 의료법 제17조 제1항에 위반된다고 판단한 원심판결에 상고이유 주장과 같이 구 의료법 제17조 제1항에 관한 법리를 오해하여 판단을 그르친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: fictitious_patient
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "7회에 걸쳐 처방전을 작성하여 공소외 2에게 교부한 행위" -/
  f1 : w.docKind = some .prescription
  /-- [s11] 원문: "허무인 공소외 1 등의 명의로 7회에 걸쳐 처방전을 작성" -/
  f2 : w.fictitious = some true
  /-- [s11] 원문: "2016. 4. 30.경부터 2016. 7. 22.경까지" -/
  f3 : w.actDate = some 20160722

theorem holding (w : World) (hf : Findings w) : Breach17 w := by
  exact breach17_of_prescription w hf.f1 hf.f3 (by decide) (Or.inr (Or.inl hf.f2))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docKind := some .prescription
    fictitious := some true
    actDate := some 20160722 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2020Do13899
