import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2017-12-22 선고 2014도12608 (의료법위반)

원문: precedent-kr `형사/대법원/대법원_2017-12-22_2014도12608.md` (sha256 `05a33becc08bb5b4…`).
문장 대장: `docs/med66/ledger/2014도12608.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2014Do12608

namespace I1

/-!
## 쟁점 2014도12608-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s29] 원문: "피고인이 교도관에게 이 사건 문서를 작성·교부함으로써 구 의료법 제17조 제1항을 위반하였다고 본 결론은 정당하다"

**미증명** (vocab_gap): 순환: 수용자를 진찰하지 않았다는 것은 사실에서 증명되지만, 교도관에게 준 '환자보관용 처방전'이 제17조 제1항의 '증명서'인지가 다투어졌다. docKind := some .certificate는 그 다툼의 결론이고, 문서의 용도·기재로 종류를 정하는 규칙이 없다. 증명서로 보더라도 단서(48시간 안 사망, 같은 의료기관 다른 의사의 대신 교부)에 해당하지 않는다는 사실을 판결문이 말하지 않아 Breach17이 서지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "교도관들이 수용자를 대신하여 피고인의 병원에 찾아오면 종전의 처방전이나 진료기록만 보고" -/
  f1 : w.examined = some false
  /-- [s14] 원문: "이 사건 수용자들은 피고인이 이전에 만나 보거나 이들의 상태를 직접 확인해 본 적이 없는 초진 환자들이고" -/
  f2 : w.seenBefore = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : NotExamined w := by
  have _ := hf.f2
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    examined := some false
    seenBefore := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014도12608-2 — 보정용

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s26] 원문: "원심이 이 사건 문서가 구 의료법 제17조 제1항에서 정한 증명서에 해당한다고 판단한 것은 위 법리에 따른 것으로 정당하다"

이 판결이 스스로 세운 법리로 증명함: certificate_any_receiver, self_dispensed_certificate
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "교도관들이 수용자를 대신하여 피고인의 병원에 찾아오면 종전의 처방전이나 진료기록만 보고" -/
  f1 : w.examined = some false
  /-- [s15] 원문: "이 사건 의약품이 ○○교도소에 반입될 수 있도록" -/
  f2 : w.forPrison = some true
  /-- [s15] 원문: "자신이 처방·조제한 의약품임을 밝히고" -/
  f3 : w.selfDispensedNote = some true
  /-- [s15] 원문: "‘환자보관용’ 처방전 1부씩(이하 ‘이 사건 문서’라 한다)을 작성·교부하였다" -/
  f4 : w.patientCopyForm = some true
  /-- [s15] 원문: "교도관들에게 ‘환자보관용’ 처방전 1부씩" -/
  f5 : w.handedTo = some .other

theorem holding (w : World) (hf : Findings w) : CertHandedBreach w := by
  exact ⟨Or.inr ⟨hf.f2, hf.f3, hf.f4⟩, Or.inl hf.f1, _, hf.f5⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    examined := some false
    forPrison := some true
    selfDispensedNote := some true
    patientCopyForm := some true
    handedTo := some .other }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2014Do12608
