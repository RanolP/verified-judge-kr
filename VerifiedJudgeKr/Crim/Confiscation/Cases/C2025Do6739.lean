import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2025-09-25 선고 2025도6739 (마약류관리에관한법률위반(향정))

원문: precedent-kr `형사/대법원/대법원_2025-09-25_2025도6739.md` (sha256 `c10be5ac81111d06…`).
문장 대장: `docs/confisc48/ledger/2025도6739.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2025Do6739

namespace I1

/-!
## 쟁점 2025도6739-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s21] 원문: "필로폰 매도의 대가로 받은 매매대금에 대하여도 함께 추징을 명한 것은 정당하고"

**미증명** (no_facts): 이 몫은 필로폰 매도의 대가로 받은 매매대금이다. 추징 요건 가운데 그 매매대금을 몰수할 수 없는 상태(state), 취급 범위(handled), 가액을 특정할 수 있다는 것(quantifiable), 이미 가액을 추징한 마약류를 다시 취급한 몫이 아니라는 것(sameItemAgain)을 말하는 구절이 없다. 마약류 가액과 수익금을 각기 추징해도 이중처분이 아니라는 법리(s19)는 규칙에 따로 적혀 있지 않고, 수익금이 독립한 대상이라는 점만 ObjectOk에 들어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "마약류관리법 제67조 단서에 의하여 피고인으로부터" -/
  f1 : w.basis = .drug67
  /-- [s21] 원문: "필로폰 매도의 대가로 받은 매매대금" -/
  f2 : w.link = some .drugProceeds
  /-- [s12] 원문: "이 사건 공소사실을 유죄로 판단하였다" -/
  f3 : w.crimeFact = some .convicted

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w ∧ NexusOk w := by
  refine ⟨?_, ?_⟩
  · simp [ObjectOk, hf.f1, hf.f2]
  · simp [NexusOk, hf.f3]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .drug67
    link := some .drugProceeds
    crimeFact := some .convicted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025도6739-2 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s22] 원문: "감정에 사용한 다음 폐기하여 그 가액을 추징할 수 없는 필로폰 합계 0.49g"

이 판결이 스스로 세운 법리로 증명함: drug_destroyed
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "마약류관리법 제67조 단서에 의하여 피고인으로부터" -/
  f1 : w.basis = .drug67
  /-- [s22] 원문: "일회용 주사기에 들은 채 압수되었으나 감정에 사용한 다음 폐기하여" -/
  f2 : w.state = some .destroyedByAuthority

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  apply not_collectible_of_state
  simp [CannotConfiscate, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .drug67
    state := some .destroyedByAuthority }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2025Do6739
