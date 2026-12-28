import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 서울중앙지방법원 2018-02-06 선고 2017노9 (사기·공무상표시무효·의료법위반)

원문: precedent-kr `형사/하급심/서울중앙지방법원_2018-02-06_2017노9.md` (sha256 `eebd9f9b439c997f…`).
문장 대장: `docs/med66/ledger/2017노9.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2017No9

namespace I1

/-!
## 쟁점 2017노9-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s68] 원문: "검사의 사실오인 주장은 이유 있다"

**미증명** (vocab_gap): 순환: 검사가 둘 이상의 의료기관을 개설·운영했다고 항소하여 그 존부가 다툼인데, 중복 운영의 요건(dominates)을 채우는 구절은 "실질적으로 지배·관리한 사실이 인정된다"는 결론뿐이다. 임대료·세금 부담 약속 같은 바탕 사실은 담을 원자 사실이 없다. 다른 치과에서 직접 진료했다는 인정이 없어 중복 개설로도 서지 않는다. 명의자 공소외 1이 의료인이라는 말도 판결문에 없어 secondCorp을 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s43] 원문: "피고인 명의로 개설한 ○○○치과" -/
  f1 : w.ownClinic = some true
  /-- [s43] 원문: "2013. 6. 12.경 서울 강남구 (주소 3 생략)▽▽빌딩 2층에서 공소외 1 명의를 빌려 ‘△△△△치과’를 개설, 운영하고" -/
  f2 : w.secondClinic = some true
  /-- [s43] 원문: "2013. 6. 12.경 서울 강남구 (주소 3 생략)▽▽빌딩 2층에서 공소외 1 명의를 빌려" -/
  f3 : w.clinicDate = some 20130612

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Known w.clinicDate (20120802 ≤ ·) ∧ w.ownClinic = some true ∧ w.secondClinic = some true := by
  exact ⟨⟨_, hf.f3, by decide⟩, hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownClinic := some true
    secondClinic := some true
    clinicDate := some 20130612 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2017No9
