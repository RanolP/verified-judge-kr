import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2025-12-04 선고 2020도949 (특정경제범죄가중처벌등에관한법률위반(사기)·사기·의료법위반·국민건강보험법위반·사기방조·의료법위반방조·국민건강보험법위반방조[의료인이 1인 1기관 개설·운영 원칙을 위반하여 의료법인 명의로 의료기관을 개설·운영하였는지 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2025-12-04_2020도949.md` (sha256 `45f6f1bff7546796…`).
문장 대장: `docs/med66/ledger/2020도949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2020Do949

namespace I1

/-!
## 쟁점 2020도949-1 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s37] 원문: "필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다"

**미증명** (court_undetermined): 대법원은 의사결정 권한을 가진 사실만으로는 중복 운영이라고 평가하기 어렵다고 하고, 의료법인을 탈법 수단으로 악용한 사정을 심리하지 않았다는 이유로 파기환송했다. 위반 여부의 결론은 내지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s34] 원문: "이 사건 치과병원의 경영사항에 관한 의사결정 권한을 보유하고 관련 업무를 처리하거나 처리하도록 한 사실을 알 수 있다" -/
  f1 : w.secondClinic = some true
  /-- [s17] 원문: "공소외 1 의료재단 명의로 개설된 이 사건 치과병원" -/
  f2 : w.secondCorp = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    secondClinic := some true
    secondCorp := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.MedicalLicense.Cases.C2020Do949
