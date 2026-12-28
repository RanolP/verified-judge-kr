import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 수원지방법원 2016-07-01 선고 2016노2573 (사기·의료법위반)

원문: precedent-kr `형사/하급심/수원지방법원_2016-07-01_2016노2573.md` (sha256 `08e0cf6b9c168820…`).
문장 대장: `docs/med66/ledger/2016노2573.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2016No2573

namespace I1

/-!
## 쟁점 2016노2573-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s34] 원문: "피고인 2가 복수의 의료기관을 운영한 것으로 보아야 한다"

**미증명** (vocab_gap): 순환: 다른 병원을 "운영"했는지가 다툼인데 중복 운영의 요건(dominates)을 채우는 구절은 그 결론뿐이다. 바탕 사실(인사·자금·수익·처분)은 있으나 이를 담을 원자 사실이 없다. △△△△병원이 피고인 2 이름으로 개설되었다는 것과 ○○병원이 누구 이름인지도 이 판결문은 말하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "피고인 2는 공소외 5를 통하여 ○○병원의 수입을 관리하고, 임금 지급, 물품 구매 등 지출에 관한 의사결정 권한을 행사하였으며" -/
  f1 : w.secondClinic = some true
  /-- [s26] 원문: "피고인 2는 2013. 9. 5.경 △△△△병원의 직원 공소외 5에게 ○○병원으로 가서 자금을 관리하라고 지시하였고" -/
  f2 : w.clinicDate = some 20130905

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Known w.clinicDate (20120802 ≤ ·) ∧ w.secondClinic = some true := by
  exact ⟨⟨_, hf.f2, by decide⟩, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    secondClinic := some true
    clinicDate := some 20130905 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2016No2573
