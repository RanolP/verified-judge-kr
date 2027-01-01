import VerifiedJudgeKr.Admin.MedicalLicense.Rules

/-!
# 대법원 2003-10-23 선고 2003도256 (의료법위반·사기(인정된죄명:사기방조))

원문: precedent-kr `형사/대법원/대법원_2003-10-23_2003도256.md` (sha256 `1dd44a50dff069d8…`).
문장 대장: `docs/med66/ledger/2003도256.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.MedicalLicense.Cases.C2003Do256

namespace I1

/-!
## 쟁점 2003도256-1 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 있다
[s20] 원문: "중복하여 의료기관을 개설한 경우에 해당한다"

이 판결이 스스로 세운 법리로 증명함: dup_open
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "제1심 공동피고인 1은 이미 자신의 명의로 위 내과정신과의원을 개설하였음에도" -/
  f1 : w.ownClinic = some true
  /-- [s20] 원문: "제1심 공동피고인 1이 1999. 5. 12. 피고인 1의 면허로 강남구 논현동에 ☆정신과의원을 개설한" -/
  f2 : w.openedSecond = some true
  /-- [s20] 원문: "제1심 공동피고인 1은 주로 위 ☆정신과의원에서 진료를 하고" -/
  f3 : w.practicedSecond = some true
  /-- [s20] 원문: "1999. 5. 12. 피고인 1의 면허로 강남구 논현동에 ☆정신과의원을 개설한" -/
  f4 : w.clinicDate = some 19990512
  /-- [s20] 원문: "피고인 1의 명의로 ☆정신과의원을 개설한" -/
  f5 : w.secondCorp = some false

theorem holding (w : World) (hf : Findings w) : DupClinic w := by
  exact Or.inl ⟨hf.f1, hf.f2, hf.f5, Or.inl hf.f3⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    ownClinic := some true
    openedSecond := some true
    practicedSecond := some true
    clinicDate := some 19990512
    secondCorp := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003도256-2 — 보정용

법원의 결론: 제재·처분의 사유(위반)가 없다
[s24] 원문: "의료기관을 중복개설한 경우에 해당한다고 볼 수 없으므로"

**미증명** (no_facts): 법원은 그 의사가 이 의원에서 의료행위를 하였다는 점을 인정할 증거가 없다고 했을 뿐(s23) 하지 않았다고 인정하지 않았다. 증거가 없다는 말을 하지 않았다는 사실로 받으면 구절보다 더 말하게 된다. 직접 의료행위를 한 경우가 아니면 중복 개설이 아니라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "2001. 4. 4. ☆정신과의원을 폐업신고하고 같은 날 피고인 2에게 월급으로 600만 원, 총매출액이 월 2,000만 원을 초과할 경우 수입액의 40%를 지급하기로 하고 피고인 2의 의사면허로 ☆정신과의원이 소재하였던 위 신사동 건물에 ◇◇의원을 개설한" -/
  f1 : w.clinicDate = some 20010404
  /-- [s14] 원문: "무자격자를 고용하여 자신의 주관하에 병원에서 진료 업무를 수행하게 한 것은 아니므로" -/
  f3 : w.laySecond = some false
  /-- [s24] 원문: "피고인 2의 명의로 개설한 ◇◇의원의 영업에 따라 발생하는 이익을 얻는 등" -/
  f4 : w.secondClinic = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : DupClinic w → w.practicedSecond = some true ∨ w.ownSecond = some true := by
  rintro (⟨_, _, _, h | h⟩ | ⟨_, h, _⟩ | ⟨⟨c, hc, h⟩, _⟩)
  · exact Or.inl h
  · rw [hf.f3] at h; cases h
  · exact Or.inr h
  · rw [hf.f1] at hc; cases hc; exact absurd h (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    clinicDate := some 20010404
    laySecond := some false
    secondClinic := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.MedicalLicense.Cases.C2003Do256
