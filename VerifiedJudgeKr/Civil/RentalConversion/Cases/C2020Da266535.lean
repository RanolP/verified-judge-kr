import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2022-10-27 선고 2020다266535 (소유권이전등기[공공건설임대주택의 임차권을 양수받으려는 자가 구 임대주택법상 임차권의 양수요건인 무주택 세대구성원에 해당하는지 여부가 문제된 사안])

원문: precedent-kr `민사/대법원/대법원_2022-10-27_2020다266535.md` (sha256 `1a017eccbc890a07…`).
문장 대장: `docs/rent21/ledger/2020다266535.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2020Da266535

namespace I1

/-!
## 쟁점 2020다266535-1 — 보정용

법원의 결론: 임차권 양도가 효력이 없다
[s24] 원문: "원고가 임차권 양수 당시 무주택 세대구성원에 해당하지 않는다면, 원고와 소외 1 사이에 이루어진 이 사건 임차권 양도 계약은 구 임대주택법 등 관련 법령에 위반되어 그 효력이 인정될 수 없고"

이 판결이 스스로 세운 법리로 증명함: assign_mandatory, owner_by_registry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2016. 6. 17. 당시 기존 주택의 소유권이전등기를 마쳐 주지 않아 건물등기부상 기존 주택을 소유하고 있었음이 명백하므로" -/
  f1 : w.assigneeRegistered = some true

theorem holding (w : World) (hf : Findings w) : ¬ w.registryUnsound → ¬ AssignmentOk w := by
  intro h
  exact not_assignment_of_registered w hf.f1 h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assigneeRegistered := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2020다266535-2 — 보정용

법원의 결론: 우선 분양전환 대상자가 아니다
[s25] 원문: "우선 분양전환 대상자의 자격이 인정된다고 본 원심의 판단에는 구 임대주택법 제19조 단서, 구 임대주택법 시행령 제18조 제1항에서 정한 임차권 양도의 양수인 요건인 ‘무주택 세대구성원’에 관한 법리를 오해하거나 필요한 심리를 다하지 않음으로써 판결에 영향을 미친 잘못이 있다."

이 판결이 스스로 세운 법리로 증명함: assign_mandatory, bad_assign_no_priority, owner_by_registry
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s23] 원문: "2016. 6. 17. 당시 기존 주택의 소유권이전등기를 마쳐 주지 않아 건물등기부상 기존 주택을 소유하고 있었음이 명백하므로" -/
  f1 : w.assigneeRegistered = some true
  /-- [s23] 원문: "기존 임차인 소외 1로부터 임차권을 양도받은" -/
  f2 : w.route = some .assigned
  /-- [s25] 원문: "구 임대주택법 제19조 단서, 구 임대주택법 시행령 제18조 제1항에서 정한" -/
  f3 : w.basis = some (.cited .act2008)

theorem holding (w : World) (hf : Findings w) : ¬ w.registryUnsound → ¬ Eligible w := by
  intro h
  have hg : Governs w .act2008 := by simp [Governs, basisLaw, hf.f3]
  exact not_eligible_of_badAssign w hg hf.f2 (not_assignment_of_registered w hf.f1 h)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assigneeRegistered := some true
    route := some .assigned
    basis := some (.cited .act2008) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2020Da266535
