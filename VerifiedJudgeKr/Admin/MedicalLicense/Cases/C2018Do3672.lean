import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2018-07-12 선고 2018도3672 (사기·공무상표시무효·의료법위반)

원문: precedent-kr `형사/대법원/대법원_2018-07-12_2018도3672.md` (sha256 `e6c50d2f3bb5159c…`).
문장 대장: `docs/med66/ledger/2018도3672.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2018Do3672

namespace I1

/-!
## 쟁점 2018도3672-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s20] 원문: "원심의 위와 같은 판단은 정당하고"

**미증명** (vocab_gap): 순환: 둘 이상의 의료기관을 개설·운영했는지가 다툼인데(제1심 무죄, 원심 유죄) 중복 운영의 요건(dominates)을 채우는 구절은 "실질적으로 지배·관리하였다고 인정하여"라는 결론뿐이다. 그 밑의 의사결정·자금·인력에 관한 개별 사실이 판결문에 없다. 다른 치과에서 직접 진료했다는 인정도, 행위 날짜도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "피고인이 그 명의로 ‘○○○ 치과의원’을 개설하여 운영하면서" -/
  f1 : w.ownClinic = some true
  /-- [s18] 원문: "공소외 1 명의를 빌려 ‘△△△△치과’를, 공소외 2 명의를 빌려 ‘□□□□ 치과의원’을 각 개설하여" -/
  f2 : w.secondClinic = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.ownClinic = some true ∧ w.secondClinic = some true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownClinic := some true
    secondClinic := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2018Do3672
