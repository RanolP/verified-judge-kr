import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2020-05-14 선고 2014도9607 (의료법위반[전화 통화 내용을 기초로 처방전을 작성·교부한 사건])

원문: precedent-kr `형사/대법원/대법원_2020-05-14_2014도9607.md` (sha256 `6347f03a14678d9a…`).
문장 대장: `docs/med66/ledger/2014도9607.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2014Do9607

namespace I1

/-!
## 쟁점 2014도9607-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s13] 원문: "피고인이 공소외인에 대하여 진찰을 하였다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: phone_exam
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "전문의약품을 처방한 처방전을 작성하여 교부한 사실" -/
  f1 : w.docKind = some .prescription
  /-- [s12] 원문: "전화 통화만으로 공소외인에게" -/
  f2 : w.phoneOnly = some true
  /-- [s12] 원문: "위 전화 통화 이전에 공소외인을 대면하여 진찰한 적이 단 한 번도 없고, 전화 통화 당시 공소외인의 특성 등에 대해 알고 있지도 않았던 사실" -/
  f3 : w.seenBefore = some false ∧ w.knewPatient = some false
  /-- [s12] 원문: "피고인은 2011. 2. 8.경" -/
  f4 : w.actDate = some 20110208

theorem holding (w : World) (hf : Findings w) : Breach17 w := by
  exact breach17_of_prescription w hf.f1 hf.f4 (by decide) (Or.inr (Or.inr ⟨⟨_, hf.f4, by decide⟩, hf.f2, hf.f3.1, hf.f3.2⟩))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    docKind := some .prescription
    phoneOnly := some true
    seenBefore := some false
    actDate := some 20110208
    knewPatient := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2014Do9607
