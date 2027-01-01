import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2002-09-24 선고 2001다60682 (저작권침해정지등)

원문: precedent-kr `민사/대법원/대법원_2002-09-24_2001다60682.md` (sha256 `9356d95e54170c9d…`).
문장 대장: `docs/copyright/ledger/2001다60682.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2001Da60682

namespace I1

/-!
## 쟁점 2001다60682-1 — 보정용

법원의 결론: 침해(유죄·책임 인정 방향)
[s8] 원문: "이 사건 각 저작물에 대한 원고의 저작권을 침해하는 행위에 해당한다"

이 판결이 스스로 세운 법리로 증명함: producer_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고협회와 사이에 자신들이 가지고 있는 저작권 및 장차 취득하게 되는 저작권을 원고협회에게 신탁하여 관리하도록 하는 내용의 저작권신탁관리계약을 체결한 사실" -/
  f1 : w.managedByClaimant
  /-- [s8] 원문: "이 사건 각 음반을 복제·배포한 것" -/
  f2 : w.copiedAndDistributed
  /-- [s8] 원문: "음반제작자들로부터만 이용허락을 받고" -/
  f3 : w.producerLicenseOnly
  /-- [s8] 원문: "이 사건 각 저작자들 및 원고협회로부터는 저작물이용허락을 받지 아니한 채" -/
  f4 : w.noDirectLicense

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "각 음악저작물" -/
  a1 : w.workUndisputed

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.specialGrantRecognized → (Infringes w .reproduction ∧ Infringes w .distribution) := by
  exact fun h => ⟨⟨.undisputed ha.a1, .managed hf.f1, .copied hf.f2, .producerOnly hf.f3 h hf.f4 (Or.inl rfl)⟩, ⟨.undisputed ha.a1, .managed hf.f1, .distributed hf.f2, .producerOnly hf.f3 h hf.f4 (Or.inr rfl)⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    managedByClaimant := True
    copiedAndDistributed := True
    producerLicenseOnly := True
    noDirectLicense := True
    workUndisputed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Copyright.Ledger.Cases.C2001Da60682
