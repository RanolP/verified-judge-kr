import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2006-07-13 선고 2004다10756 (채무부존재확인)

원문: precedent-kr `민사/대법원/대법원_2006-07-13_2004다10756.md` (sha256 `ea5bb26d5bdaa84f…`).
문장 대장: `docs/copyright/ledger/2004다10756.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2004Da10756

namespace I1

/-!
## 쟁점 2004다10756-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s10] 원문: "그 판단 또한 위와 같은 법리에 따른 것으로 정당하다"

이 판결이 스스로 세운 법리로 증명함: producer_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그들과 신탁계약을 맺은 피고" -/
  f1 : w.managedByClaimant
  /-- [s9] 원문: "이 사건 편집음반을 복제·배포한 것" -/
  f2 : w.copiedAndDistributed
  /-- [s9] 원문: "음반제작자로부터만 이용허락을 받아" -/
  f3 : w.producerLicenseOnly
  /-- [s9] 원문: "이 사건 음악저작물의 저작권자들이나 그들과 신탁계약을 맺은 피고로부터 저작물에 관한 이용허락을 받지 않은 채" -/
  f4 : w.noDirectLicense

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고들이 제출한 증거만으로는 이를 인정하기 부족하고" -/
  a1 : ¬ w.specialGrantRecognized
  /-- [s9] 원문: "이 사건 음악저작물에 대한 피고의 저작권" -/
  a2 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Infringes w .reproduction ∧ Infringes w .distribution := by
  exact ⟨⟨.undisputed ha.a2, .managed hf.f1, .copied hf.f2, .producerOnly hf.f3 ha.a1 hf.f4 (Or.inl rfl)⟩, ⟨.undisputed ha.a2, .managed hf.f1, .distributed hf.f2, .producerOnly hf.f3 ha.a1 hf.f4 (Or.inr rfl)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managedByClaimant := True
    copiedAndDistributed := True
    producerLicenseOnly := True
    noDirectLicense := True
    specialGrantRecognized := False
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004다10756-2 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s12] 원문: "저작권침해를 이유로 한 손해배상을 구하는 데에는 아무런 지장이 없다"

이 판결이 스스로 세운 법리로 증명함: producer_scope, registration_third
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그들과 신탁계약을 맺은 피고" -/
  f1 : w.managedByClaimant
  /-- [s9] 원문: "이 사건 편집음반을 복제·배포한 것" -/
  f2 : w.copiedAndDistributed
  /-- [s9] 원문: "음반제작자로부터만 이용허락을 받아" -/
  f3 : w.producerLicenseOnly
  /-- [s9] 원문: "이 사건 음악저작물의 저작권자들이나 그들과 신탁계약을 맺은 피고로부터 저작물에 관한 이용허락을 받지 않은 채" -/
  f4 : w.noDirectLicense

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고들이 제출한 증거만으로는 이를 인정하기 부족하고" -/
  a1 : ¬ w.specialGrantRecognized
  /-- [s9] 원문: "이 사건 음악저작물에 대한 피고의 저작권" -/
  a2 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : (Infringes w .reproduction ∧ CanAssert w .reproduction) ∧ (Infringes w .distribution ∧ CanAssert w .distribution) := by
  have hr : Infringes w .reproduction := ⟨.undisputed ha.a2, .managed hf.f1, .copied hf.f2, .producerOnly hf.f3 ha.a1 hf.f4 (Or.inl rfl)⟩
  have hd : Infringes w .distribution := ⟨.undisputed ha.a2, .managed hf.f1, .distributed hf.f2, .producerOnly hf.f3 ha.a1 hf.f4 (Or.inr rfl)⟩
  exact ⟨⟨hr, .againstInfringer hr⟩, ⟨hd, .againstInfringer hd⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managedByClaimant := True
    copiedAndDistributed := True
    producerLicenseOnly := True
    noDirectLicense := True
    specialGrantRecognized := False
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2004Da10756
