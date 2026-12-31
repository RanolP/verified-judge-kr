import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2007-11-30 선고 2007두10051 (의사면허취소처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2007-11-30_2007두10051.md` (sha256 `5583952b4454959a…`).
문장 대장: `docs/med66/ledger/2007두10051.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2007Du10051

namespace I1

/-!
## 쟁점 2007두10051-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s14] 원문: "위 각 법률조항 소정의 의료인의 결격사유 및 면허취소사유에 해당하는 것으로 보아 피고의 원고들에 대한 이 사건 면허취소처분이 적법하다고 판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 처분일과 형의 확정일이 없다. MustRevoke는 2000. 1. 12. 이후의 처분이고 그 전에 형이 확정되었다는 사실을 요구한다. 의료 관련 범죄가 들어 있고 금고 이상의 형을 받았다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고들이 각각 구 의료법 위반죄와 그 밖의 범죄의 경합범으로 처벌되어" -/
  f1 : w.medLawCrime = some true
  /-- [s14] 원문: "징역형의 집행유예를 선고받고" -/
  f2 : w.sentence = some .suspended
  /-- [s14] 원문: "그 형이 확정된 사실" -/
  f3 : ∃ f, w.sentenceFinal = some f
  /-- [s14] 원문: "피고의 원고들에 대한 이 사건 면허취소처분" -/
  f4 : ∃ d, w.dispDate = some d

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.medLawCrime = some true ∧ ImprisonmentGiven w := by
  exact ⟨hf.f1, Or.inl hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    medLawCrime := some true
    sentence := some .suspended
    sentenceFinal := some 20050101
    dispDate := some 20060101 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두10051-2 — 보정용

법원의 결론: 규칙 밖의 쟁점에 대한 결론(처분 권한, 소의 이익, 절차 등)
[s16] 원문: "다시 의사면허취소처분을 하더라도 이를 이중처벌이라고 할 수 없고"

이 판결이 스스로 세운 법리로 증명함: penal_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "징역형의 집행유예를 선고받고 그 형이 확정된 사실" -/
  f1 : w.sentence = some .suspended
  /-- [s14] 원문: "경합범으로 처벌되어 징역형의 집행유예를 선고받고" -/
  f2 : w.earlierSanction = some .criminal
  /-- [s14] 원문: "피고의 원고들에 대한 이 사건 면허취소처분" -/
  f3 : w.laterSanction = some .license

theorem holding (w : World) (hf : Findings w) : ¬ DoublePunished w := by
  rintro ⟨_, h⟩
  rw [hf.f3] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    sentence := some .suspended
    earlierSanction := some .criminal
    laterSanction := some .license }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2007Du10051
