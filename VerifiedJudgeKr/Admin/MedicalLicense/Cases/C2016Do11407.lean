import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2016-10-13 선고 2016도11407 (사기·의료법위반)

원문: precedent-kr `형사/대법원/대법원_2016-10-13_2016도11407.md` (sha256 `35271a2cb73a0bc0…`).
문장 대장: `docs/med66/ledger/2016도11407.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2016Do11407

namespace I1

/-!
## 쟁점 2016도11407-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s24] 원문: "원심의 위와 같은 조치는 정당하고"

**미증명** (vocab_gap): 순환: 다른 병원을 "운영"했는지가 다툼인데 중복 운영의 요건(dominates)을 채우는 구절은 그 결론뿐이다. 바탕 사실(직원을 보내 자금 관리, 지출 의사결정, 종전 운영자 고용, 수익 취득, 운영권 양도)은 있으나 이를 담을 원자 사실이 없고, 판례도 제반 사정의 종합으로 판단한다(2018도3672). 이 의사가 ○○병원에서 직접 진료했다는 인정이 없어 중복 개설로도 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "피고인 2는 2013. 8. 5. 의료법 제33조 제5항 등에 따라 △△△△병원의 개설자 명의를 공소외 2에서 피고인 2로 변경허가를 받아 운영하였고" -/
  f1 : w.ownClinic = some true
  /-- [s22] 원문: "공소외 5를 통하여 ○○병원의 수입을 관리하고, 임금 지급, 물품 구매 등 지출에 관한 의사결정 권한을 행사한" -/
  f2 : w.secondClinic = some true
  /-- [s19] 원문: "2013. 9. 4. ○○병원의 개설자를 공소외 2에서 공소외 4로 변경허가를 받았는데" -/
  f3 : w.secondCorp = some false
  /-- [s22] 원문: "피고인 2가 2013. 9. 5.경 △△△△병원의 직원인 공소외 5를 ○○병원으로 출근하도록 지시하여" -/
  f4 : w.clinicDate = some 20130905

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Known w.clinicDate (20120802 ≤ ·) ∧ w.ownClinic = some true ∧ w.secondClinic = some true ∧ w.secondCorp = some false := by
  exact ⟨⟨_, hf.f4, by decide⟩, hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownClinic := some true
    secondClinic := some true
    secondCorp := some false
    clinicDate := some 20130905 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2016Do11407
