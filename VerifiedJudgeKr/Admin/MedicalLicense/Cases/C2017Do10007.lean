import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2022-12-29 선고 2017도10007 (의료법위반[호스피스 의료기관에서 근무하는 의사인 피고인이 부재중에 입원환자가 사망한 경우 간호사인 피고인들에게 환자의 사망 여부를 확인한 다음 사망진단서를 작성하여 유족들에게 발급하도록 하여 무면허 의료행위로 인한 의료법위반 및 이에 대한 교사로 기소된 사안])

원문: precedent-kr `형사/대법원/대법원_2022-12-29_2017도10007.md` (sha256 `312aa24a5d490729…`).
문장 대장: `docs/med66/ledger/2017도10007.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2017Do10007

namespace I1

/-!
## 쟁점 2017도10007-1 — 검증용(사후 검증)

법원의 결론: 제재·처분의 사유(위반)가 있다
[s27] 원문: "간호사인 피고인들의 행위가 전체적으로 의사 등이 하여야 하는 사망의 진단에 해당한다고 보아 피고인들을 유죄로 인정한 조치는 정당하다"

이 판결이 스스로 세운 법리로 증명함: death_diagnosis
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "환자의 사망의 징후를 확인하고" -/
  f1 : w.nurseCheckedDeath = some true
  /-- [s26] 원문: "이를 바탕으로 환자의 유족들에게 사망진단서 등을 작성·발급한 행위" -/
  f2 : w.nurseIssuedDeathCert = some true
  /-- [s26] 원문: "의사인 피고인 1이 입회하지 아니한 채" -/
  f3 : w.doctorPresent = some false

theorem holding (w : World) (hf : Findings w) : NurseDeathDx w := by
  exact ⟨hf.f1, hf.f2, hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    nurseCheckedDeath := some true
    nurseIssuedDeathCert := some true
    doctorPresent := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2017도10007-2 — 검증용(사후 검증)

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s28] 원문: "정당행위, 법률의 착오에 관한 법리를 오해하는 등의 잘못이 없다"

**미증명** (rule_gap): 정당행위(사회상규)와 법률의 착오(형법 제16조)는 형법 총칙의 쟁점이고 규칙이 다루지 않는다. 판결문도 원심의 배척을 수긍한다고만 했다.
-/

end I2

end VJK.Admin.MedicalLicense.Cases.C2017Do10007
