import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2015-03-26 선고 2012두20304 (임대주택분양전환승인처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2015-03-26_2012두20304.md` (sha256 `53762d0b25871256…`).
문장 대장: `docs/rent21/ledger/2012두20304.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2012Du20304

namespace I1

/-!
## 쟁점 2012두20304-1 — 검증용(사후 검증)

법원의 결론: 우선 분양전환권이 소멸하지 않았다
[s20] 원문: "그들의 우선분양전환권이 박탈되거나 제한되는 것은 아니므로"

이 판결이 스스로 세운 법리로 증명함: no_advance_waiver
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "위 원고들은 그 명부에 포함되었고, 분양신청 포기세대는 이 사건 분양전환 승인신청서의 일반 공급 세대수에 포함된 사실" -/
  f1 : w.lossGround = some .listedAsWaived

theorem holding (w : World) (hf : Findings w) : w.lossGround = some .listedAsWaived ∧ ¬ LostBy w := by
  exact ⟨hf.f1, by simp [LostBy, hf.f1]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lossGround := some .listedAsWaived }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012두20304-2 — 검증용(사후 검증)

법원의 결론: 그 사정으로는 분양전환승인이 위법하지 않다(승인할 수 있다)
[s33] 원문: "관련 법리와 기록에 비추어 살펴보면, 원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: approval_no_agreement, approval_scope
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s32] 원문: "임차인대표회의의 구성에 하자가 있다거나 분양전환에 관한 임차인들과의 협의가 제대로 이루어지지 않았다고 하더라도" -/
  f1 : w.objection = some .noTenantAgreement

theorem holding (w : World) (hf : Findings w) : w.objection ≠ none ∧ ¬ ObjectionRelevant w := by
  refine ⟨by simp [hf.f1], ?_⟩
  rintro ⟨o, ho, hr⟩
  rw [hf.f1] at ho
  cases ho
  exact hr

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    objection := some .noTenantAgreement }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2012Du20304
